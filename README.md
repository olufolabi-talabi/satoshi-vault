# SatoshiVault 🏦

[![Clarity Version](https://img.shields.io/badge/Clarity-v3-blue.svg)](https://clarity-lang.org/)
[![License](https://img.shields.io/badge/License-ISC-green.svg)](LICENSE)
[![Tests](https://img.shields.io/badge/Tests-Vitest-yellow.svg)](https://vitest.dev/)

A decentralized lending protocol on Stacks that enables users to lock Bitcoin as collateral and access on-chain liquidity without relinquishing ownership. Built for Bitcoiners, governed by Bitcoin standards.

## 🌟 Overview

SatoshiVault is a Bitcoin-collateralized loan engine operating on the Stacks smart contract layer. It allows users to deposit BTC as collateral (via Stacks-wrapped BTC or pegged mechanisms) and borrow against it. The protocol ensures robust collateral management, enforces liquidation thresholds, supports dynamic governance, and integrates real-time BTC pricing via trusted oracles.

### Key Features

- **Bitcoin Collateralization**: Lock BTC as collateral for loans
- **Over-collateralized Lending**: Minimum 150% collateral ratio
- **Automated Liquidation**: Protects protocol from under-collateralized positions
- **Dynamic Interest Calculation**: Real-time interest accrual per block
- **Multi-Asset Support**: Extensible to support BTC and STX
- **Governance Controls**: Owner-managed parameters and price feeds
- **Trustless Finance**: Smart contract-based execution

## 📋 Protocol Parameters

| Parameter | Value | Description |
|-----------|--------|-------------|
| Minimum Collateral Ratio | 150% | Required collateral to loan ratio |
| Liquidation Threshold | 120% | Ratio below which positions can be liquidated |
| Platform Fee | 1% | Protocol fee on loans |
| Interest Rate | 5% | Annual interest rate on loans |
| Supported Assets | BTC, STX | Currently supported collateral assets |

## 🏗️ Smart Contract Architecture

### Core Functions

#### Platform Management

- `initialize-platform`: Initialize the protocol (owner only)
- `update-collateral-ratio`: Adjust minimum collateral requirements
- `update-liquidation-threshold`: Modify liquidation parameters
- `update-price-feed`: Update asset prices via oracle

#### Lending Operations

- `deposit-collateral`: Deposit BTC as collateral
- `request-loan`: Create a new collateralized loan
- `repay-loan`: Repay loan with interest to reclaim collateral

#### Data Retrieval

- `get-loan-details`: Retrieve specific loan information
- `get-user-loans`: Get all active loans for a user
- `get-platform-stats`: Protocol statistics and parameters

### Data Structures

```clarity
;; Loan Structure
{
  borrower: principal,
  collateral-amount: uint,
  loan-amount: uint,
  interest-rate: uint,
  start-height: uint,
  last-interest-calc: uint,
  status: (string-ascii 20)
}
```

## 🚀 Getting Started

### Prerequisites

- [Clarinet](https://github.com/hirosystems/clarinet) - Stacks smart contract development tool
- [Node.js](https://nodejs.org/) (v16 or higher)
- [Git](https://git-scm.com/)

### Installation

1. **Clone the repository**

   ```bash
   git clone https://github.com/olufolabi-talabi/satoshi-vault.git
   cd satoshi-vault
   ```

2. **Install dependencies**

   ```bash
   npm install
   ```

3. **Check contract syntax**

   ```bash
   clarinet check
   ```

4. **Run tests**

   ```bash
   npm test
   ```

### Contract Deployment

1. **Deploy to Devnet**

   ```bash
   clarinet integrate
   ```

2. **Deploy to Testnet**

   ```bash
   clarinet deploy --testnet
   ```

## 🧪 Testing

The project uses Vitest with the Clarinet SDK for comprehensive testing.

### Run Tests

```bash
# Run all tests
npm test

# Run tests with coverage and cost analysis
npm run test:report

# Watch mode for development
npm run test:watch
```

### Test Structure

```text
tests/
├── satoshi-vault.test.ts    # Main contract tests
└── ...                     # Additional test files
```

## 📊 Usage Examples

### Initialize Platform

```typescript
const result = simnet.callPublicFn(
  "satoshi-vault",
  "initialize-platform",
  [],
  contractOwner
);
```

### Request a Loan

```typescript
const collateralAmount = 1000000; // 1 BTC in sats
const loanAmount = 50000;         // Loan amount

const result = simnet.callPublicFn(
  "satoshi-vault",
  "request-loan",
  [Cl.uint(collateralAmount), Cl.uint(loanAmount)],
  borrower
);
```

### Update Price Feed

```typescript
const newPrice = 50000; // $50,000 per BTC

const result = simnet.callPublicFn(
  "satoshi-vault",
  "update-price-feed",
  [Cl.stringAscii("BTC"), Cl.uint(newPrice)],
  contractOwner
);
```

## 🔧 Configuration

### Network Settings

The project includes configuration for multiple networks:

- **Devnet**: Local development (`settings/Devnet.toml`)
- **Testnet**: Stacks testnet (`settings/Testnet.toml`)
- **Mainnet**: Stacks mainnet (`settings/Mainnet.toml`)

### Contract Parameters

Key parameters can be adjusted through governance functions:

```clarity
;; Update minimum collateral ratio (owner only)
(contract-call? .satoshi-vault update-collateral-ratio u160) ;; 160%

;; Update liquidation threshold (owner only)
(contract-call? .satoshi-vault update-liquidation-threshold u125) ;; 125%
```

## 🛡️ Security Considerations

### Access Controls

- Owner-only functions for critical parameters
- Borrower validation for loan operations
- Input validation for all public functions

### Risk Management

- Over-collateralization requirements
- Automated liquidation mechanisms
- Interest rate calculations per block

### Error Handling

Comprehensive error codes for different failure scenarios:

- `ERR-NOT-AUTHORIZED` (100): Unauthorized access
- `ERR-INSUFFICIENT-COLLATERAL` (101): Below minimum collateral
- `ERR-LOAN-NOT-FOUND` (107): Invalid loan ID
- `ERR-INVALID-PRICE` (110): Invalid price data

## 🔮 Roadmap

- [ ] **Phase 1**: Core lending functionality
- [ ] **Phase 2**: Advanced liquidation mechanisms
- [ ] **Phase 3**: Multi-asset collateral support
- [ ] **Phase 4**: Governance token integration
- [ ] **Phase 5**: Cross-chain compatibility

## 🤝 Contributing

We welcome contributions from the community! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Development Guidelines

- Follow Clarity best practices
- Write comprehensive tests
- Update documentation for new features
- Ensure all tests pass before submitting PR

## 📄 License

This project is licensed under the ISC License - see the [LICENSE](LICENSE) file for details.
