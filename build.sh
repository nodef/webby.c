#!/usr/bin/env bash

# Build script for webby.c
build() {
URL="https://github.com/deplinenoise/webby/archive/refs/heads/master.zip"
ZIP="${URL##*/}"
DIR="webby-master"
mkdir -p .build
cd .build

# Download the release
if [ ! -f "$ZIP" ]; then
  echo "Downloading $ZIP from $URL ..."
  curl -L "$URL" -o "$ZIP"
  echo ""
fi

# Unzip the release
if [ ! -d "$DIR" ]; then
  echo "Unzipping $ZIP to .build/$DIR ..."
  cp "$ZIP" "$ZIP.bak"
  unzip -q "$ZIP"
  rm "$ZIP"
  mv "$ZIP.bak" "$ZIP"
  echo ""
fi
cd ..

# Copy the libs to the package directory
echo "Copying libs to webby/ ..."
rm -rf webby
mkdir -p webby
cp -f ".build/$DIR/webby.h" webby/webby.h
cp -f ".build/$DIR/webby_unix.h"  webby/webby_unix.h
cp -f ".build/$DIR/webby_win32.h" webby/webby_win32.h
cp -f ".build/$DIR/webby.c" webby/webby.c
echo ""
}


# Test the build
test() {
echo "Running tests ..."
clang -I. examples/01-demo.c
./a.out
echo ""
}


# Execute the build and test functions
if [ "$1" == "test" ]; then build && test; else build; fi
