from gen import *
def make(src,dst,g,step,offset,p,d,n,pg,sharp):
    txt=(root/(src+'.txt')).read_text('utf8')
    assert len(txt)==g*26
    b=emit(txt,g,step,offset,p,d,n,pg,sharp)
    compile(b,dst,'exec')
    (root/dst).write_bytes(b)
    print(dst,len(b))
if __name__=='__main__':
    make("tc19","Hanzi90.py",28,5.72,4.92,.38,7,4,2,.84)
    make("tg50","HanziPlus.py",50,4.4,4.7,.4,8,5,2,1)
    make("re28","Hanzi1500.py",23,5.82,4.77,.26,7,4,3,.85)
    make("re36","Hanzi20.py",20,5.42,5.37,.26,7,4,3,.69)
    make("re21","Hanzi14.py",14,5.1,5.85,.27,7,4,3,.69)
