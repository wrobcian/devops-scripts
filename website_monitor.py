import requests
import time
from datetime import datetime

WEBSITES = [
    {"name": "Google", "url": "https://google.com"},
    {"name": "GitHub", "url": "https://github.com"},
    {"name": "AWS", "url": "https://aws.amazon.com"},
    {"name": "Broken", "url": "https://thissite-doesnt-exist-xyz.com"},
]

def check_website(name, url):
    try:
        start = time.time()
        response = requests.get(url, timeout=5)
        response_time = round((time.time() - start) * 1000)
        status = "UP" if response.status_code == 200 else "WARNING"
        return f"  OK  {name:20s} | {response.status_code} | {response_time}ms"
    except:
        return f"  FAIL {name:20s} | DOWN"

print("=" * 55)
print("WEBSITE MONITOR")
print(f"Date: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
print("=" * 55)

for site in WEBSITES:
    print(check_website(site["name"], site["url"]))

print("=" * 55)
print("Done!")