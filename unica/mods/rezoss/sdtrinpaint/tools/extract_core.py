# Cut the MI-GAN-512 generator core out of the simplified ONNX:
#   input  "x"   (1,4,512,512) f32 = concat(mask01-0.5, img_m11*mask01)
#   output "y"   (1,3,512,512) f32 = generator output in 0..1 (pre x255/clip/blend)
import onnx,sys,numpy as np,onnxruntime as ort
from onnx import utils
src,dst=sys.argv[1],sys.argv[2]
utils.extract_model(src,dst,['222'],['1303'])
m=onnx.load(dst); m.graph.input[0].name='x'; m.graph.output[0].name='y'
for n in m.graph.node:
    n.input[:]=['x' if i=='222' else i for i in n.input]; n.output[:]=['y' if o=='1303' else o for o in n.output]
onnx.checker.check_model(m); onnx.save(m,dst)
# equivalence vs the full model (uint8 pipeline) on a random image + box mask
rng=np.random.default_rng(0); img=(rng.random((1,3,512,512))*255).astype(np.uint8)
img[:]=np.clip(np.linspace(0,255,512)[None,None,None,:]+rng.normal(0,20,(1,3,512,512)),0,255).astype(np.uint8)
mask=np.full((1,1,512,512),255,np.uint8); mask[...,200:260,100:400]=0
full=ort.InferenceSession(src).run(None,{'image':img,'mask':mask})[0].astype(np.float32)
m01=mask.astype(np.float32)/255; x=img.astype(np.float32)*2/255-1
core=ort.InferenceSession(dst).run(None,{'x':np.concatenate([m01-0.5,x*m01],1)})[0]
print('core y range',core.min(),core.max())
rec=np.clip(core*255,0,255); rec=img*m01+rec*(1-m01)
print('max abs diff vs full pipeline (uint8 units):',np.abs(np.round(rec)-full).max())
