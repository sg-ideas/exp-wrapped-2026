"""Refresh the Personal Wrapped inline script hash after reviewing JS changes."""
import base64
import hashlib
import re
from pathlib import Path

page = Path(__file__).with_name("index.html")
html = page.read_text(encoding="utf-8")
script, = re.findall(r"<script>(.*?)</script>", html, re.S)
digest = base64.b64encode(hashlib.sha256(script.encode()).digest()).decode()
updated, count = re.subn(r"script-src 'sha256-[^']+'", f"script-src 'sha256-{digest}'", html)
if count != 1:
    raise ValueError("Expected one CSP script hash")
if updated != html:
    page.write_text(updated, encoding="utf-8")
