# Digital Banking Application

![Status](https://img.shields.io/badge/status-work%20in%20progress-orange)
![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)
![Supabase](https://img.shields.io/badge/Supabase-3FCF8E?logo=supabase&logoColor=white)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-4169E1?logo=postgresql&logoColor=white)
![License](https://img.shields.io/badge/license-MIT-green)

A mobile-first digital banking and wallet application built with Flutter, Dart, Supabase and PostgreSQL.

> **Architecture Evolution:** This project initially used NestJS with TypeScript as its backend technology, with PostgreSQL and Drizzle ORM for database management. During development, I transitioned from a custom NestJS backend to Supabase to simplify backend infrastructure and leverage its managed authentication, database and backend services. Consequently, earlier descriptions of this project may reference NestJS, reflecting the architecture originally adopted during development. The current architecture uses Supabase instead.

> **Status:** In active development. Features are marked as implemented only when the corresponding code exists. Flutter client implementation and backend integration are tracked separately where applicable.

## Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Technology Stack](#technology-stack)
- [System Architecture](#system-architecture)
- [Architectural Decisions](#architectural-decisions)
- [Security and Authentication](#security-and-authentication)
- [Financial Transaction Integrity](#financial-transaction-integrity)
- [Database Design](#database-design)
- [Data Access Design](#data-access-design)
- [Testing](#testing)
- [Getting Started](#getting-started)
- [Current Status and Future Work](#current-status-and-future-work)
- [License](#license)
- [Disclaimer](#disclaimer)

## Overview

This project explores secure authentication, mobile application architecture, relational data modeling and reliable financial transaction processing.

Flutter powers the mobile client, while Supabase provides the backend infrastructure, authentication services and PostgreSQL database.

The architecture emphasizes separation of concerns, explicit business rules, database-level security and data integrity.

The goal is not only to ship features but also to apply the engineering principles needed to build maintainable software that handles sensitive user information and financial operations.

## Features

| # | Feature | Description | Status |
|---|---------|-------------|--------|
| 1 | Authentication | User registration, login and authentication management | Flutter client built |
| 2 | Home dashboard | Personalized overview with wallet balance, transaction history and quick actions | Flutter UI built |
| 3 | Fund Account | Add money to the wallet through supported funding methods | Flutter implementation completed |
| 4 | Same-bank transfers | Transfer funds between accounts within the same bank | Flutter implementation completed |
| 5 | Other-bank transfers | Transfer funds to accounts in other banks | Flutter implementation completed |
| 6 | Card management | Manage payment cards linked to the account | Planned |
| 7 | Customer care | In-app access to customer support | Planned |
| 8 | Notifications | Account and transaction alerts | Planned |
| 9 | Wallet balance management | Manage and track wallet balances | In progress |
| 10 | Airtime purchases | Buy airtime directly from the wallet | Planned |
| 11 | Loan applications | Apply for and track loans | Planned |
| 12 | Transaction history | Browse past transactions with their statuses | Planned |
| 13 | Monthly financial insights | Monthly summaries of spending and activity | Planned |
| 14 | Account settings | Manage profile and security preferences | Planned |

The completion status of Flutter implementations does not automatically imply that the corresponding backend workflows have been integrated.

## Technology Stack

| Layer | Technology |
|-------|------------|
| Mobile client | Flutter, Dart |
| State management | BLoC |
| Mobile architecture | Model View ViewModel |
| Navigation | go_router |
| HTTP client | Dio |
| Dependency Injection | GetIt, Injectable |
| Backend platform | Supabase |
| Authentication | Supabase Auth |
| Database | Supabase PostgreSQL |
| Database access | Supabase Flutter SDK |
| Database security | PostgreSQL Row Level Security (RLS) |
| Database operations | PostgreSQL functions and Supabase RPC |
| File storage | Supabase Storage |
| Version control | Git |

## System Architecture

The diagram below illustrates the current intended architecture.

```mermaid
flowchart TD
    A["Flutter UI (View)"] --> B["ViewModel (BLoC pattern was chosen)"]
    B --> C["BLoC (Event to State)"]
    C --> D["Repository and Service Layer"]
    D --> E["Supabase Client"]
    E --> F["Supabase Authentication"]
    E --> G["Supabase Data API / RPC"]
    G --> H["PostgreSQL Functions"]
    H --> I[("Supabase PostgreSQL")]
    I --> J["Row Level Security (RLS)"]
```

### Architectural Responsibilities

| Layer | Responsibility |
|-------|----------------|
| Presentation (View) | Renders application state and collects user input |
| Presentation logic (ViewModel) | Exposes presentation-ready state and coordinates interactions between views and application services. The BLoC pattern was chosen so the Bloc package is being used |
| State management (BLoC) | Coordinates user events, asynchronous operations and UI state transitions |
| Data access (Repository and services) | Communicates with Supabase and hides infrastructure details from the presentation layer |
| Authentication (Supabase Auth) | Handles user identity, registration, login and authentication sessions |
| Backend services (Supabase) | Provides database access, authentication, RPC and related backend infrastructure |
| Persistence (PostgreSQL) | Stores relational application data and enforces database constraints |
| Database security (RLS) | Restricts database operations according to authenticated user identity and access policies |

## Architectural Decisions

### 1. MVVM and Separation of Concerns

The mobile app follows the Model-View-ViewModel pattern.

- **Model:** Application data and domain concepts.
- **View:** Displays state and forwards user interactions.
- **ViewModel:** Coordinates presentation logic and exposes state for the view to render.

MVVM keeps presentation code from becoming tightly coupled to application logic, which improves testability and maintainability and lets the UI evolve independently of data-access and business concerns.

MVVM defines the architectural responsibilities, while BLoC structures the event-driven state transitions inside them.

### 2. BLoC for Predictable State Management

BLoC is chosen over more permissive state-management approaches because it enforces explicit event-to-state transitions and a clear separation between presentation and application logic.

Instead of letting UI components mutate state arbitrarily, state changes are organized around events and emitted states.

This makes asynchronous workflows such as authentication, wallet retrieval and financial transactions easier to reason about and test. It also supports consistent handling of loading, success, empty and failure states.

The advantage is architectural discipline and testability, not a claim that BLoC is universally better or faster than alternatives.

### 3. Supabase for Backend Infrastructure

Supabase provides the backend infrastructure without requiring a separately maintained NestJS application.

It offers managed authentication, PostgreSQL database hosting, database APIs, Row Level Security and database functions.

This approach reduces the infrastructure and maintenance overhead associated with managing a custom backend while retaining the flexibility of PostgreSQL.

Business-critical operations can be encapsulated in PostgreSQL functions and exposed through Supabase RPC.

### 4. PostgreSQL and Relational Data Modeling

PostgreSQL is used as the primary database because of its relational capabilities, consistency guarantees and support for complex queries and transactions.

The database schema is designed around core banking entities such as users, wallets and transactions.

Database constraints and transaction mechanisms provide additional protection against inconsistent financial records.

### 5. Row Level Security (RLS)

Row Level Security provides database-level access control.

Rather than relying exclusively on application-side checks, RLS policies restrict which records authenticated users can read or modify.

This helps prevent users from accessing another user's financial information through manipulated client-side requests.

RLS policies are designed around authenticated user identity and must be enabled and configured for all relevant tables.

## Security and Authentication

The application is designed around database-enforced security boundaries and managed authentication.

- **Authentication:** Supabase Auth handles user registration, login and identity management.
- **Authorization:** Supabase RLS policies restrict access to resources according to the authenticated user's identity.
- **Session management:** Supabase manages authentication sessions and token refresh.
- **Input validation:** Database constraints, RLS policies and database functions enforce critical rules. Client-side validation is for usability, not security.
- **Sensitive data:** Authentication tokens, service-role keys and other secrets must never appear in logs or version control.
- **Account protection:** Session management and additional security checks protect sensitive account operations.

A valid authentication token establishes an authenticated identity. It does not automatically authorize access to every resource, so ownership and permissions must be checked independently.

## Financial Transaction Integrity

Financial operations need stronger guarantees than ordinary CRUD workflows.

The transfer implementation is designed around these invariants:

| Invariant | Goal | Planned approach |
|-----------|------|------------------|
| Atomicity | Related debit and credit operations succeed or fail together | PostgreSQL transaction within a database function |
| Concurrency control | Simultaneous transfers cannot bypass balance checks | Row-level locking or conditional updates |
| Insufficient-funds protection | Balance validation stays correct under concurrent requests | Database-level balance checks and constraints |
| Idempotency | A retried request does not execute the same transfer twice | Client-supplied idempotency keys enforced by unique constraints |
| Traceability | Every operation can be traced | Persistent transaction records with explicit statuses |
| Precision | No floating-point rounding errors | Integer minor units or exact-decimal values, never binary floating point |

Financial operations must not depend on client-side balance calculations or unrestricted direct database updates.

Critical operations should be executed through controlled database functions with appropriate authorization checks.

## Database Design

Supabase PostgreSQL stores the application's core entities.

| Entity | Contents |
|--------|----------|
| Users | Identity information, unique mobile number, optional email, verification status and timestamps |
| Wallets | Owner, currency and monetary balance |
| Transactions | Transfer amount, associated accounts or wallets, operation status and timestamps |

PostgreSQL constraints enforce critical integrity rules alongside application validation.

Row Level Security policies control access to user-owned records.

The final schema will define the exact relationships and constraints required by the implemented workflows.

## Data Access Design

The Flutter application communicates with Supabase through its client SDK.

| Component | Responsibility |
|-----------|----------------|
| Supabase Auth | User registration, login and authentication state |
| Supabase Data API | Reading and modifying permitted database records |
| Supabase RPC | Executing controlled PostgreSQL functions |
| PostgreSQL | Relational persistence, constraints and transaction processing |
| Row Level Security | Enforcing user-level database access permissions |
| Supabase Storage | Storing application files where required |

The repository and service layers abstract the underlying SDK from the presentation layer.

BLoC communicates with repositories rather than directly interacting with Supabase.

This keeps infrastructure-specific implementation details separate from application state management.

## Testing

Testing focuses on application correctness and security boundaries.

| Type | Scope |
|------|-------|
| Unit tests | Services, business rules and state transitions |
| Integration tests | Supabase authentication and database interactions |
| Database security tests | RLS policies, user ownership and unauthorized access |
| Financial workflow tests | Insufficient-funds protection, atomicity, concurrent operations and idempotency |

Tests cover failure scenarios as well as successful operations.

Financial invariants are verified against actual database behavior rather than inferred from application code alone.

## Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- A Supabase account and project

### 1. Clone the repository

```bash
git clone https://github.com/daniel-ebiwonjumi/digital-bank.git

cd digital-bank
```

### 2. Install dependencies

```bash
flutter pub get
```

### 3. Configure Supabase

Create a Supabase project and configure its PostgreSQL database.

Obtain your Supabase project URL and publishable key from the Supabase dashboard.

Initialize Supabase in your Flutter application using the appropriate project credentials.

Configure the required database tables, authentication settings, permissions and Row Level Security policies.

### 4. Run the application

```bash
flutter run
```

Never commit private keys, service-role credentials or other secrets to version control.

## Current Status and Future Work

### Flutter Application

- [x] Authentication screens
- [x] Home dashboard UI
- [x] Fund Account feature
- [x] Transfer to same bank feature
- [x] Transfer to other bank feature
- [ ] Card management
- [ ] Customer care
- [ ] Notifications
- [ ] Airtime purchases
- [ ] Loan applications
- [ ] Monthly financial insights
- [ ] Account settings

### Backend and Integration

- [ ] Supabase Auth integration
- [ ] Supabase database schema
- [ ] Row Level Security policies
- [ ] Authentication and session management
- [ ] Home dashboard data integration
- [ ] Wallet funding integration
- [ ] Same-bank transfer integration
- [ ] Other-bank transfer integration
- [ ] PostgreSQL financial transaction functions
- [ ] Expanded automated test coverage
- [ ] Monitoring and suspicious-activity detection

## License

This project is licensed under the MIT License. See [license.md](license.md) for details.

## Disclaimer

> This project is built with production-grade engineering principles in mind, but it is **not** a live financial service. It must not be used to store real funds or process real financial transactions.

---

[Back to top](#digital-banking-application)