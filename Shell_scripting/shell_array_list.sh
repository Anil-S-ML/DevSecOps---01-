#! /bin/bash
SERVERS=('google.com' 'yahoo.com' 'bing.com' 'duckduckgo.com' )
echo "The list of servers is: ${SERVERS[@]}"
for SERVER in "${SERVERS[@]}"
    do
    echo "Checking connectivity to $SERVER on port 80..."
    nc -zv $SERVER 80 
done
