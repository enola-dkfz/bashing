#!/bin/bash -e

curl -s -X GET -H "content-type: application/json" -H "$AUTH_HEADER" -o tasks http://localhost:8081/v1/tasks?to=$APP1_P1\&filter=todo
cat tasks
echo -e '\n'
rm tasks