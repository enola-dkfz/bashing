#!/bin/bash -e

new_uuid=$(cat /proc/sys/kernel/random/uuid)

data='{"from":"'$APP1_P1'","id":"'$new_uuid'","metadata":[],"status":"succeeded","body":"ok","task":"'$UUID'","to":["app1.proxy1.broker"]}'
curl -v -X PUT -H "content-type: application/json" -H "$AUTH_HEADER" --data "$data" http://localhost:8081/v1/tasks/$UUID/results/$APP1_P1
