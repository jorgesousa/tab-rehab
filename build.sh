#!/bin/sh
# Builds the store zips from extension/: one for Chrome (and Edge), one for Firefox.
# Same code; only the manifest differs (Firefox wants background.scripts and a gecko id).
set -e
cd "$(dirname "$0")"
V=$(python3 -c "import json;print(json.load(open('extension/manifest.json'))['version'])")
rm -rf dist && mkdir -p dist/chrome dist/firefox
cp -R extension/ dist/chrome/ && cp -R extension/ dist/firefox/
python3 - <<'PY'
import json
p='dist/firefox/manifest.json'; m=json.load(open(p))
m['background']={'scripts':['background.js']}
m['permissions']=[x for x in m['permissions'] if x!='favicon']
m['browser_specific_settings']={'gecko':{'id':'tab-rehab@tabrehab','strict_min_version':'140.0','data_collection_permissions':{'required':['none']}}}
json.dump(m,open(p,'w'),indent=2,ensure_ascii=False)
PY
(cd dist/chrome && zip -qr "../tab-rehab-$V-chrome.zip" . -x '.*')
(cd dist/firefox && zip -qr "../tab-rehab-$V-firefox.zip" . -x '.*')
echo "dist/tab-rehab-$V-chrome.zip  (Chrome Web Store, Edge Add-ons)"
echo "dist/tab-rehab-$V-firefox.zip (addons.mozilla.org)"
