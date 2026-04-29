#!/bin/bash

FILE="email.html"

echo "Checking for float usage..."

grep "float:" "$FILE" && echo "WARNING: float found"

echo "Checking for absolute positioning..."

grep "position:absolute" "$FILE" && echo "WARNING: absolute positioning found"

echo "Checking for external fonts..."

grep "@import" "$FILE" && echo "WARNING: external font found"

echo "Checking image width attributes..."

grep "<img" "$FILE" | grep -v "width=" && \
echo "WARNING: image missing width attribute"

echo "Validation complete."