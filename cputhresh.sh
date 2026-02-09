#Script to monitor CPU and memory
#!/bin/bash
count=0
FILE="/home/kushal/shell/git_projects/logfile/cputhresh.log"
printf "This script tells the CPU and Memory status \n \t *************** \n"
cpu=$( vmstat 1 2 |tail -1 | awk '{print 100 - $15}')

printf "The current CPU usage is $cpu \n"
if [[ $cpu -ge 30 ]]
then
        count=$(($count+1))
        printf "\t *** WARNING *** \n"
        printf "CPU Usage is $cpu percent \n"
fi
#Script to tell about memory usage of root and gives alert if greater than 20
rootmem=$( df -h | grep '/dev/sdd' | awk '{print $5}'| tr -d "%" )
printf "Memory usage of /dev/sdd is ${rootmem}%% \n"

if [[ $rootmem -ge 40 ]]
then
        count=$(($count+1))
        printf "\t *** WARNING *** \n"
        printf "The memory useage of /dev/sdd greater than 40\n "
fi
#Script to tell memory usage of C drive and gives alert if greater than 20
cmem=$( df -h | grep 'C:' | awk '{print $5}'| tr -d "%" )
printf "Memory useage of C drive is ${cmem}%%\n"

if [[ $cmem -ge 20 ]]
then
        count=$(($count+1))
        printf "\t *** WARNING *** \n"
        printf "Memory useage of C drive is greater than 20 \n"
fi
hn=$(hostname -I)
report="$(date) :::HOSTNAME - $hn ::: CPU - $cpu%% ::: /dev/sdd - $rootmem%% ::: C Drive - $cmem%% \n"
printf "$report" >> $FILE
printf "\n"


printf "Number of issues found is $count \n "
