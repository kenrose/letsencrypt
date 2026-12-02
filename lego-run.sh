#!/usr/bin/env bash
DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd )"
source "${DIR}/config.sh"

lego run \
  --key-type ec256 --accept-tos \
  --path="${DIR}/.lego" \
  --dns="dreamhost" \
  --email="${LE_EMAIL_ADDRESS}" \
  --domains="${LE_DOMAIN}" \
  --deploy-hook="${DIR}/installcerts.sh"
