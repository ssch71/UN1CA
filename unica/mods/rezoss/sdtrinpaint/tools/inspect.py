import onnx,sys,collections
for p in sys.argv[1:]:
    m=onnx.load(p); g=m.graph
    print("==",p,"opset",[(o.domain,o.version) for o in m.opset_import])
    for i in g.input: print(" in ",i.name,[d.dim_value or d.dim_param for d in i.type.tensor_type.shape.dim],i.type.tensor_type.elem_type)
    for o in g.output: print(" out",o.name,[d.dim_value or d.dim_param for d in o.type.tensor_type.shape.dim],o.type.tensor_type.elem_type)
    print(" ops",collections.Counter(n.op_type for n in g.node).most_common())
    print(" params",sum(int(__import__('numpy').prod(t.dims)) for t in g.initializer))
