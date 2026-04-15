#!/bin/bash

# memory free waring sms
TOTAL=$(free -th | awk 'NR==2 {print $2}')
FREE=$(free -th | awk 'NR==2 {print $7}')
echo "Total ram $TOTAL"
echo  "free ram space $FREE" 

