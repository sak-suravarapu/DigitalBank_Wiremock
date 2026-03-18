#!/bin/bash

# Test script for DigitalBank WireMock APIs
# Make sure the WireMock server is running before executing this script

echo "===========================================" echo "Testing DigitalBank WireMock APIs"
echo "==========================================="
echo ""

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Test 1: Get Account Details
echo -e "${BLUE}1. Testing GET /api/accounts/12345${NC}"
curl -s http://localhost:8080/api/accounts/12345 | jq .
echo ""

# Test 2: Get Transactions
echo -e "${BLUE}2. Testing GET /api/accounts/12345/transactions${NC}"
curl -s http://localhost:8080/api/accounts/12345/transactions | jq .
echo ""

# Test 3: Create Transfer (Success)
echo -e "${BLUE}3. Testing POST /api/transfers (Success scenario - amount: 500)${NC}"
curl -s -X POST http://localhost:8080/api/transfers \
  -H "Content-Type: application/json" \
  -d '{"fromAccount":"12345","toAccount":"67890","amount":500.00}' | jq .
echo ""

# Test 4: Create Transfer (Insufficient Funds)
echo -e "${BLUE}4. Testing POST /api/transfers (Error scenario - amount: 15000)${NC}"
curl -s -X POST http://localhost:8080/api/transfers \
  -H "Content-Type: application/json" \
  -d '{"fromAccount":"12345","toAccount":"67890","amount":15000.00}' | jq .
echo ""

# Test 5: Different Account ID
echo -e "${BLUE}5. Testing GET /api/accounts/99999 (Different account)${NC}"
curl -s http://localhost:8080/api/accounts/99999 | jq .
echo ""

echo -e "${GREEN}✓ All tests completed!${NC}"
echo ""
echo "WireMock Admin UI: http://localhost:8080/__admin"
