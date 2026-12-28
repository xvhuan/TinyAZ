import os
os.environ['OPENBLAS_NUM_THREADS']='1'
import gzip,zipfile,sys
from pathlib import Path
import numpy as np

root=Path(__file__).resolve().parent
def load(split, source=None):
    """Read the bundled Letters files, or a local copy of the NIST archive."""
    if split not in ('train','test'):
        raise ValueError(split)
    z=Path(source) if source is not None else root/'dataset'
    if str(source)=='dataset' and not z.exists():
        z=root/'dataset'
    def read(t,k):
        name=f'emnist-letters-{split}-{t}-idx{k}-ubyte.gz'
        if z.is_dir():
            data=(z/name).read_bytes()
        else:
            with zipfile.ZipFile(z) as f:
                data=f.read('gzip/'+name)
        data=gzip.decompress(data)
        head=np.frombuffer(data,dtype='>u4',count=k+1)
        count=124800 if split=='train' else 20800
        if list(head)!=[2048+k,count]+[28]*(k-1) or len(data)!=4*(k+1)+count*28**(k-1):
            raise ValueError('Invalid EMNIST file: '+name)
        return np.frombuffer(data,'u1',offset=4+4*k)
    x=read('images',3).reshape(-1,28,28).transpose(0,2,1)
    y=read('labels',1).astype(int)-1
    if not np.array_equal(np.bincount(y),np.full(26,len(y)//26)):
        raise ValueError('Invalid EMNIST labels')
    return x,y
