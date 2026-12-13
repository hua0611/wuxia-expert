"""Run after build.py with Playwright and Chromium installed."""

from pathlib import Path
from zipfile import ZipFile
import shutil
from playwright.sync_api import sync_playwright

with ZipFile("output/tables.zip") as archive:
    assert archive.testzip() is None and len(archive.namelist()) == 18
with sync_playwright() as p:
    browser = p.chromium.launch(
        executable_path=shutil.which("chromium"), args=["--no-sandbox"]
    )
    for width in [375, 1200]:
        page = browser.new_page(viewport={"width": width, "height": 850})
        errors = []
        page.on("pageerror", lambda error: errors.append(str(error)))
        page.set_content(Path("output/guide.html").read_text(encoding="utf8"))
        for index, term, expected in [
            (0, "", "小怪"),
            (1, "秦牧", "三音破壁"),
            (2, "新手陣容", "慕楚"),
            (3, "12004", "150%"),
            (4, "", "1.075"),
            (5, "點鋼槍", "攻擊 +40"),
            (6, "", "97,500"),
            (7, "5-3", "1,090,000"),
            (7, "180-3", "白鷹王"),
        ]:
            page.evaluate("(args)=>go(...args)", [index, term])
            assert expected in page.locator("main").text_content(), (
                index,
                term,
                expected,
            )
            assert page.evaluate("document.documentElement.scrollWidth <= innerWidth")
            if index == 6:
                page.select_option("#mode", index=1)
                page.fill("#to", "2")
                assert "800" in page.locator("#cost").inner_text()
        print(width, errors)
        assert not errors
        page.close()
    browser.close()
