#!/bin/bash

LOG_FILE="app.log"

echo "===== Log Analysis Report ====="

echo ""
echo "Total Requests:"
grep -c "GET" $LOG_FILE

echo ""
echo "Successful Requests (200):"
grep -c "200" $LOG_FILE

echo ""
echo "Client Errors (4xx):"
grep -E -c " 4[0-9]{2} " $LOG_FILE

echo ""
echo "Server Errors (5xx):"
grep -E -c " 5[0-9]{2} " $LOG_FILE

echo ""
echo "Application Errors:"
grep -c "ERROR" $LOG_FILE

echo ""
echo "Slow Endpoint Hits:"
grep -c "Data endpoint hit" $LOG_FILE

echo ""
echo "===== End of Report ====="
