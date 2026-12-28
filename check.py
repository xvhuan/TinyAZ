from data import *
x,y=load('test',sys.argv[1] if len(sys.argv)>1 else None)
assert len(y)==20800 and np.all(np.bincount(y)==800)
def run(name):
    src=(root/name).read_bytes()
    code=compile(src,name,'exec')
    result=[]
    for X in x:
        e={'X':X}
        exec(code,e)
        result.append(e['p'])
    correct=y==result
    print(name,len(src),correct.sum(),correct.mean(),flush=True)
    cm=np.bincount(y*26+result,minlength=676).reshape(26,26)
    np.savetxt(root/(name+'.csv'),cm,fmt='%d',delimiter=',')
    return correct
for name in sys.argv[2:] or ['Hanzi20.py','Hanzi1500.py','Hanzi14.py','HanziPlus.py','Hanzi90.py','v3.py']:
    run(name)
