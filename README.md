# Tech Fest Website on AWS
Terraform creates the servers and Ansible configures them.

## Decisions
- VPC 10.0.0.0/16 with two public subnets in two AZs. No NAT gateway, to save cost.
- Nginx for the web servers and for the load balancer.
- The LB server is also the Ansible control machine, because Ansible does not run natively on Windows.
- Web page is sent with the Ansible template module so it shows the hostname.
- Secrets: SSH agent forwarding, keys and tfvars ignored by Git, state in a private S3 bucket.
- SSH: LB only from my IP. Web servers from my IP and from the LB security group.
- Cost: t3.micro, tags on resources, terraform destroy after use.
- Extra: GitHub Actions runs terraform validate.

## Run
1. Create the S3 bucket and SSH key.
2. terraform init, then terraform apply.
3. Create inventory.ini from the output, copy the ansible folder to the LB.
4. ansible-playbook site.yml
5. terraform destroy
