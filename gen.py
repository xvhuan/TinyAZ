from pathlib import Path
root=Path(__file__).resolve().parent
def emit(txt,g,step,offset,p,d=8,n=5,pg=2,sharp=1,k=1.1):
    D=n*n*d; L=(D+g-1)//g if g!=33 else 6
    clip='[:,:%d]'%D if D<g*L else ''
    trunc='[:%d]'%(L*g) if D>g*L else ''
    mul='*'+str(sharp).lstrip('0') if sharp!=1 else ''
    src=f"""#coding:gbk
from numpy import*
r=arange
a,b=gradient(X)
u=maximum(0,1-abs((r(28)-{offset:g})/{step:g}-r({n})[:,None]){mul})
x=array([u@maximum(0,b*cos(t)+a*sin(t))**{pg}@u.T for t in r({d})*pi/{d/2:g}])**{str(p).lstrip('0')}
w=outer([*map(ord,'{txt}')],r(1,{L+1})**3)
p=abs((sin(w)+1j*sin(w*{k})).reshape(26,-1){clip}@(x.T-x.mean()).flat{trunc}).argmax()"""
    return src.encode('gbk')
if __name__=='__main__':
 for g in [14,25,33,34,50]:
    print(g,len(emit('字'*(26*g),g,4.4,4.7,.4)))
