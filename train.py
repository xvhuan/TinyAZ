from basics import *
from gen import emit
def extract(x,size=5,step=4.5,d=8,pg=2,po=.4,pi=1,mode=0,sharp=1,extra=0):
    def part(xx):
        X=xx.astype('f')/255
        if pi!=1:X=X**pi
        if extra==1:X=X+.5*(np.roll(X,1,1)+np.roll(X,-1,1)+np.roll(X,1,2)+np.roll(X,-1,2))
        if extra==2:X=np.maximum(0,1-abs(2*X-1))
        a,b=np.gradient(X,axis=(1,2))
        if extra==3:a,b=[np.roll(X,2,i)-np.roll(X,-2,i) for i in (1,2)]
        if extra==4:
            q=np.sqrt(a*a+b*b)+.1
            a/=q;b/=q
        u=np.maximum(0,1-abs((np.arange(28)-13.5)/step+(size-1)/2-np.arange(size)[:,None])*sharp).astype('f')
        if extra==5:
            u=np.exp(-((np.arange(28)-13.5)/step+(size-1)/2-np.arange(size)[:,None])**2*2.7).astype('f')
        F=np.stack([u@np.maximum(0,b*np.cos(t)+a*np.sin(t))**pg@u.T for t in (np.arange(d)*np.pi*2/d).astype('f')],axis=-1)
        F=F**po
        if mode==1:F/=np.maximum(.01,np.sqrt((F**2).sum(-1,keepdims=True)))
        if mode==2:F/=np.sqrt((F**2).sum(-1,keepdims=True)+1.)
        if mode==3:F=F-F.mean(-1,keepdims=True)
        if mode==4:F=F-F.mean((1,2),keepdims=True)
        if mode==5:F=F-.6*F.mean((1,2),keepdims=True)-.4*F.mean(-1,keepdims=True)
        if mode==6:F=F-.5*F.mean(-1,keepdims=True)
        if mode==7:F=F+.5*F.mean(-1,keepdims=True)
        F=F.transpose(0,2,1,3).reshape(len(xx),-1)
        F-=F.mean(1,keepdims=True)
        return F/np.maximum(1e-6,np.linalg.norm(F,axis=1,keepdims=True))
    return np.concatenate([part(a) for a in np.array_split(x,100)])
def book(k,L):
    t=np.outer(np.arange(19968,40870),np.arange(1,L+1)**3)
    return np.hstack([np.sin(t),np.sin(t*k)]).astype('f')
def prep(F,g):
    F=F.reshape(-1,5,5,8).transpose(0,2,1,3).reshape(-1,200)
    return np.pad(F,((0,0),(0,(-200)%g)))
