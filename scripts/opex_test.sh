#!/bin/bash
echo "=== OPERATIONAL EXCELLENCE PILLAR: Deploy Failure Handling ==="
echo ""
echo "--- Current Stack Status ---"
aws cloudformation describe-stacks --stack-name cloud-calendar --region us-east-2 --query 'Stacks[0].{Status:StackStatus,LastUpdated:LastUpdatedTime}' --output table
echo ""
echo "--- Stack Events (last 5) ---"
aws cloudformation describe-stack-events --stack-name cloud-calendar --region us-east-2 --query 'StackEvents[:5].{Time:Timestamp,Status:ResourceStatus,Resource:LogicalResourceId}' --output table
echo ""
echo "--- Simulating Bad Deploy ---"
aws cloudformation update-stack --stack-name cloud-calendar --region us-east-2 --use-previous-template --parameters ParameterKey=InvalidParam,ParameterValue=bad 2>&1 | head -5
echo ""
echo "--- Rollback Protection Check ---"
aws cloudformation describe-stacks --stack-name cloud-calendar --region us-east-2 --query 'Stacks[0].{RollbackConfig:RollbackConfiguration,EnableTerminationProtection:EnableTerminationProtection}' --output json
echo "=== OPEX TEST COMPLETE ==="
