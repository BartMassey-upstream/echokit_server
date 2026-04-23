#!/bin/sh
cp config.$1.toml.tmpl config.toml
while read PAT KEY
do
    sed -i "s|$PAT|$KEY|" config.toml
done < keys.txt
