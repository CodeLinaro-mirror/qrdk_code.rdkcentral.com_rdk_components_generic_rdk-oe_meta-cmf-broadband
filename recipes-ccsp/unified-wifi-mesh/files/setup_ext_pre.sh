#!/bin/sh

#Ensure onewifi is up and running
while [ ! -e /tmp/wifi_initialized ] || [ ! -e /tmp/wifi_dml_complete ] ;
do
   sleep 1;
done

#Run udhcpc to get ipaddr of brlan0 interface for connected clients internet connectivity
brlan0_ip_addr=`ifconfig brlan0 | grep "inet addr:" | cut -d ':' -f2 | cut -d ' ' -f1 | wc -l`
if [ "$brlan0_ip_addr" = 0 ]; then
udhcpc -i  brlan0 -q
fi