def fit(F,y,name,g=14,k=1.1,seed=42,epochs=60,init=None,full=False):
    rng=np.random.default_rng(seed)
    it,iv=split(y)
    if full:it=iv=np.arange(len(y))
    V,val=F[iv],y[iv];F,Y=F[it],y[it]
    n,d=F.shape
    L=d//g
    C=book(k,L)
    W=np.zeros((d*2,26),'f')
    ids=np.zeros((26,g),int)
    T=np.eye(26,dtype='f')[Y]
    gram=F.T@F
    cross=F.T@T
    blocks=np.arange(d).reshape(g,-1)
    I,J=np.triu_indices(L)
    C2=((C[:,I]*C[:,J]+C[:,L+I]*C[:,L+J])*np.where(I==J,.5,1).astype('f')).copy()
    U,VV=np.triu_indices(2*L)
    D2=(C[:,U]*C[:,VV]*np.where(U==VV,.5,1).astype('f')).copy()
    for ep in range(7):
        for i in rng.permutation(g):
            s=blocks[i];ss=np.r_[s,d+s]
            H=gram[s][:,s]
            Z=np.vstack([11*cross[s]-gram[s]@W[:d],-gram[s]@W[d:]])+np.vstack([H@W[s],H@W[s+d]])
            ids[:,i]=(Z.T@C.T-C2@H[I,J]).argmax(1)
            W[ss]=C[ids[:,i]].T
    if init:
        ids=(np.array(list(map(ord,Path(init).read_text('utf8'))))-19968).reshape(26,g)
        W=C[ids].reshape(26,g,2,L).transpose(2,1,3,0).reshape(2*d,26)
    best=0
    for ep in range(epochs):
        ix=rng.choice(n,4096 if ep<12 else 8192 if ep<28 else 16384 if ep<44 else 24000,replace=False)
        X=F[ix]
        t=4. if ep<5 else 6. if ep<22 else 7.5 if ep<44 else 8.5
        a=X@W[:d];b=X@W[d:]
        ysub=Y[ix];ys=T[ix]
        for i in rng.permutation(g):
            s=blocks[i];ss=np.r_[s,d+s]
            A=X[:,s].copy()
            S=np.sqrt(a*a+b*b+1e-9)
            P=np.exp((S-S.max(1,keepdims=True))*t)
            P/=P.sum(1,keepdims=True)
            diff=ys-P
            D=diff/S
            G=np.hstack([(D*a).T@A,(D*b).T@A])
            if ep<20:
                H=(A.T[None,:,:]*(P*(1-P)).T[:,None,:])@A
                H*=t*rng.uniform(.35,1.0)
                Z=G+np.hstack([(H@W[block].T[:,:,None]).squeeze(-1) for block in (s,s+d)])
                B=Z@C.T-H[:,I,J]@C2.T
            else:
                radial=P*(1-P)*t
                orth=(P+ys)*.5/(.3+S)
                dif=(radial-orth)/(S*S)
                mats=np.vstack([(orth+dif*a*a).T,(dif*a*b).T,(orth+dif*b*b).T])
                h=(mats@(A[:,I]*A[:,J])).reshape(3,26,-1)
                H=np.empty((26,2*L,2*L),'f')
                for l,r,z in [(0,0,0),(0,L,1),(L,0,1),(L,L,2)]:
                    H[:,l+I,r+J]=h[z];H[:,l+J,r+I]=h[z]
                H*=rng.uniform(.64,1.22)
                Z=G+(H@W[ss].T[:,:,None]).squeeze(-1)
                B=Z@C.T-H[:,U,VV]@D2.T
            idx=ids[:,i].copy()
            cand=np.argpartition(B,-5,axis=1)[:,-5:]
            for j in range(26):
                delta=A@(C[cand[j]]-W[ss,j]).reshape(-1,L).T
                change=(np.sqrt((a[:,j,None]+delta[:,::2])**2+(b[:,j,None]+delta[:,1::2])**2)-S[:,j,None])*t
                cost=np.log1p(P[:,j,None]*np.expm1(change)).sum(0)-change[ysub==j].sum(0)
                if cost.min()<0:idx[j]=cand[j,cost.argmin()]
            delta=C[idx].T-W[ss]
            a+=A@delta[:L];b+=A@delta[L:]
            W[ss]=C[idx].T
            ids[:,i]=idx
        acc=np.mean(((V@W[:d])**2+(V@W[d:])**2).argmax(1)==val)
        print(ep,acc,flush=True)
        if acc>best:
            best=acc
            (root/f'{name}.txt').write_text(''.join(map(chr,19968+ids.ravel())),encoding='utf8')
