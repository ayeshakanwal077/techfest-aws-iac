# Tech Fest Lab (Lab 15)

Infrastructure provisioning and configuration management for the FJWU Tech Fest web tier in `ap-south-1` using Terraform and Ansible.

## Architecture & Design Decisions
- **Networking & Load Balancing:** Custom VPC, multi-AZ subnets, 2x `t3.micro` EC2 instances, and an Application Load Balancer (`techfest-web-alb-3552943.ap-south-1.elb.amazonaws.com`).
- **Security Groups:** `techfest-web-sg` scopes HTTP (port 80) and SSH (port 22) access.
- **SSH Key Hygiene:** Fixed `techfest-key.pem` formatting (`libcrypto` error) and `chmod 600` permissions; transferred via `scp` to avoid clipboard corruption.
- **Configuration Management:** Ansible playbook installs/manages Nginx across `web1` and `web2` with verified idempotency (`changed=0` on second run).

## Extra Feature
- **Dynamic Hostname Template (`index.html.j2`):** Injects each instance's hostname into the served Tech Fest page, making ALB round-robin distribution (`ip-10-0-1-248` and `ip-10-0-2-204`) directly verifiable.

## Verification
- Ansible `ping`, first run (`changed=3`), and idempotent second run (`changed=0`).
- ALB HTTP `200 OK` checks and multi-request hostname alternation.
