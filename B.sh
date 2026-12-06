#!/bin/sh

echo "Hello from B.sh"
sleep 5
sema -r S1
echo "Bye bye from B.sh"
