# Monorepo CI Pipeline (Jenkins)

This repository contains a production-grade CI pipeline for a monorepo with 3 microservices:
- user-service (Node.js)
- transaction-service (Python)
- notification-service (Go)

## Pipeline Stages
1. Detect changed services
2. Lint
3. Unit tests + coverage
4. Security scans
5. Docker build & push
6. Manual approval

## Diagram
[CI Pipeline Diagram Placeholder]

## Usage
Push to main/develop → Jenkins triggers → CI runs only on changed services.
