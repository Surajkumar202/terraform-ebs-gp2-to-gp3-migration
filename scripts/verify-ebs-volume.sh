#!/usr/bin/env bash
# Step 28 - Read-only verification of EBS after GP2-to-GP3 migration.
# Usage: ./scripts/verify-ebs-volume.sh vol-0123456789abcdef0 [us-east-1]
set -euo pipefail

VOLUME_ID="${1:?Usage: $0 <volume-id> [aws-region]}"
AWS_REGION="${2:-us-east-1}"

echo "== Volume configuration =="
aws ec2 describe-volumes \
  --region "$AWS_REGION" \
  --volume-ids "$VOLUME_ID" \
  --query 'Volumes[0].{VolumeId:VolumeId,Type:VolumeType,Size:Size,IOPS:Iops,Throughput:Throughput,State:State,AZ:AvailabilityZone,Encrypted:Encrypted}' \
  --output table

echo
echo "== Volume modification status =="
aws ec2 describe-volumes-modifications \
  --region "$AWS_REGION" \
  --volume-ids "$VOLUME_ID" \
  --query 'VolumesModifications[0].{VolumeId:VolumeId,OriginalType:OriginalVolumeType,TargetType:TargetVolumeType,Progress:Progress,State:ModificationState,StartTime:StartTime}' \
  --output table
