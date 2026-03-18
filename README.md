# DigitalBank WireMock Project

A WireMock-based mock server for testing DigitalBank APIs.

## Prerequisites

- Java 17 or higher
- Maven 3.6+

## Project Structure

```
digitalbank-wiremock/
├── pom.xml                                    # Maven configuration
├── src/
│   ├── main/
│   │   ├── java/
│   │   │   └── com/digitalbank/wiremock/
│   │   │       └── MockServer.java           # Main server class
│   │   └── resources/
│   │       └── mappings/                      # Mock API definitions
│   │           ├── get-account.json
│   │           ├── get-transactions.json
│   │           ├── create-transfer.json
│   │           └── error-insufficient-funds.json
│   └── test/
└── README.md
```

## Getting Started

### 1. Build the Project

```bash
mvn clean install
```

### 2. Run the WireMock Server

Run on default port (8080):
```bash
mvn exec:java
```

Run on custom port:
```bash
mvn exec:java -Dexec.args="9090"
```

Or use the WireMock standalone JAR:
```bash
java -jar target/digitalbank-wiremock-1.0.0.jar
```

### 3. Access the Admin UI

Once the server is running, access the admin interface at:
```
http://localhost:8080/__admin
```

## Sample Mock APIs

### 1. Get Account Details

**Request:**
```bash
curl http://localhost:8080/api/accounts/12345
```

**Response:**
```json
{
  "accountId": "12345",
  "accountNumber": "1234567890",
  "accountType": "CHECKING",
  "balance": 5000.50,
  "currency": "USD",
  "status": "ACTIVE",
  "customerId": "CUST-001",
  "customerName": "John Doe",
  "openDate": "2024-01-15",
  "branch": "Main Branch"
}
```

### 2. Get Transaction History

**Request:**
```bash
curl http://localhost:8080/api/accounts/12345/transactions
```

**Response:**
```json
{
  "accountId": "12345",
  "transactions": [
    {
      "transactionId": "TXN-001",
      "date": "2024-03-18",
      "description": "ATM Withdrawal",
      "amount": -100.00,
      "balance": 5000.50,
      "type": "DEBIT"
    },
    ...
  ],
  "totalCount": 3
}
```

### 3. Create Transfer (Success)

**Request:**
```bash
curl -X POST http://localhost:8080/api/transfers \
  -H "Content-Type: application/json" \
  -d '{
    "fromAccount": "12345",
    "toAccount": "67890",
    "amount": 500.00
  }'
```

**Response:** (201 Created)
```json
{
  "transferId": "A1B2C3D4E5F6",
  "fromAccount": "12345",
  "toAccount": "67890",
  "amount": 500.00,
  "status": "COMPLETED",
  "timestamp": "2024-03-18 10:30:00",
  "referenceNumber": "REF-12345678"
}
```

### 4. Create Transfer (Insufficient Funds)

**Request:**
```bash
curl -X POST http://localhost:8080/api/transfers \
  -H "Content-Type: application/json" \
  -d '{
    "fromAccount": "12345",
    "toAccount": "67890",
    "amount": 15000.00
  }'
```

**Response:** (400 Bad Request)
```json
{
  "error": "INSUFFICIENT_FUNDS",
  "message": "Account does not have sufficient funds for this transfer",
  "timestamp": "2024-03-18 10:30:00",
  "details": {
    "requestedAmount": 15000.00,
    "availableBalance": 5000.50
  }
}
```

## Adding New Mocks

1. Create a new JSON file in `src/main/resources/mappings/`
2. Define the request matching criteria and response
3. Restart the server to load the new mock

Example mock structure:
```json
{
  "request": {
    "method": "GET|POST|PUT|DELETE",
    "urlPath": "/api/endpoint",
    "headers": {
      "Content-Type": {
        "equalTo": "application/json"
      }
    }
  },
  "response": {
    "status": 200,
    "headers": {
      "Content-Type": "application/json"
    },
    "jsonBody": {
      "key": "value"
    }
  }
}
```

## Features Used

- **URL Pattern Matching**: Regex patterns for dynamic URLs
- **Request Body Matching**: JSONPath validation
- **Response Templating**: Dynamic values using Handlebars
- **Priority-based Matching**: Handle specific cases before general ones
- **Error Scenarios**: Mock error responses for testing

## WireMock Documentation

- [Official Documentation](https://wiremock.org/)
- [Request Matching](https://wiremock.org/docs/request-matching/)
- [Response Templating](https://wiremock.org/docs/response-templating/)

## Troubleshooting

**Port already in use:**
```bash
# Use a different port
mvn exec:java -Dexec.args="9090"
```

**Changes not reflected:**
- Restart the server after modifying mapping files
- Check the logs for any JSON parsing errors

## License

MIT
