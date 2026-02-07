#!/bin/sh
cd /home/pwnshadow
socat TCP-LISTEN:13334,reuseaddr,fork EXEC:./workshop,stderr