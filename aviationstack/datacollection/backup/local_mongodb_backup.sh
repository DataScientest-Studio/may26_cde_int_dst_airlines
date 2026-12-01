#!/bin/bash

set -euo pipefail

usage() {
    echo "Usage: $0 <database> <username> <password>" >&2
    echo "  database  - MongoDB database to back up" >&2
    echo "  username  - MongoDB user (authenticated against admin db)" >&2
    echo "  password  - Password for the MongoDB user" >&2
}

db="${1:-}"
user="${2:-}"
pw="${3:-}"

missing=()
if [[ -z "$db" ]]; then
    missing+=("database")
fi
if [[ -z "$user" ]]; then
    missing+=("username")
fi
if [[ -z "$pw" ]]; then
    missing+=("password")
fi

if (( ${#missing[@]} > 0 )); then
    echo "Error: missing required parameter(s): ${missing[*]}" >&2
    usage
    exit 1
fi

sudo docker exec my_mongo mongodump \
	--username "$user" \
	--password "$pw" \
	--db "$db" \
	--authenticationDatabase admin \
	--archive --gzip > "bkupfiles/mongo-backup-$db-$(date +%F).archive.gz"
