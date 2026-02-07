#!/bin/sh
cd /home/pwnshadow
socat TCP-LISTEN:13332,reuseaddr,fork EXEC:./vuln,stderr