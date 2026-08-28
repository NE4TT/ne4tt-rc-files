#!/usr/bin/bash
 curl -s https://dailytao.org | awk '/<p>/{p++} p==2{print; exit} p>=1' | sed -e 's/<[^>]*>//g' | sed '$d' > $HOME/.local/taoquote.txt
