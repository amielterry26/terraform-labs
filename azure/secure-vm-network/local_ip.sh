#!/usr/bin/env bash
set -e

# Returns your public IP (used to set allowed_ssh_cidr to x.x.x.x/32)
curl -s https://api.ipify.org
echo