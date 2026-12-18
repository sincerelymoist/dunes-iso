#!/bin/sh
# Joins the three parts into the ISO and checks it.
cd "$(dirname "$0")" || exit 1
NAME=dunes-linux-26.04-build13-amd64.iso
cat $NAME.part0 $NAME.part1 $NAME.part2 > $NAME || exit 1
if echo "cb3eebe488d75fe6afa7c368272ec4046269a058acdbae61dba6499441ddaa0a  $NAME" | sha256sum -c -; then
    echo "Done: $NAME is complete. You can delete the .part files."
else
    echo "The ISO doesn't match. One of the parts didn't download fully: download it again."
    exit 1
fi
