package com.samsung.android.genui;
public interface IGenUICallback extends android.os.IInterface {
    String getVersion() throws android.os.RemoteException;
    void requestLaunchIntent(String intentUri) throws android.os.RemoteException;
    void requestLaunchPendingIntent(android.app.PendingIntent pi) throws android.os.RemoteException;
    void updateView(String type, String view) throws android.os.RemoteException;
    void updateViewWithRemoteViews(String type, String view, java.util.Map remoteViews) throws android.os.RemoteException;
}
