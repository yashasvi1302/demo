#!/bin/bash
if [ $EUID == 0 ]; then
	echo "=============+=============="
	echo "keylogger"
	echo "=============+=============="
else
	echo "switch user to root"
	  exit 1
fi

pk=$(od --version | grep od | awk '{print $4}')

if [ "$pk" == "9.7" ]; then
        echo "=============+================"	
	echo "welcome to showkey"
	echo "=============+================"
else
	sudo apt install coreutils -y
	echo "=============+==============="
	echo "Showkey Install Successfully."
	echo "=============+==============="
fi

echo "========================+=============================="
echo "[1] select this Option to Octal code: "
echo "[2] select this Option to Hax code: "
echo "[3] select this Optin to Ascii code: "
echo "[4] select this Option to Hax + Ascii code: "
read -p "select your Option: " u
echo "========================+=============================="
echo "--------------------------++-------------------------"
if [ $u == 1 ]; then
    read -p "Enter Your Keyword: " Oc
    echo "$oc" >> $oc.txt
    od -An -b -t o1 $oc.txt
echo "--------------------------++-------------------------"  
elif [ $u == 2 ]; then
   read -p "Enter Your Keyword: " Hax
   echo "$hax" >> $hax.txt
   od -An -tx1 $hax.txt
echo "--------------------------++-------------------------"
elif [ $u == 3 ]; then
     read -p "Enter Your Keyword: " Ascii
     echo "$ascii" >> $ascii.txt
     od -An -vtu1 $ascii.txt
echo "--------------------------++--------------------------"  
elif [ $u == 4 ]; then
     read -p "Enter Your Keyword: " hax_ascii
     echo "$hax_ascii" >> $hax_ascii.txt
     od -An -tx1 -c $hax_ascii.txt    	
echo "--------------------------++--------------------------"
else
echo "===================++================"	
       echo "WRONG OPTION SELECTED"
echo "===================++================"       
       exit 1
fi


