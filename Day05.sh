#!/bin/bash

# user and group managenment 
USERS=("raj" "sam" "lucky" "ram" "anju" "manisha") 
Default_password=("abc123")

ID=$(cat /etc/passwd | awk -F ":" '{print $1}')

if($ID == $USERS)then
    echo "some user are allready exit"
    for (i=0; i>=$ID; i++) do 
        useradd -m "THIS USER CREATE BY SCRIPT" $USER
    done
fi
    