#!/bin/bash
echo "=== SECURITY PILLAR: IAM Audit ==="
echo ""

echo "--- IAM Role: CalendarLambdaRole ---"
aws iam get-role --role-name CalendarLambdaRole --region us-east-2 --query 'Role.{Name:RoleName, Created:CreateDate}' --output table

echo ""
echo "--- Inline Policies ---"
aws iam list-role-policies --role-name CalendarLambdaRole --region us-east-2

echo ""
echo "--- Policy Details ---"
aws iam get-role-policy --role-name CalendarLambdaRole --policy-name DynamoDBAccess --region us-east-2 --query 'PolicyDocument' --output json

echo ""
echo "--- Checking for Wildcard Actions ---"
aws iam get-role-policy --role-name CalendarLambdaRole --policy-name DynamoDBAccess --region us-east-2 --query 'PolicyDocument.Statement[?Action==*]' --output json

echo ""
echo "--- Root Account MFA Check ---"
aws iam get-account-summary --query 'SummaryMap.{MFAEnabled:AccountMFAEnabled,UsersWithMFA:MFADevicesInUse}' --output table

echo ""
echo "=== AUDIT COMPLETE ==="
