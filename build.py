import json,base64
from pathlib import Path
root=Path(__file__).resolve().parent
def model(file,label,g,n,d,pg,p,step,offset,sharp):
    raw=(root/file).read_bytes()
    src=raw.decode('gbk')
    L=(n*n*d+g-1)//g
    assert len(src.split("'")[1])==26*g
    cm=(root/(file+'.csv')).read_text().strip().splitlines()
    count=sum(int(row.split(',')[i]) for i,row in enumerate(cm))
    accuracy=f'{count/20800:.2%}'
    print(file,len(raw),count,accuracy)
    return dict(file=file,label=label,g=g,n=n,d=d,pg=pg,p=p,step=step,offset=offset,sharp=sharp,L=L,size=len(raw),accuracy=accuracy,src=src,raw=base64.b64encode(raw).decode())
if __name__=='__main__':
    models=[model('Hanzi20.py','最小过线版',20,4,7,3,.26,5.42,5.37,.69),
            model('Hanzi1500.py','平衡版',23,4,7,3,.26,5.82,4.77,.85),
            model('HanziPlus.py','高精度版',50,5,8,2,.4,4.4,4.7,1),
            model('Hanzi14.py','1 KiB 以内',14,4,7,3,.27,5.1,5.85,.69),
            model('v3.py','上一版',14,5,8,2,.37,4.6,4.3,1)]
    (root/'TinyAZ-Pen.html').write_text((root/'page.tpl').read_text('utf8').replace('MODELS',json.dumps(models,ensure_ascii=False)),encoding='utf8',newline='\n')
