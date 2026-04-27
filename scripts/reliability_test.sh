#!/bin/bash
echo "=== RELIABILITY PILLAR: Operational Test ==="
echo ""

API="https://57posyl468.execute-api.us-east-2.amazonaws.com/prod"

echo "--- Testing Events Endpoint ---"
STATUS=
echo "GET /events status: "
[ "" == "200" ] && echo "PASS" || echo "FAIL"

echo ""
echo "--- Testing Teams Endpoint ---"
STATUS=
echo "GET /teams status: "
[ "" == "200" ] && echo "PASS" || echo "FAIL"

echo ""
echo "--- Testing Create Event ---"
STATUS=
echo "POST /events status: "
[ "" == "200" ] && echo "PASS" || echo "FAIL"

echo ""
echo "--- Lambda Health Check ---"
aws lambda get-function-configuration --function-name CalendarCreateEvent --region us-east-2 --query '{State:State,LastStatus:LastUpdateStatus}' --output table
aws lambda get-function-configuration --function-name CalendarTeamHandler --region us-east-2 --query '{State:State,LastStatus:LastUpdateStatus}' --output table

echo ""
echo "=== ALL TESTS COMPLETE ==="
