# Case 1 – EC2 provisioning

Flow: GitHub → TeamCity → S3 → EventBridge → CodePipeline → CloudFormation → EC2.

`templates/ec2.yaml` creates an EC2 instance and security group in an existing VPC/subnet. It attaches an SSM instance profile and opens no inbound ports.

Deploy manually:
```bash
aws cloudformation deploy --template-file templates/ec2.yaml --stack-name case1-ec2 --parameter-overrides VpcId=vpc-xxxxxxxx SubnetId=subnet-xxxxxxxx --capabilities CAPABILITY_IAM --region ap-southeast-2
```

TeamCity: run `bash case-1-ec2-provisioning/scripts/package.sh`, then upload `dist/deployment.zip` to `s3://YOUR-BUCKET/case1/deployment.zip`.

Create a CodePipeline S3 source + CloudFormation deploy action. Add an EventBridge rule matching the bucket and `case1/` prefix to start the pipeline.
