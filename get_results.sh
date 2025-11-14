#!/bin/bash -e

curl -s -X GET -H "content-type: application/json" -H "$AUTH_HEADER" -o results http://localhost:8081/v1/tasks/$UUID/results?wait_count=1
cat results
echo -e '\n'
rm results
