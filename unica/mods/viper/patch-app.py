#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
"""Apply reviewed source changes to a fresh extraction of the pinned app."""
from pathlib import Path
import shutil
import sys

here = Path(__file__).resolve().parent
app = Path(sys.argv[1]) / 'app/src/main'

def replace(path, old, new):
    text = path.read_text()
    if text.count(old) != 1:
        raise SystemExit(f'Unexpected upstream source: {path}: {old[:70]}')
    path.write_text(text.replace(old, new))

replace(app / 'AndroidManifest.xml', '    <application',
        '    <uses-permission android:name="android.permission.START_FOREGROUND_SERVICES_FROM_BACKGROUND" />\n\n    <application')
# Keep upstream's specialUse audio-processing service. Priv-app placement alone
# does not qualify for systemExempted on the dm3q framework.
replace(app / 'AndroidManifest.xml', 'android:allowBackup="true"',
        'android:allowBackup="true"\n        android:usesNonSdkApi="true"')
replace(app / 'AndroidManifest.xml', '        <provider', '''        <provider
            android:name=".unica.UnicaControlProvider"
            android:authorities="com.llsl.viper4android.unica"
            android:exported="true"
            android:permission="android.permission.WRITE_SECURE_SETTINGS" />

        <provider''')
destination = app / 'java/com/llsl/viper4android/unica'
destination.mkdir(parents=True)
shutil.copy2(here / 'UnicaControlProvider.kt', destination)

# The master switch is global, not part of a device's saved tuning profile.
service = app / 'java/com/llsl/viper4android/service/ViperService.kt'
replace(service,
        'get() = stateProvider?.invoke()?.masterEnable ?: lastUiState?.masterEnable ?: bootMasterEnabled',
        'get() = bootMasterEnabled')
replace(service, 'val state = currentDeviceState()\n                    stateProvider = null',
        'val state = currentDeviceState().copy(masterEnable = next)\n                    stateProvider = null')
# Keep service state current when the UI or a profile writes the master preference.
replace(service, '            startAudioOutputMonitor()', '''            launch {
                repository.getBooleanPreference(ViperRepository.PREF_MASTER_ENABLE).collect { enabled ->
                    bootMasterEnabled = enabled
                    val state = currentDeviceState().copy(masterEnable = enabled)
                    lastUiState = state
                    applyState(state, enabled)
                }
            }
            startAudioOutputMonitor()''')
# Global mode is the conservative default; per-app mode remains available.
repository = app / 'java/com/llsl/viper4android/data/repository/ViperRepository.kt'
replace(repository, 'import android.annotation.SuppressLint',
        'import android.content.Context\nimport android.net.Uri\nimport dagger.hilt.android.qualifiers.ApplicationContext\nimport android.annotation.SuppressLint')
replace(repository, '        private val dataStore: DataStore<Preferences>,',
        '        private val dataStore: DataStore<Preferences>,\n        @ApplicationContext private val context: Context,')
replace(repository, '            dataStore.edit { it[booleanPreferencesKey(key)] = value }',
        '''            dataStore.edit { it[booleanPreferencesKey(key)] = value }
            if (key == PREF_MASTER_ENABLE) {
                context.contentResolver.notifyChange(Uri.parse("content://com.llsl.viper4android.unica"), null)
            }''')
replace(repository, 'default: Boolean = false,', 'default: Boolean = key == PREF_GLOBAL_MODE,')
replace(app / 'java/com/llsl/viper4android/ui/screens/main/MainViewModel.kt',
        'repository.getBooleanPreference(PREF_GLOBAL_MODE, false).first()',
        'repository.getBooleanPreference(PREF_GLOBAL_MODE, true).first()')
# Credit the upstream app developer in the existing About card.
settings = app / 'java/com/llsl/viper4android/ui/screens/settings/SettingsDialog.kt'
replace(settings, 'import androidx.compose.ui.platform.LocalContext',
        'import androidx.compose.ui.platform.LocalUriHandler\nimport androidx.compose.ui.platform.LocalContext')
