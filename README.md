# Public Procurement Transparency Platform

A blockchain-based procurement system built on Stacks using Clarity smart contracts to ensure transparency and prevent corruption in public procurement processes.

## Overview

This platform provides a complete solution for transparent public procurement with the following key features:

- **Open Bidding Process**: Transparent evaluation criteria and public bid submissions
- **Vendor Management**: Qualification tracking and performance history
- **Contract Awards**: Justified decisions with public disclosure
- **Payment Processing**: Milestone-based payments with verification
- **Audit Trail**: Complete transparency of all procurement decisions

## Smart Contracts

### 1. Procurement Registry (`procurement-registry.clar`)
- Central registry for all procurement opportunities
- Manages procurement lifecycle and status tracking
- Handles evaluation criteria and requirements

### 2. Vendor Management (`vendor-management.clar`)
- Vendor registration and qualification tracking
- Performance history and rating system
- Blacklist management for non-compliant vendors

### 3. Bidding System (`bidding-system.clar`)
- Secure bid submission and management
- Bid evaluation and scoring
- Transparent bid comparison and ranking

### 4. Contract Awards (`contract-awards.clar`)
- Contract award decisions with justification
- Public disclosure of award criteria
- Contract terms and milestone definition

### 5. Payment Processing (`payment-processing.clar`)
- Milestone-based payment system
- Payment verification and approval workflow
- Financial transparency and audit trail

## Key Features

### Transparency
- All procurement activities are recorded on-chain
- Public access to bid evaluations and award decisions
- Complete audit trail of all transactions

### Anti-Corruption Measures
- Transparent evaluation criteria
- Public disclosure requirements
- Immutable record keeping
- Performance-based vendor ratings

### Efficiency
- Automated bid evaluation
- Streamlined approval workflows
- Digital contract management
- Real-time status tracking

## Data Types

### Procurement
- ID, title, description, budget
- Requirements and evaluation criteria
- Timeline and status tracking
- Responsible authority information

### Vendor
- Registration details and qualifications
- Performance history and ratings
- Compliance status and certifications
- Contact and business information

### Bid
- Vendor ID and procurement reference
- Technical and financial proposals
- Submission timestamp and status
- Evaluation scores and rankings

### Contract
- Award details and justification
- Terms, conditions, and milestones
- Payment schedule and verification
- Performance tracking and completion

## Usage

1. **Procurement Creation**: Authorities create procurement opportunities with clear criteria
2. **Vendor Registration**: Vendors register and maintain their qualification profiles
3. **Bid Submission**: Qualified vendors submit competitive bids
4. **Evaluation Process**: Transparent evaluation using predefined criteria
5. **Contract Award**: Public award decision with full justification
6. **Payment Processing**: Milestone-based payments with verification
7. **Audit and Reporting**: Complete transparency and audit trail

## Testing

The platform includes comprehensive tests using Vitest to ensure all functionality works correctly and securely.

## Configuration

- `Clarinet.toml`: Clarinet configuration for local development
- `package.json`: Node.js dependencies and test scripts
