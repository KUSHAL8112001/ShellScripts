#!/bin/bash
#This script will tell you if the the service entered by user is active or not
#Function to start or stop the service
function update_service()
{
        if [[ $updated_status == "STOP" ]]
        then
                echo "Stoping the service ... "
                sudo systemctl stop "$service_requested"
                echo "Current status is -- $(systemctl status $service_requested | grep "Active" | awk '{ print $2}')"

        elif [[ $updated_status == "START" ]]
        then
                echo "Starting the service "
                sudo systemctl start "$service_requested"
                echo "Current status is -- $(systemctl status $service_requested | grep "Active" | awk '{ print $2}')"
        else
                echo "Thanks and have a nice day "
        fi
}

read -p "Tell the status of the service that you need :: " service_requested

service_status=$(systemctl status $service_requested | grep "Active" | awk '{ print $2}')

#Check the status of the service

if [[ $service_status == "active" ]]
then
        echo "The service is active"
        read -p "Enter stop to stop the service :: " updated_status
        updated_status=$( echo "$updated_status"| tr "[:lower:]" "[:upper:]" )
        update_service
else
        echo "The service is inactive"
        read -p "Enter start to start the service :: " updated_status
        updated_status=$( echo "$updated_status"| tr "[:lower:]" "[:upper:]" )
        update_service
fi
