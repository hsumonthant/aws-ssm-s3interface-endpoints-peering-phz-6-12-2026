## Final Testing and Verification

After deploying the multi-region AWS Hub-and-Spoke architecture, I performed infrastructure-level and EC2 instance-level testing to verify connectivity, system services, private IP addressing, and private DNS resolution.

### 1. AWS Systems Manager Status

Verified that all three regional EC2 instances were registered and Online in AWS Systems Manager.

aws ssm describe-instance-information \
  --region ap-southeast-1 \
  --output table \
  --no-cli-pager

aws ssm describe-instance-information \
  --region ap-northeast-1 \
  --output table \
  --no-cli-pager

aws ssm describe-instance-information \
  --region eu-west-1 \
  --output table \
  --no-cli-pager

**Expected Result:** All three instances show `PingStatus: Online`.

### 2. Connect to Private EC2 Instances

Used AWS Systems Manager Session Manager to connect to private EC2 instances without SSH keys, bastion hosts, or public IP addresses.

**Singapore**

aws ssm start-session \
  --region ap-southeast-1 \
  --target <singapore-instance-id>

**Tokyo**

aws ssm start-session \
  --region ap-northeast-1 \
  --target <tokyo-instance-id>

**Ireland**

aws ssm start-session \
  --region eu-west-1 \
  --target <ireland-instance-id>

### 3. Linux System Verification

Executed the following commands inside each EC2 instance through Session Manager.

Check hostname

hostname

Check network interfaces and IP addresses

ip addr

Check SSM Agent service status

sudo systemctl status snap.amazon-ssm-agent.amazon-ssm-agent.service --no-pager

Verify SSM Agent is active

sudo systemctl is-active amazon-ssm-agent

**Expected Result:** SSM Agent service reports `active (running)`.

### 4. Private DNS Resolution Testing

Used `nslookup` inside the EC2 instances to verify private DNS resolution for AWS S3 and Systems Manager endpoints.

Test S3 DNS resolution

nslookup s3.ap-southeast-1.amazonaws.com

Test Singapore SSM DNS resolution

nslookup ssm.ap-southeast-1.amazonaws.com

Test Tokyo SSM DNS resolution

nslookup ssm.ap-northeast-1.amazonaws.com

Test Ireland SSM DNS resolution

nslookup ssm.eu-west-1.amazonaws.com

### 5. Infrastructure Verification

Verified deployed AWS resources using Terraform and AWS CLI.

terraform validate
terraform plan
terraform state list
terraform output

Checked VPC peering connections:

aws ec2 describe-vpc-peering-connections \
  --region ap-southeast-1 \
  --output table \
  --no-cli-pager

Checked VPC endpoints:
aws ec2 describe-vpc-endpoints \
  --region ap-southeast-1 \
  --output table \
  --no-cli-pager

### 6. Final Cleanup Verification

After completing the tests, destroyed the Terraform-managed infrastructure to avoid unnecessary AWS charges.

terraform destroy

Verified Terraform state:

terraform state list

Also verified that project EC2 instances, VPC endpoints, custom AMIs, and associated EBS snapshots were cleaned up across the three AWS regions.

### Testing Summary

| Test Category | Verification |
|---|---|
| AWS Systems Manager | Three regional instances registered Online |
| Session Manager | Connected to private EC2 instances |
| Hostname | Verified instance hostnames |
| IP Address | Inspected private IP addresses and network interfaces |
| Operating System | Verified Ubuntu installation |
| SSM Agent | Checked service status |
| S3 DNS Resolution | Tested centralized S3 private DNS |
| SSM DNS Resolution | Tested regional SSM private DNS |
| VPC Peering | Verified peering connections |
| VPC Endpoints | Checked endpoint configuration and status |
| Terraform Cleanup | Destroyed deployed infrastructure |
| AMI and Snapshot Cleanup | Deregistered project AMIs and deleted associated snapshots |

### Final Outcome

Successfully deployed and tested a three-region AWS Hub-and-Spoke architecture using Terraform and Packer.

The project demonstrated Infrastructure as Code, cross-region VPC peering, private EC2 management through AWS Systems Manager Session Manager, centralized S3 endpoint architecture, regional SSM endpoints, and private DNS resolution.

All project infrastructure, custom AMIs, and associated snapshots were cleaned up after testing to reduce ongoing AWS costs.