#!/bin/bash

HTML="email.html"
CSS="styles.css"
OUTPUT="email-inline.html"

cp "$HTML" "$OUTPUT"

while read line
do

CLASS=$(echo "$line" | sed -n 's/^\.\([^ ]*\).*/\1/p')

STYLE=$(echo "$line" | sed 's/^[^{]*{//; s/}//')

if [ ! -z "$CLASS" ]
then

sed -i "s/class=\"$CLASS\"/style=\"$STYLE\"/g" "$OUTPUT"

fi

done < "$CSS"

echo "Inline CSS applied → $OUTPUT"