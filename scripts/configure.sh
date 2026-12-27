#!/usr/bin/env bash

config="${1:-config/database.conf}"
value="${2:-true}"


if [[ $value != true ]]; then
	echo "Invalid value: $value" >&2
	exit 1
fi

if [[ ! -f "$config" || ! -r "$config" || ! -w "$config" ]]; then

	echo "Cannot read config: $config" >&2
    	exit 1
else
	echo "Reading config-file: $config"
fi

count=$(grep -c '^backup_enabled=' "$config")
status=$?

if [[ $status -gt 1 || "$count" != 1 ]]; then
	echo "Expected exactly one backup_enabled entry" >&2
	exit 1
fi

backup_enabled_value=$(grep 'backup_enabled=' $config | sed 's/.*backup_enabled=//; s/["[:space:]]//g')

if grep -Fxq "backup_enabled=$value" "$config"; then
	
	echo "Current value of backup_enabled:"
        echo "backup_enabled=$backup_enabled_value"
	echo "Already configured; no change made"	
	exit 0
else
	status=$?
	if [[ $status -gt 1 ]]; then exit 1; fi
fi

tmp=$(mktemp "${config}.XXXXXX") || exit 1
trap 'rm -f -- "$tmp"' EXIT
cp -p  -- "$config" "$tmp" || exit 1
sed "s/^backup_enabled=.*/backup_enabled=$value/" "$config" > "$tmp" || exit 1
mv -- "$tmp" "$config" || exit 1

echo "Current value of backup_enabled:"
echo "backup_enabled=$backup_enabled_value" 
echo "Not configured; updating and enabling backup"

