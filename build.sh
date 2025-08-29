#!/bin/bash

CMD="echo docker"
TAG=${1:-dev}

$CMD buildx build -t repoadm:$TAG .
$CMD tag repoadm:$TAG ghcr.io/opensvc/repoadm:$TAG
$CMD push ghcr.io/opensvc/repoadm:$TAG
