from data import *
def split(y):
    rng=np.random.default_rng(2026)
    s=np.stack([rng.permutation(np.where(y==c)[0]) for c in range(26)])
    return rng.permutation(s[:,400:].ravel()),s[:,:400].ravel()
def features(x,step,n,d,order,powr,cent):
    def chunk(x):
        a,b=np.gradient(x.astype('f')/255,axis=(1,2))
        u=np.maximum(0,1-abs((np.arange(28)-13.5)/step+(n-1)/2-np.arange(n)[:,None])).astype('f')
        f=np.stack([u@np.maximum(0,b*np.cos(t)+a*np.sin(t))**2@u.T for t in (np.arange(d)*2*np.pi/d).astype('f')],axis=1)**powr
        if cent==1:f-=f.mean(1,keepdims=True)
        if cent==2:f-=f.mean((2,3),keepdims=True)
        if order==1:f=f.transpose(0,2,3,1)
        if order==2:f=f.transpose(0,2,1,3)
        if order==3:f=f.transpose(0,3,2,1)
        f=f.reshape(len(x),-1)
        if cent==0:f-=f.mean(1,keepdims=True)
        return f/np.maximum(1e-6,np.linalg.norm(f,axis=1,keepdims=True))
    return np.concatenate([chunk(a) for a in np.array_split(x,140)])
