#!/bin/bash
echo "=== COST PILLAR: Cost Analysis ==="
echo ""
echo "--- AWS Cost Explorer (last 7 days) ---"
aws ce get-cost-and-usage \
  --time-period Start=$(date -d '7 days ago' +%Y-%m-%d),End=$(date +%Y-%m-%d) \
  --granularity DAILY \
  --metrics BlendedCost \
  --region us-east-1 \
  --query 'ResultsByTime[*].{Date:TimePeriod.Start,Cost:Total.BlendedCost.Amount}' \
  --output table
echo ""
echo "--- Lambda Invocation Count (last 7 days) ---"
aws cloudwatch get-metric-statistics \
  --namespace AWS/Lambda \
  --metric-name Invocations \
  --start-time $(date -d '7 days ago' -u +%Y-%m-%dT%H:%M:%SZ) \
  --end-time $(date -u +%Y-%m-%dT%H:%M:%SZ) \
  --period 604800 \
  --statistics Sum \
  --region us-east-2 \
  --query 'Datapoints[0].Sum' \
  --output text
echo ""
echo "=== COST TEST COMPLETE ==="
