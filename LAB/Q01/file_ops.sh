#!/bin/bash
mkdir -p lab
cd lab
echo "Hello Linux" > a.txt
cp a.txt b.txt
mv b.txt c.txt
echo "Files after create, copy and rename:"
ls
echo "Content of c.txt:"
cat c.txt
rm a.txt c.txt
cd ..
rmdir lab
echo "Files and directory removed"
