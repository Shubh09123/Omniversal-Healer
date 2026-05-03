import urllib.request
import base64
import os

url = 'https://paste.c-net.org/StatedMater'
req = urllib.request.Request(url, headers={'User-Agent': 'Mozilla/5.0'})
with urllib.request.urlopen(req) as response:
    b64_data = response.read()

with open('code.tar.gz', 'wb') as f:
    f.write(base64.b64decode(b64_data))