def refine(F,y,name,mode,source,seed=101,epochs=15,g=14):
    rng=np.random.default_rng(seed)
    it,iv=split(y)
    V,val=F[iv],y[iv];F,Y=F[it],y[it]
    n,d=F.shape
    L=d//g
    C=book(mode,L)
    ids=np.array([ord(q)-19968 for q in (root/(source+'.txt')).read_text('utf8')]).reshape(26,-1)
    words=C[ids].reshape(26,g,2,L).transpose(0,2,1,3).reshape(26,2,d)
    def score(U):
        t=U@words.reshape(-1,d).T
        return np.sqrt(t[:,::2]**2+t[:,1::2]**2)
    I,J=np.triu_indices(2*L)
    C2=(C[:,I]*C[:,J]*np.where(I==J,.5,1).astype('f')).copy()
    best=0
    for ep in range(epochs):
        temp=8 if ep<5 else 10 if ep<10 else 12
        S=score(F)
        acc=np.mean(score(V).argmax(1)==val)
        print(ep,acc,np.mean(S.argmax(1)==Y),flush=True)
        if acc>best:
            best=acc
            (root/f'{name}.txt').write_text(''.join(map(chr,19968+ids.ravel())),encoding='utf8')
        S*=temp; np.exp(S,out=S)
        total=S.sum(1,dtype='d')
        for j in rng.permutation(26):
            p=S[:,j]/total
            truth=Y==j
            prob=np.minimum(1.,.012+5*np.sqrt(p)+truth*.6)
            ix=rng.random(n)<prob
            weights=(1/prob[ix]).astype('f')
            neg=np.log(np.maximum(total[ix]-S[ix,j],1e-15)).astype('f')[:,None]
            X=F[ix];target=truth[ix,None].astype('f')
            a,b=(X@words[j].T).T
            for i in rng.permutation(g):
                s=slice(i*L,i*L+L)
                A=X[:,s].copy()
                h=np.sqrt(a*a+b*b+1e-10)
                p=1/(1+np.exp(neg.ravel()-temp*h))
                diff=weights*(target.ravel()-p)
                a1=a/h;b1=b/h
                D=np.hstack([a1[:,None]*A,b1[:,None]*A])
                D2=np.hstack([b1[:,None]*A,-a1[:,None]*A])
                H=(D.T*(weights*p*(1-p)*temp))@D
                H+=(D2.T*(weights*(p+target.ravel())*.5/(.3+h)))@D2
                H*=rng.uniform(.7,1.18)
                Z=diff@D+H@C[ids[j,i]]
                B=C@Z-C2@H[I,J]
                cand=np.argpartition(B,-7)[-7:]
                delta=A@(C[cand]-C[ids[j,i]]).reshape(-1,L).T
                new=np.sqrt((delta[:,::2]+a[:,None])**2+(delta[:,1::2]+b[:,None])**2)
                q=np.log1p(np.exp((new*temp-neg)*(1-2*target)))
                cost=weights@q
                base=weights@np.log1p(np.exp((h*temp-neg.ravel())*(1-2*target.ravel())))
                m=cost.argmin()
                if cost[m]<base:
                    a+=delta[:,2*m];b+=delta[:,2*m+1]
                    ids[j,i]=cand[m]
                    words[j,:,s]=C[cand[m]].reshape(2,-1)
