from basics import *
x,y=load('train',sys.argv[1] if len(sys.argv)>1 else None)
_,iv=split(y)
for name in sys.argv[2:] or ['Hanzi14.py','Hanzi20.py','Hanzi1500.py','HanziPlus.py','Hanzi90.py','v3.py']:
    src=(root/name).read_bytes()
    code=compile(src,name,'exec')
    out=[]
    for X in x[iv]:
        e={'X':X}
        exec(code,e)
        out.append(e['p'])
    print(name,len(src),sum(y[iv]==out),np.mean(y[iv]==out),flush=True)
