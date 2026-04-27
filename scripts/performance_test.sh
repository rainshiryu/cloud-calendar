#!/bin/bash
echo "=== PERFORMANCE PILLAR: CloudFront Latency Test ==="
CLOUDFRONT="https://d3o651klesu8gt.cloudfront.net"
API="https://57posyl468.execute-api.us-east-2.amazonaws.com/prod/events"
echo "--- CloudFront Response Times (5 requests) ---"
for i in 1 2 3 4 5; do
  TIME=$(curl -s -o /dev/null -w "%{time_total}" $CLOUDFRONT)
  echo "Request $i: ${TIME}s"
done
echo ""
echo "--- CloudFront vs Direct API Latency ---"
CF_TIME=$(curl -s -o /dev/null -w "%{time_total}" $CLOUDFRONT)
echo "CloudFront: ${CF_TIME}s"
API_TIME=$(curl -s -o /dev/null -w "%{time_total}" $API)
echo "API Gateway: ${API_TIME}s"
echo ""
echo "--- Cache Hit Check ---"
curl -sI $CLOUDFRONT | grep -i "x-cache"
echo ""
echo "--- Distribution Status ---"
aws cloudfront get-distribution --id E21GV148DWP9OD --region us-east-2 --query 'Distribution.{Status:Status,DomainName:DomainName}' --output table
echo "=== PERFORMANCE TEST COMPLETE ==="
