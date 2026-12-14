#!/bin/sh
# Rebuilds index.html from src/ (head.html = styles + markup, core.js = ZIP/project parser, ui.js = interface)
python3 - <<'PY'
s=open('src/head.html').read(); i=s.index('</style>')+8
html='<!doctype html>\n<html lang="ar" dir="rtl">\n<head>\n<meta charset="utf-8">\n<meta name="viewport" content="width=device-width, initial-scale=1">\n'+s[:i]+'\n</head>\n<body>'+s[i:]+'<script>\n'+open('src/core.js').read()+'\n'+open('src/kt.js').read()+'\n'+open('src/ui.js').read()+'\n</script>\n</body>\n</html>\n'
open('index.html','w').write(html)
PY
