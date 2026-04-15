#!/bin/bash

# Disk space check
df -th

# Mount point check
lsblk 

# User Create 
var="pankaj"
useradd -m -s /bin/bash -d ~/$var -c "This user create by shell scripting for testing purposh" $var

