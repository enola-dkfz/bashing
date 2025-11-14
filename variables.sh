#!/bin/bash -e

export PROXY1_ID="proxy1.broker"
export PROXY2_ID="proxy2.broker"
export APP1_ID_SHORT="app1"
export APP2_ID_SHORT="app2"
export APP1_P1=${APP1_ID_SHORT}.$PROXY1_ID
export APP2_P2=${APP2_ID_SHORT}.$PROXY2_ID
export APP_KEY="App1Secret"
export AUTH_HEADER="Authorization: ApiKey $APP1_P1 $APP_KEY"
export P1="http://localhost:8081" 

export BODY_REQ="Gimme the specimens"
export BODY_RES="You're gonna get the specimens"