def improve(F,y,src,out,g=14,seed=789,epochs=18):
    it,iv=split(y)
    V,val=F[iv],y[iv];F,Y=F[it],y[it]
    rng=np.random.default_rng(seed)
    d=F.shape[1];L=d//g;M=2*L
    C=book(1.1,L)
    ids=(np.array(list(map(ord,(root/(src+'.txt')).read_text('utf8'))))-19968).reshape(26,g)
    U,VV=np.triu_indices(M)
    C2=(C[:,U]*C[:,VV]*np.where(U==VV,.5,1).astype('f')).copy()
    def allsc(A):
        w=C[ids].reshape(26,g,2,L).transpose(0,2,1,3).reshape(52,-1)
        z=A@w.T
        return np.sqrt(z[:,::2]**2+z[:,1::2]**2)
    best=0
    for ep in range(epochs):
        temp=8 if ep<5 else 10
        S=allsc(F)
        acc=np.mean(allsc(V).argmax(1)==val)
        print(ep,acc,np.mean(S.argmax(1)==Y),flush=True)
        if acc>best:
            best=acc
            (root/f'{out}.txt').write_text(''.join(map(chr,19968+ids.ravel())),encoding='utf8')
        S*=temp; np.exp(S,out=S)
        total=S.sum(1,dtype='d')
        for j in rng.permutation(26):
            p=S[:,j]/total
            truth=Y==j
            prob=np.minimum(1.,.02+5*np.sqrt(p)+truth*.65)
            ix=rng.random(len(Y))<prob
            weights=(1/prob[ix]).astype('f')
            neg=np.log(np.maximum(total[ix]-S[ix,j],1e-20)).astype('f')[:,None]
            X=F[ix];target=truth[ix,None].astype('f')
            a,b=(X@C[ids[j]].reshape(g,2,L).transpose(0,2,1).reshape(d,2)).T
            order=rng.permutation(g)
            if ep%2==0:order=np.roll(np.arange(g),ep//2)
            if g%2:order=order[:-1]
            for i,m in order.reshape(-1,2):
                A=X[:,np.r_[i*L:i*L+L,m*L:m*L+L]].copy()
                h=np.sqrt(a*a+b*b+1e-10)
                p=1/(1+np.exp(neg.ravel()-temp*h))
                diff=weights*(target.ravel()-p)
                a1=a/h;b1=b/h
                D=np.hstack([a1[:,None]*A,b1[:,None]*A])
                D2=np.hstack([b1[:,None]*A,-a1[:,None]*A])
                H=(D.T*(weights*p*(1-p)*temp))@D
                H+=(D2.T*(weights*(p+target.ravel())*.5/(.3+h)))@D2
                H*=rng.uniform(.64,1.10)
                perm=np.arange(M*2).reshape(2,2,L).transpose(1,0,2).ravel()
                H=H[perm][:,perm]
                Z=(diff@D)[perm]+H@C[ids[j,[i,m]]].ravel()
                H1=H[:M,:M];H2=H[M:,M:];H12=H[:M,M:]
                v1=C@Z[:M]-C2@H1[U,VV]
                v2=C@Z[M:]-C2@H2[U,VV]
                near=v1-C@(H12@C[ids[j,m]])
                first=np.r_[np.argpartition(near,-24)[-24:],ids[j,i]]
                cost=v2[:,None]-C@(H12.T@C[first].T)
                second=cost.argmax(0)
                val1=cost[second,np.arange(len(first))]+v1[first]
                pick=np.argpartition(val1,-10)[-10:]
                first=np.r_[first[pick],ids[j,i]]
                second=np.r_[second[pick],ids[j,m]]
                dw=np.concatenate((C[first]-C[ids[j,i]],C[second]-C[ids[j,m]]),1).reshape(-1,2,2,L).transpose(0,2,1,3).reshape(-1,M)
                delta=A@dw.T
                new=np.sqrt((delta[:,::2]+a[:,None])**2+(delta[:,1::2]+b[:,None])**2)
                q=np.log1p(np.exp((new*temp-neg)*(1-2*target)))
                val2=weights@q
                pick=val2.argmin()
                if val2[pick]+1<val2[-1]:
                    a+=delta[:,2*pick];b+=delta[:,2*pick+1]
                    ids[j,i]=first[pick];ids[j,m]=second[pick]

# Number of characters per class, grid size, directions, training grid step,
# two exponents, sharpness, seed offset and inference grid step.
config={
    '14':(14,4,7,5.1,3,.27,.69,21,5.1),
    '20':(20,4,7,5.3,3,.26,.69,36,5.42),
    '1500':(23,4,7,5.7,3,.26,.85,28,5.82),
    '90':(28,4,7,5.6,2,.38,.84,19,5.72),
    'Plus':(50,5,8,4.4,2,.4,1,0,4.4),
}
def train(which,source=None):
    x,y=load('train',source)
    g,n,d,step,pg,p,sharp,i,final_step=config[which]
    name='run'+which
    if which=='Plus':
        f=prep(features(x,step,n,d,1,p,0),g)
        fit(f,y,name,g)
        refine(f,y,name+'b',1.1,name,g=g)
    else:
        f=extract(x,size=n,step=step,d=d,pg=pg,po=p,sharp=sharp)
        f=np.pad(f,((0,0),(0,(-f.shape[1])%g)))
        fit(f,y,name,g,seed=108+i,epochs=51)
        refine(f,y,name+'b',1.1,name,g=g,epochs=14)
    chosen=name+'b'
    if which in ('14','20','1500'):
        improve(f,y,chosen,name+'c',g=g,seed=133+i,epochs=24)
        chosen=name+'c'
    txt=(root/(chosen+'.txt')).read_text('utf8')
    final_p=.26 if which in ('20','1500') else p
    offset=round(13.5-(n-1)/2*final_step,2)
    raw=emit(txt,g,final_step,offset,final_p,d,n,pg,sharp)
    (root/('retrained'+which+'.py')).write_bytes(raw)
if __name__=='__main__':
    train(sys.argv[2] if len(sys.argv)>2 else '20',sys.argv[1] if len(sys.argv)>1 else None)
