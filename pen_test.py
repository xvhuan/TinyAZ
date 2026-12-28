"""Reproduce the two synthetic browser tests on the default model."""
from pathlib import Path
import os
from playwright.sync_api import sync_playwright

root=Path(__file__).resolve().parent
with sync_playwright() as p:
    browser=p.chromium.launch(executable_path=os.getenv('AZ_BROWSER'),args=['--disable-gpu'])
    tab=browser.new_page()
    tab.goto((root/'TinyAZ-Pen.html').as_uri())
    for path in ['cases.js','alph.js']:
        tab.add_script_tag(path=str(root/'tests'/path))
    for mode in (False,True):
        tab.set_checked('#normalize',mode)
        tab.click('#trace')
        print('normalize',mode,'edge A ->',tab.inner_text('#top'))
        groups=tab.evaluate('variants()')
        print('A variants',sum(v[0] for k,v in groups.items() if k.startswith('A')),'/ 245')
    results=tab.evaluate("""()=>alph(123456,24,()=>{
        let b=measure(); original();
        let before=classify(input)[0]; run()
        return [before,classify(input)[0]]
    })""")
    print("Synthetic A-Z, n =",len(results))
    for i in [*range(26),None]:
        subset=[row for row in results if i is None or row[0]==i]
        print('total' if i is None else chr(65+i),*[sum(r[0]==r[k] for r in subset) for k in (1,2)])
    browser.close()
