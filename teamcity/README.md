TeamCity build steps:
1. Checkout repository.
2. Run `bash case-1-ec2-provisioning/scripts/package.sh`.
3. Upload artifact using an AWS service connection/secure credentials:
```bash
aws s3 cp case-1-ec2-provisioning/dist/deployment.zip s3://YOUR-BUCKET/case1/deployment.zip --region ap-southeast-2
```
Do not commit AWS credentials. Configure CodePipeline's S3 source key and CloudFormation deploy action.
