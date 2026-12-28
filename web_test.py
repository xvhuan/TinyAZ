from data import *
from playwright.sync_api import sync_playwright
with sync_playwright() as p:
    browser=p.chromium.launch(executable_path=os.getenv('AZ_BROWSER'),args=['--disable-gpu'])
    tab=browser.new_page()
    tab.on('pageerror',lambda e:print(e))
    tab.goto((root/'TinyAZ-Pen.html').as_uri())
    tab.click('#example')
    print(tab.locator('#comparison').inner_text())
    tab.click('#low')
    print(tab.locator('#comparison').inner_text())
    tab.click('#clear')
    X,y=load('test',sys.argv[1] if len(sys.argv)>1 else None)
    for i,name in enumerate(tab.evaluate('models.map(m=>m.file)')):
        tab.locator('nav button').nth(i).click()
        raw=(root/name).read_bytes()
        assert tab.locator('code').text_content().encode('gbk')==raw
        with tab.expect_download() as event:
            tab.click('#copy')
        assert event.value.path().read_bytes()==raw
        code=compile(raw,name,'exec')
        preds=[]
        for a in X[::80]:
            e=dict(X=a)
            exec(code,e)
            preds.append(e['p'])
        js=tab.evaluate('xs=>xs.map(x=>classify(x)[0])',X[::80].reshape(-1,784).tolist())
        print(name,np.sum(np.array(preds)==js))
        assert preds==js
    tab.set_viewport_size({'width':390,'height':820})
    assert tab.evaluate('document.documentElement.scrollWidth<=innerWidth')
    browser.close()
