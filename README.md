# Cloud Calendar & Organizer

Serverless cloud calendar app built with AWS.

## Live App
https://d3o651klesu8gt.cloudfront.net

## Architecture
- **Frontend**: S3 + CloudFront
- **Backend**: API Gateway + AWS Lambda (Python)
- **Database**: DynamoDB
- **Notifications**: SNS
- **Auth**: Google OAuth 2.0
- **IaC**: CloudFormation (stack: cloud-calendar)

## Lambda Functions
- CalendarCreateEvent
- CalendarGetEvents
- CalendarDeleteEvent
- CalendarTeamHandler
- CalendarLeaveTeam

## Well-Architected Pillar Scripts
Located in /scripts:
- security_audit.sh - IAM audit
- eliability_test.sh - Operational tests
- performance_test.sh - CloudFront latency
- opex_test.sh - Deploy failure handling
- cost_test.sh - Cost analysis

## Region
us-east-2
