import onnx,sys,json,numpy as np
from onnx import numpy_helper as nh
m=onnx.load(sys.argv[1]); g=m.graph
arrs={i.name:nh.to_array(i) for i in g.initializer}
nodes=[]
for n in g.node:
    if n.op_type=='Constant':
        arrs[n.output[0]]=nh.to_array(n.attribute[0].t); continue
    at={}
    for a in n.attribute:
        v=onnx.helper.get_attribute_value(a)
        if isinstance(v,bytes): v=v.decode()
        if isinstance(v,(list,tuple)): v=list(v)
        at[a.name]=v
    nodes.append(dict(op=n.op_type,i=list(n.input),o=list(n.output),a=at))
np.savez(sys.argv[2],**{k.replace('/','|'):v for k,v in arrs.items()})
json.dump(dict(nodes=nodes,input=g.input[0].name,output=g.output[0].name),open(sys.argv[3],'w'))
import collections
print(len(nodes),'nodes')
print('conv attr variants',collections.Counter(json.dumps({k:v for k,v in n['a'].items()},sort_keys=True) for n in nodes if n['op']=='Conv').most_common())
print('resize attrs',collections.Counter(json.dumps(n['a'],sort_keys=True) for n in nodes if n['op']=='Resize'))
print('resize inputs sample',[ (i, arrs[i].tolist() if i in arrs and arrs[i].size<10 else None) for i in [n for n in nodes if n['op']=='Resize'][0]['i']])
print('clip bounds',collections.Counter((float(arrs[n['i'][1]]) if n['i'][1] in arrs else None, float(arrs[n['i'][2]]) if n['i'][2] in arrs else None) for n in nodes if n['op']=='Clip'))
print('mul const?',collections.Counter((n['i'][0] in arrs, n['i'][1] in arrs, arrs[n['i'][1]].shape if n['i'][1] in arrs else None) for n in nodes if n['op']=='Mul'))
print('add const?',collections.Counter((n['i'][0] in arrs, n['i'][1] in arrs, arrs[n['i'][1]].shape if n['i'][1] in arrs else None) for n in nodes if n['op']=='Add'))