replace(settings, '    val context = LocalContext.current',
        '    val context = LocalContext.current\n    val uriHandler = LocalUriHandler.current')
replace(settings, '                        onClick = onCheckUpdate,\n                    )',
        '''                        onClick = onCheckUpdate,
                    )
                    RowDivider()
                    InfoRow(
                        label = stringResource(R.string.unica_original_developer),
                        value = "likelikeslike",
                    )
                    RowDivider()
                    NavRow(
                        label = stringResource(R.string.unica_original_repository),
                        subtitle = "github.com/likelikeslike/ViPER4Android",
                        onClick = { uriHandler.openUri("https://github.com/likelikeslike/ViPER4Android") },
                    )''')
(app / 'res/values/unica_about.xml').write_text('''<?xml version="1.0" encoding="utf-8"?>
<resources>
    <string name="unica_original_developer">Original developer</string>
    <string name="unica_original_repository">Original GitHub repository</string>
</resources>
''')
# The master preference controls the started service as well as processing.
effect_prefs = app / 'java/com/llsl/viper4android/effect/EffectPrefs.kt'
replace(effect_prefs, '''    repository.editPreferences { prefs ->
        for (pref in EFFECT_PREFS) {
            when (pref) {''', '''    repository.editPreferences { prefs ->
        for (pref in EFFECT_PREFS) {
            // Profile saves must never change the global master switch.
            if (pref === Effects.masterEnable) continue
            when (pref) {''')
replace(service, '''            val intent =
                Intent(context, ViperService::class.java).apply {
                    action = ACTION_TOGGLE_MASTER
                    putExtra(EXTRA_MASTER_ENABLED, enabled)
                }
            context.startForegroundService(intent)''', '''            if (!enabled) {
                context.stopService(Intent(context, ViperService::class.java))
                return
            }
            val intent =
                Intent(context, ViperService::class.java).apply {
                    action = ACTION_TOGGLE_MASTER
                    putExtra(EXTRA_MASTER_ENABLED, true)
                }
            context.startForegroundService(intent)''')
boot = app / 'java/com/llsl/viper4android/receiver/BootCompletedReceiver.kt'
replace(boot, '        if (!autoStart) return', '''        val masterEnabled =
            runBlocking {
                repository.getBooleanPreference(ViperRepository.PREF_MASTER_ENABLE).first()
            }
        if (!autoStart || !masterEnabled) return''')
activity = app / 'java/com/llsl/viper4android/ui/MainActivity.kt'
replace(activity, '        ViperService.startService(this)\n', '')
viewmodel = app / 'java/com/llsl/viper4android/ui/screens/main/MainViewModel.kt'
replace(viewmodel, '                bindToService()\n', '')
replace(viewmodel, '''                    .collect { enabled ->
                        uiState.update { it.copy(masterEnable = enabled) }
                    }''', '''                    .collect { enabled ->
                        uiState.update { it.copy(masterEnable = enabled) }
                        if (enabled) {
                            ViperService.startService(getApplication())
                            if (!serviceBound) bindToService()
                        } else if (serviceBound) {
                            getApplication<Application>().unbindService(serviceConnection)
                            serviceBound = false
                            viperService = null
                        }
                    }''')
replace(viewmodel, '''                    serviceBound = false
                }
            }

        init {''', '''                }
            }

        init {''')
replace(viewmodel, '''            getApplication<Application>().bindService(
                intent,
                serviceConnection,
                Context.BIND_AUTO_CREATE,
            )''', '''            serviceBound = getApplication<Application>().bindService(
                intent,
                serviceConnection,
                0,
            )''')
replace(viewmodel, '''            applyPref(Effects.masterEnable, enabled)
            dispatchFullState()''', '''            viewModelScope.launch {
                repository.setBooleanPreference(PREF_MASTER_ENABLE, enabled)
                ViperService.toggleMaster(getApplication(), enabled)
            }''')
print('Applied UN1CA Settings bridge and master-controlled service lifecycle')
