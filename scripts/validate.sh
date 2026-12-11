#!/bin/bash

FW_IP=$1

echo "===== ROUTES ====="

ssh admin@$FW_IP \
"get router info routing-table all"

echo ""

echo "===== DNS ====="

ssh admin@$FW_IP \
"show system dns"

echo ""

echo "===== NTP ====="

ssh admin@$FW_IP \
"diagnose sys ntp status"

echo ""

echo "===== SYSTEM SETTINGS ====="

ssh admin@$FW_IP \
"show system settings"

echo ""

echo "===== SESSION TTL ====="

ssh admin@$FW_IP \
"show system session-ttl"