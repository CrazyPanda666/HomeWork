#!/bin/bash

cd "$(dirname $0)" || exit 1 touch image1.jpg image2.png doc1.txt doc2.pdf script.sh archive.tar.gz 
mkdir images documents scripts archives
for f in *; do
    [ -f "$f" ] || continue
    case "$f" in
        *.tar.gz) dest="archives" ;;
        *.jpg|*.png) dest="images" ;;
        *.txt|*.pdf) dest="documents" ;;
        *.sh) dest="scripts" ;;
        *) continue ;;
    esac
    if [[ "$f" == *.* ]]; then
        ext="${f##*.}"
    else
        ext="(нет)"
    fi
    
    mv -v -- "$f" "$dest/"
done

ls -R images documents scripts archives
