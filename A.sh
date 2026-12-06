#!/bin/sh

echo "A.sh started"

sema -c S1
./B.sh &

echo "A.sh more work"
echo "waiting for B.sh to finish"

sema -w S1
echo B.sh finished execution
echo A.sh do more work

# cleanup semaphores
sema -d S1
