# PayLink — Software Requirements Specification

This document defines PayLink's refined functional and non-functional requirements, acceptance criteria, business rules, and agreed project decisions. It is organized to distinguish active requirements from explanatory decisions and implementation details.

## Contents

- [Problem Summary](#problem-summary)
- [Stakeholders](#stakeholders)
- [Functional Requirements](#functional-requirements)
  - [Accounts and Wallet](#accounts-and-wallet)
  - [Biller Management and Payments](#biller-management-and-payments)
  - [Agents, Limits, and Support](#agents-limits-and-support)
  - [Notifications and Administration](#notifications-and-administration)
  - [Business Rules and Scope Constraints](#business-rules-and-scope-constraints)
- [Non-Functional Requirements](#non-functional-requirements)
- [Resolved Decisions Summary](#resolved-decisions-summary)
- [Open Decisions](#open-decisions)
- [Technical and Delivery Constraints (Not NFRs)](#technical-and-delivery-constraints-not-nfrs)
- [Decision Register and Rationale](#decision-register-and-rationale)

## Problem Summary

PayLink is a digital bill-payment and digital-wallet platform designed to simplify the process of paying everyday bills and services, such as electricity, water and internet. The platform allows customers to manage their wallets, make payments, track transactions and view transaction history, while also supporting agents who assist customers with payments. It aims to make the payment process more accessible, reliable, and transparent by ensuring accurate transaction records, appropriate fees and payment limits, and clear handling of different payment outcomes.

## Stakeholders

| Stakeholder | Role | What they need | Related modules |
|---|---|---|---|
| Customer | Pays bills from a wallet | Correct charges, clear results, fast payment | Accounts and Wallet, Biller Catalog, Payment Processing, Fees and Commissions, Notifications |
| Agent | Performs payments at a shop terminal | Commission, easy top-ups | Accounts and Wallet, Payment Processing, Fees and Commissions |
| Biller (ElectroCo, AquaCo, TopUpNet, NetCo [optional]) | Receives payments | Correct, timely, non-duplicate payments | Biller Integration, Payment Processing |
| Admin | Runs the catalog and rules | Edit billers, fees, and limits safely | Biller Catalog, Fees and Commissions, Fraud Checks (extra) |
| Support Employee | Resolves problems | Search payments, block accounts | Payment Processing, Fraud Checks (extra) |
| Regulator and auditor | Provides oversight | Full audit trail of money movement | Accounts and Wallet, Payment Processing |
| PayLink Management | Oversees the business and its operations | Reliable service, revenue visibility, operational reports | Payment Processing, Fees and Commissions, Reconciliation (extra) |
| Payment Provider | Processes simulated card top-ups | Accurate, secure top-up requests and results | Accounts and Wallet |
| Notification Providers (SMS, email, and push) | Deliver customer notifications | Reliable message delivery and clear delivery results | Notifications |


## Functional Requirements

### Accounts and Wallet

### US-FR-1 — Register and activate a customer account
**Priority:** Must

**Module(s):** Accounts and Wallet

**User story:** As a customer, I want to register using a phone number and password and verify my account through SMS or email so that I can activate and use PayLink.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a prospective customer is registering
  - **When** the customer submits the registration form
  - **Then** Registration requires a phone number and password.
- **Scenario 2**
  - **Given** a prospective customer is registering
  - **When** the customer submits the registration form
  - **Then** An email address may also be associated with the account.
- **Scenario 3**
  - **Given** a prospective customer is registering
  - **When** the customer submits the registration form
  - **Then** The system must not allow two accounts to share the same phone number or email credentials.
- **Scenario 4**
  - **Given** a prospective customer is registering
  - **When** the customer submits the registration form
  - **Then** The account becomes active only after the customer completes verification through either SMS or email.
- **Scenario 5**
  - **Given** a prospective customer is registering
  - **When** the customer submits the registration form
  - **Then** A customer who has not completed verification must not be treated as having an active account.

### US-FR-2 — Upgrade to a verified account
**Priority:** Should

**Module(s):** Accounts and Wallet

**User story:** As a customer, I want to complete the verified-account process so that my account receives the higher daily payment limit.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a customer has a PayLink account
  - **When** the account's verification level is set or checked
  - **Then** The system supports Basic and Verified account levels.
- **Scenario 2**
  - **Given** a customer has a PayLink account
  - **When** the account's verification level is set or checked
  - **Then** The daily payment limit is 5,000 EGP for Basic accounts and 30,000 EGP for Verified accounts.
- **Scenario 3**
  - **Given** a customer has a PayLink account
  - **When** the account's verification level is set or checked
  - **Then** The distinction between Basic and Verified accounts is limited to the daily payment limit.
- **Scenario 4**
  - **Given** a customer has a PayLink account
  - **When** the account's verification level is set or checked
  - **Then** No additional transaction restrictions are introduced based only on account level.

### US-FR-3 — View wallet balance and transaction history
**Priority:** Must

**Module(s):** Accounts and Wallet

**User story:** As a customer, I want to view my available balance, held balance, and transaction history so that I can track my wallet activity.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a customer or agent is signed in
  - **When** the customer or agent opens the wallet or transaction history
  - **Then** The wallet view displays available and held balances.
- **Scenario 2**
  - **Given** a customer or agent is signed in
  - **When** the customer or agent opens the wallet or transaction history
  - **Then** The transaction history displays the amount and type of each transaction.
- **Scenario 3**
  - **Given** a customer or agent is signed in
  - **When** the customer or agent opens the wallet or transaction history
  - **Then** A normal customer sees the bill amount, service fee, and total amount paid for a bill payment.
- **Scenario 4**
  - **Given** a customer or agent is signed in
  - **When** the customer or agent opens the wallet or transaction history
  - **Then** An agent sees commission information and other information relevant to the agent's activity.
- **Scenario 5**
  - **Given** a customer or agent is signed in
  - **When** the customer or agent opens the wallet or transaction history
  - **Then** The history displays information relevant to the role of the signed-in user.

### US-FR-4 — Add funds to a wallet
**Priority:** Must

**Module(s):** Accounts and Wallet

**User story:** As a customer, I want to add funds to my wallet using a simulated card payment or an agent cash top-up so that I can pay bills through PayLink.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a customer is adding money to a wallet
  - **When** a card top-up or agent cash top-up is attempted
  - **Then** The system supports wallet top-ups through a simulated card payment and through an agent cash top-up.
- **Scenario 2**
  - **Given** a customer is adding money to a wallet
  - **When** a card top-up or agent cash top-up is attempted
  - **Then** If a simulated card top-up fails, the customer is prompted to retry.
- **Scenario 3**
  - **Given** a customer is adding money to a wallet
  - **When** a card top-up or agent cash top-up is attempted
  - **Then** For an agent cash top-up, the system checks that the person performing the operation is an agent before allowing the operation.
- **Scenario 4**
  - **Given** a customer is adding money to a wallet
  - **When** a card top-up or agent cash top-up is attempted
  - **Then** After the agent check succeeds, the agent can transfer the cash received from the customer into that customer's wallet.
- **Scenario 5**
  - **Given** a customer is adding money to a wallet
  - **When** a card top-up or agent cash top-up is attempted
  - **Then** A successful top-up is recorded as a wallet movement in the ledger.

### US-FR-5 — Record wallet movements in a ledger
**Priority:** Must

**Module(s):** Accounts and Wallet

**User story:** As the system, I want to record every wallet balance movement in a ledger and derive balances from those entries so that wallet balances remain traceable and consistent.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a wallet operation changes a balance
  - **When** the system records or calculates the wallet movement
  - **Then** Every wallet balance movement creates a ledger entry.
- **Scenario 2**
  - **Given** a wallet operation changes a balance
  - **When** the system records or calculates the wallet movement
  - **Then** The ledger and audit log are separate entities with separate responsibilities; one does not replace the other.
- **Scenario 3**
  - **Given** a wallet operation changes a balance
  - **When** the system records or calculates the wallet movement
  - **Then** Wallet balances are calculated from ledger entries and are never overwritten directly.
- **Scenario 4**
  - **Given** a wallet operation changes a balance
  - **When** the system records or calculates the wallet movement
  - **Then** Ledger entries identify the affected wallet, the related operation or reference, the entry type, the exact decimal amount, the affected balance category (available or held), and the creation time.
- **Scenario 5**
  - **Given** a wallet operation changes a balance
  - **When** the system records or calculates the wallet movement
  - **Then** The ledger supports movements between available and held balances.
- **Scenario 6**
  - **Given** a wallet operation changes a balance
  - **When** the system records or calculates the wallet movement
  - **Then** Monetary values use exact decimal representation; floating-point values are not used for money calculations.
- **Scenario 7**
  - **Given** a wallet operation changes a balance
  - **When** the system records or calculates the wallet movement
  - **Then** Ledger records cover wallet top-ups, payment holds, hold releases, completed payments, and agent commission movements.
- **Scenario 8**
  - **Given** a wallet operation changes a balance
  - **When** the system records or calculates the wallet movement
  - **Then** Ledger entries contain financial-movement information, including the affected wallet, operation reference, entry type, amount, balance category, and timestamp; they are not required to duplicate all audit details.
- **Scenario 9**
  - **Given** a wallet operation changes a balance
  - **When** the system records or calculates the wallet movement
  - **Then** A payment hold reserves the bill amount plus the service fee by decreasing available balance and increasing held balance.
- **Scenario 10**
  - **Given** a wallet operation changes a balance
  - **When** the system records or calculates the wallet movement
  - **Then** When a payment completes, the held amount is consumed; available balance is not decreased a second time.
- **Scenario 11**
  - **Given** a wallet operation changes a balance
  - **When** the system records or calculates the wallet movement
  - **Then** When a payment fails, the held amount is released back to available balance.
- **Scenario 12**
  - **Given** a wallet operation changes a balance
  - **When** the system records or calculates the wallet movement
  - **Then** When a payment is Unknown, its held amount remains held until the outcome is confirmed.

### Biller Management and Payments

### US-FR-6 — Manage billers and services
**Priority:** Must

**Module(s):** Biller Catalog

**User story:** As an admin, I want to add, edit, and disable billers and their services so that PayLink can manage the bill-payment providers it supports.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** an admin is authorized to manage billers
  - **When** the admin manages a biller or service
  - **Then** An admin can add a biller.
- **Scenario 2**
  - **Given** an admin is authorized to manage billers
  - **When** the admin manages a biller or service
  - **Then** An admin can edit biller and service information.
- **Scenario 3**
  - **Given** an admin is authorized to manage billers
  - **When** the admin manages a biller or service
  - **Then** An admin can disable a biller or service.
- **Scenario 4**
  - **Given** an admin is authorized to manage billers
  - **When** the admin manages a biller or service
  - **Then** Disabled billers or services are not offered for new customer payments.

### US-FR-7 — View available billers and required information
**Priority:** Must

**Module(s):** Biller Catalog

**User story:** As a customer, I want to view available billers and the information required by each biller so that I can provide the correct details for a bill inquiry or payment.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a customer is choosing a biller or service
  - **When** the customer views the available billers
  - **Then** The system displays the available billers and their services.
- **Scenario 2**
  - **Given** a customer is choosing a biller or service
  - **When** the customer views the available billers
  - **Then** The system displays the input fields required by the selected biller.
- **Scenario 3**
  - **Given** a customer is choosing a biller or service
  - **When** the customer views the available billers
  - **Then** The customer can identify the information required before submitting an inquiry.

### US-FR-8 — Inquire about a bill and review its cost
**Priority:** Must

**Module(s):** Payment Processing, Biller Integration, Fees and Commissions

**User story:** As a customer, I want to inquire about a bill and see its amount, service fee, and total cost before paying so that I can decide whether to proceed.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a customer has selected a biller and supplied its inquiry details
  - **When** the customer submits a bill inquiry
  - **Then** The system sends the inquiry using the selected biller's required integration format.
- **Scenario 2**
  - **Given** a customer has selected a biller and supplied its inquiry details
  - **When** the customer submits a bill inquiry
  - **Then** When the biller returns a bill amount, the system calculates the applicable service fee.
- **Scenario 3**
  - **Given** a customer has selected a biller and supplied its inquiry details
  - **When** the customer submits a bill inquiry
  - **Then** The system displays the bill amount, service fee, and total amount payable before the customer confirms payment.
- **Scenario 4**
  - **Given** a customer has selected a biller and supplied its inquiry details
  - **When** the customer submits a bill inquiry
  - **Then** The fee calculation follows the configured business rules in US-FR-16.

### US-FR-9 — Pay a bill using the wallet
**Priority:** Must

**Module(s):** Accounts and Wallet, Payment Processing, Biller Integration

**User story:** As a customer, I want to pay an inquired bill from my PayLink wallet so that the bill can be submitted to the selected biller.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a customer has reviewed a bill inquiry
  - **When** the customer confirms the bill payment
  - **Then** The customer can initiate payment after reviewing the bill amount, service fee, and total.
- **Scenario 2**
  - **Given** a customer has reviewed a bill inquiry
  - **When** the customer confirms the bill payment
  - **Then** The system checks that the wallet has sufficient available funds for the total amount.
- **Scenario 3**
  - **Given** a customer has reviewed a bill inquiry
  - **When** the customer confirms the bill payment
  - **Then** The system reserves the total amount before sending the payment request to the biller.
- **Scenario 4**
  - **Given** a customer has reviewed a bill inquiry
  - **When** the customer confirms the bill payment
  - **Then** The payment follows the lifecycle defined in US-FR-11.
- **Scenario 5**
  - **Given** a customer has reviewed a bill inquiry
  - **When** the customer confirms the bill payment
  - **Then** The customer-facing transaction history identifies the operation as a bill payment and displays the relevant amount information.

### US-FR-10 — Prevent duplicate payment processing
**Priority:** Must

**Module(s):** Payment Processing

**User story:** As the system, I want to use an idempotency key for payment requests so that retrying the same request does not create duplicate payments.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a payment request has an idempotency key
  - **When** the system receives the request again
  - **Then** Each payment request is associated with an idempotency key.
- **Scenario 2**
  - **Given** a payment request has an idempotency key
  - **When** the system receives the request again
  - **Then** When the same key is received again, the system returns the original request's result.
- **Scenario 3**
  - **Given** a payment request has an idempotency key
  - **When** the system receives the request again
  - **Then** Repeated requests with the same key do not create another payment or duplicate wallet movement.

### US-FR-11 — Enforce the payment lifecycle
**Priority:** Must

**Module(s):** Payment Processing

**User story:** As the system, I want every payment to follow the defined payment states and transitions so that payment outcomes and wallet movements remain consistent.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a payment is in a defined lifecycle state
  - **When** a lifecycle event occurs
  - **Then** A payment starts in Initiated.
- **Scenario 2**
  - **Given** a payment is in a defined lifecycle state
  - **When** a lifecycle event occurs
  - **Then** Initiated transitions to FundsHeld when fraud checks pass and the wallet has sufficient funds.
- **Scenario 3**
  - **Given** a payment is in a defined lifecycle state
  - **When** a lifecycle event occurs
  - **Then** Initiated transitions to Rejected when fraud checks fail or funds are insufficient.
- **Scenario 4**
  - **Given** a payment is in a defined lifecycle state
  - **When** a lifecycle event occurs
  - **Then** FundsHeld transitions to SentToBiller when the payment request is sent to the biller.
- **Scenario 5**
  - **Given** a payment is in a defined lifecycle state
  - **When** a lifecycle event occurs
  - **Then** SentToBiller transitions to Completed when the biller confirms the payment.
- **Scenario 6**
  - **Given** a payment is in a defined lifecycle state
  - **When** a lifecycle event occurs
  - **Then** SentToBiller transitions to Failed when the biller refuses the payment.
- **Scenario 7**
  - **Given** a payment is in a defined lifecycle state
  - **When** a lifecycle event occurs
  - **Then** SentToBiller transitions to Unknown when no response is received within the configured timeout.
- **Scenario 8**
  - **Given** a payment is in a defined lifecycle state
  - **When** a lifecycle event occurs
  - **Then** Unknown can transition to Completed or Failed only after the outcome is later confirmed.
- **Scenario 9**
  - **Given** a payment is in a defined lifecycle state
  - **When** a lifecycle event occurs
  - **Then** Failed transitions to Refunded when the held funds are released to the wallet.
- **Scenario 10**
  - **Given** a payment is in a defined lifecycle state
  - **When** a lifecycle event occurs
  - **Then** Completed, Rejected, and Refunded are final states.
- **Scenario 11**
  - **Given** a payment is in a defined lifecycle state
  - **When** a lifecycle event occurs
  - **Then** Completed must not transition to Refunded.
- **Scenario 12**
  - **Given** a payment is in a defined lifecycle state
  - **When** a lifecycle event occurs
  - **Then** Unknown payments must not be refunded automatically while the biller's outcome is uncertain.
- **Scenario 13**
  - **Given** a payment is in the internal Unknown state
  - **When** the customer views the payment status while the outcome is still uncertain
  - **Then** The customer sees a clear Pending or Processing status; the system does not display the payment as Failed or Rejected until that outcome is confirmed.

### US-FR-12 — Hold and release funds according to payment outcome
**Priority:** Must

**Module(s):** Accounts and Wallet, Payment Processing

**User story:** As the system, I want to reserve the payment total before contacting the biller and release it when the payment fails so that customers cannot spend funds already committed to a pending payment.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a customer has initiated a bill payment
  - **When** the system processes the payment outcome
  - **Then** Before contacting the biller, the system moves the bill amount plus service fee from available balance to held balance.
- **Scenario 2**
  - **Given** a customer has initiated a bill payment
  - **When** the system processes the payment outcome
  - **Then** If the payment completes, the system consumes the held amount without subtracting it from available balance again.
- **Scenario 3**
  - **Given** a customer has initiated a bill payment
  - **When** the system processes the payment outcome
  - **Then** If the payment fails, the system automatically releases the held amount to available balance and records the release in the ledger.
- **Scenario 4**
  - **Given** a customer has initiated a bill payment
  - **When** the system processes the payment outcome
  - **Then** A failed payment reaches Refunded after its held funds are released.
- **Scenario 5**
  - **Given** a customer has initiated a bill payment
  - **When** the system processes the payment outcome
  - **Then** If the payment is Unknown, the held amount remains reserved until the outcome is confirmed.
- **Scenario 6**
  - **Given** a customer has initiated a bill payment
  - **When** the system processes the payment outcome
  - **Then** A payment that is Completed is final and is not refunded.

### US-FR-13 — Handle biller timeouts and unknown outcomes
**Priority:** Must

**Module(s):** Payment Processing, Biller Integration

**User story:** As the system, I want to handle biller timeouts and re-query payments with unknown outcomes so that I do not release funds while a payment may have succeeded.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a payment request has been sent to a live biller
  - **When** the biller does not respond within the timeout
  - **Then** A live biller request times out after 10 seconds.
- **Scenario 2**
  - **Given** a payment request has been sent to a live biller
  - **When** the biller does not respond within the timeout
  - **Then** If no response is received within the timeout, the payment becomes Unknown.
- **Scenario 3**
  - **Given** a payment request has been sent to a live biller
  - **When** the biller does not respond within the timeout
  - **Then** The system keeps the payment amount held while the outcome remains uncertain.
- **Scenario 4**
  - **Given** a payment request has been sent to a live biller
  - **When** the biller does not respond within the timeout
  - **Then** The system re-queries an Unknown payment up to three times, after 1, 5, and 15 minutes.
- **Scenario 5**
  - **Given** a payment remains Unknown after the three re-query attempts
  - **When** the system processes the relevant biller settlement file
  - **Then** The system compares the settlement data with the unresolved payment record as an internal step for confirming the payment outcome.
- **Scenario 6**
  - **Given** a payment remains Unknown after the three re-query attempts
  - **When** the settlement data confirms that the biller received the payment
  - **Then** The system updates the payment to Completed.
- **Scenario 7**
  - **Given** a payment remains Unknown after the three re-query attempts
  - **When** the settlement data confirms that the biller did not receive the payment
  - **Then** The system updates the payment to Failed and releases the held funds.
- **Scenario 8**
  - **Given** a payment remains Unknown after the three re-query attempts
  - **When** the payment outcome has not been confirmed
  - **Then** The system keeps the held funds reserved and does not automatically release them.
- **Scenario 9**
  - **Given** a nightly settlement file lists a payment with a result that conflicts with PayLink's recorded payment state
  - **When** the system compares the settlement file with PayLink's payment records
  - **Then** The system flags the discrepancy in the reconciliation report for support to investigate and does not automatically change the recorded payment state.

### US-FR-14 — Process asynchronous biller callbacks
**Priority:** Must

**Module(s):** Biller Integration, Payment Processing

**User story:** As the system, I want to process asynchronous payment callbacks from billers so that payments can be updated when the final result arrives after the initial response.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a payment has been submitted to TopUpNet
  - **When** TopUpNet sends an asynchronous callback
  - **Then** The system supports asynchronous callbacks from TopUpNet.
- **Scenario 2**
  - **Given** a payment has been submitted to TopUpNet
  - **When** TopUpNet sends an asynchronous callback
  - **Then** An initial accepted response does not by itself mark the payment as Completed.
- **Scenario 3**
  - **Given** a payment has been submitted to TopUpNet
  - **When** TopUpNet sends an asynchronous callback
  - **Then** A later success callback updates the payment to Completed.
- **Scenario 4**
  - **Given** a payment has been submitted to TopUpNet
  - **When** TopUpNet sends an asynchronous callback
  - **Then** A later failure callback updates the payment to Failed and triggers the required held-fund release.
- **Scenario 5**
  - **Given** a payment has been submitted to TopUpNet
  - **When** TopUpNet sends an asynchronous callback
  - **Then** Duplicate callbacks do not cause duplicate state changes or wallet movements.

### US-FR-15 — Integrate with multiple billers
**Priority:** Must

**Module(s):** Biller Integration

**User story:** As the system, I want to integrate with multiple billers using their respective integration formats and protocols so that PayLink can process bill inquiries and payments across different bill-payment services.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** PayLink is integrating or processing a request for a supported biller
  - **When** the relevant biller integration is used
  - **Then** The implementation supports at least three billers: ElectroCo, AquaCo, and TopUpNet.
- **Scenario 2**
  - **Given** PayLink is integrating or processing a request for a supported biller
  - **When** the relevant biller integration is used
  - **Then** ElectroCo is integrated through REST JSON and supports inquiry by meter number.
- **Scenario 3**
  - **Given** PayLink is integrating or processing a request for a supported biller
  - **When** the relevant biller integration is used
  - **Then** AquaCo is integrated through its SOAP-style XML over HTTP interface and handles its distinct field names and error codes.
- **Scenario 4**
  - **Given** PayLink is integrating or processing a request for a supported biller
  - **When** the relevant biller integration is used
  - **Then** TopUpNet is integrated through REST JSON and supports asynchronous payment results through callbacks.
- **Scenario 5**
  - **Given** PayLink is integrating or processing a request for a supported biller
  - **When** the relevant biller integration is used
  - **Then** The integrations handle each biller's documented response behavior and payment outcome.
- **Scenario 6**
  - **Given** PayLink is integrating or processing a request for a supported biller
  - **When** the relevant biller integration is used
  - **Then** NetCo is optional and is not required for the minimum implementation.
- **Scenario 7**
  - **Given** PayLink is integrating or processing a request for a supported biller
  - **When** the relevant biller integration is used
  - **Then** Changes to ElectroCo's API, including changed field names, amounts expressed in piasters, and signed requests, should be isolated to the ElectroCo integration rather than requiring changes to the other biller integrations.

### US-FR-16 — Calculate service fees
**Priority:** Must

**Module(s):** Fees and Commissions

**User story:** As the system, I want to calculate service fees according to the biller category and configured promotions so that customers are charged the correct total.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a customer is reviewing or confirming a bill payment
  - **When** the system calculates the service fee
  - **Then** Electricity and water payments have a fixed service fee of 2.50 EGP.
- **Scenario 2**
  - **Given** a customer is reviewing or confirming a bill payment
  - **When** the system calculates the service fee
  - **Then** Mobile top-ups have a service fee of 1.5% of the top-up amount, with a minimum fee of 1 EGP.
- **Scenario 3**
  - **Given** a customer is reviewing or confirming a bill payment
  - **When** the system calculates the service fee
  - **Then** Internet payments have a fee of 2 EGP for amounts up to and including 200 EGP, and 4 EGP for amounts above 200 EGP.
- **Scenario 4**
  - **Given** a customer is reviewing or confirming a bill payment
  - **When** the system calculates the service fee
  - **Then** A promotion can set the service fee to zero for one selected biller during configurable start and end dates.
- **Scenario 5**
  - **Given** a customer is reviewing or confirming a bill payment
  - **When** the system calculates the service fee
  - **Then** The system displays the applicable fee and total amount before the customer confirms payment.
- **Scenario 6**
  - **Given** a customer is reviewing or confirming a bill payment
  - **When** the system calculates the service fee
  - **Then** Fee calculations use exact decimal monetary values.

### Agents, Limits, and Support

### US-FR-17 — Pay bills on behalf of customers and earn commission
**Priority:** Should

**Module(s):** Accounts and Wallet, Payment Processing, Fees and Commissions

**User story:** As an agent, I want to make bill payments on behalf of customers so that I can provide payment services and earn a commission.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** an agent is making a payment on behalf of a customer
  - **When** the payment reaches its final successful outcome
  - **Then** An agent can initiate a bill payment on behalf of a customer.
- **Scenario 2**
  - **Given** an agent is making a payment on behalf of a customer
  - **When** the payment reaches its final successful outcome
  - **Then** The system identifies the agent associated with the payment.
- **Scenario 3**
  - **Given** an agent is making a payment on behalf of a customer
  - **When** the payment reaches its final successful outcome
  - **Then** When the payment completes, PayLink credits the agent's wallet with a commission equal to 40% of the service fee.
- **Scenario 4**
  - **Given** an agent is making a payment on behalf of a customer
  - **When** the payment reaches its final successful outcome
  - **Then** The commission is recorded as a ledger movement in the agent's wallet.
- **Scenario 5**
  - **Given** an agent is making a payment on behalf of a customer
  - **When** the payment reaches its final successful outcome
  - **Then** The commission is credited only when the payment completes.

### US-FR-18 — Enforce single-payment and daily limits
**Priority:** Must

**Module(s):** Fraud Checks (extra), Payment Processing

**User story:** As the system, I want to enforce single-payment and daily payment limits so that payments outside the permitted limits are rejected.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a customer attempts to make a payment
  - **When** the system validates the payment amount and daily total
  - **Then** A single payment must be at least 5 EGP and no more than 10,000 EGP.
- **Scenario 2**
  - **Given** a customer attempts to make a payment
  - **When** the system validates the payment amount and daily total
  - **Then** The daily payment limit is 5,000 EGP for Basic accounts.
- **Scenario 3**
  - **Given** a customer attempts to make a payment
  - **When** the system validates the payment amount and daily total
  - **Then** The daily payment limit is 30,000 EGP for Verified accounts.
- **Scenario 4**
  - **Given** a customer attempts to make a payment
  - **When** the system validates the payment amount and daily total
  - **Then** A payment that exceeds the applicable single-payment or daily limit is rejected.
- **Scenario 5**
  - **Given** a customer attempts to make a payment
  - **When** the system validates the payment amount and daily total
  - **Then** The system provides a clear reason when it rejects a payment for exceeding a limit.

### US-FR-19 — Block an account after more than five payments within 60 seconds
**Priority:** Should

**Module(s):** Fraud Checks (extra)

**User story:** As the system, I want to block an account for 10 minutes when it makes more than five payments within 60 seconds so that rapid repeated payments from the same account are limited.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** an account has made payment requests
  - **When** the system counts that account's payments within a rolling 60-second window
  - **Then** The system tracks the number of payments made by each account during that window.
- **Scenario 2**
  - **Given** an account has made more than five payments within a rolling 60-second window
  - **When** the system evaluates the account's payment activity
  - **Then** The system blocks that account from making further payments for 10 minutes.
- **Scenario 3**
  - **Given** an account has not exceeded five payments within a rolling 60-second window
  - **When** the system evaluates the account's payment activity
  - **Then** The velocity rule does not block the account under this threshold.
- **Scenario 4**
  - **Given** an account is making payment attempts
  - **When** the system evaluates the account's payment activity in a 60-second window
  - **Then** This rule retains the Should priority.

### US-FR-20 — Search payment records
**Priority:** Must

**Module(s):** Payment Processing

**User story:** As a support employee, I want to search for a payment by its reference and view its full history so that I can investigate customer payment issues.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a support employee is investigating a payment
  - **When** the support employee searches by payment reference
  - **Then** support employees can search for a payment using its reference.
- **Scenario 2**
  - **Given** a support employee is investigating a payment
  - **When** the support employee searches by payment reference
  - **Then** The system displays the payment's full recorded history.
- **Scenario 3**
  - **Given** a support employee is investigating a payment
  - **When** the support employee searches by payment reference
  - **Then** The history includes the payment's state changes and related information needed to investigate the payment.

### US-FR-21 — Block and unblock customer accounts
**Priority:** Should

**Module(s):** Accounts and Wallet, Fraud Checks (extra)

**User story:** As a support employee, I want to block or unblock a customer account so that I can respond to account-related support or security issues.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a support employee is authorized to manage account access
  - **When** the support employee blocks or unblocks an account
  - **Then** An authorized support employee can block an account.
- **Scenario 2**
  - **Given** a support employee is authorized to manage account access
  - **When** the support employee blocks or unblocks an account
  - **Then** An authorized support employee can unblock an account.
- **Scenario 3**
  - **Given** a support employee is authorized to manage account access
  - **When** the support employee blocks or unblocks an account
  - **Then** The account's block or unblock action is recorded in the audit log.

### Notifications and Administration

### US-FR-22 — Notify customers of payment outcomes
**Priority:** Must

**Module(s):** Notifications

**User story:** As a customer, I want to receive notifications when a payment completes or fails so that I know its outcome.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a payment reaches a completed or failed outcome
  - **When** the system processes the payment outcome notification
  - **Then** The system sends SMS and push notifications for completed and failed payments.
- **Scenario 2**
  - **Given** a payment reaches a completed or failed outcome
  - **When** the system processes the payment outcome notification
  - **Then** The notification communicates the relevant payment outcome and, for a failed payment, includes the failure reason when that reason is available.

### US-FR-23 — Retry failed notifications
**Priority:** Should

**Module(s):** Notifications

**User story:** As the system, I want to retry failed SMS and email notifications so that temporary delivery failures do not immediately result in an undelivered notification.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** an SMS or email notification delivery attempt fails
  - **When** the notification service applies its retry policy
  - **Then** A failed SMS or email notification is retried up to three times.
- **Scenario 2**
  - **Given** an SMS or email notification delivery attempt fails
  - **When** the notification service applies its retry policy
  - **Then** If delivery still fails after the retries, the notification is marked undelivered.

### US-FR-24 — Configure fees and limits without redeployment
**Priority:** Should

**Module(s):** Fees and Commissions, Fraud Checks (extra)

**User story:** As an admin, I want to edit fee and limit values without redeploying the application so that business-rule changes can be applied through configuration.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** an admin is authorized to change business configuration
  - **When** the admin updates a fee or limit
  - **Then** An admin can edit configured service-fee values.
- **Scenario 2**
  - **Given** an admin is authorized to change business configuration
  - **When** the admin updates a fee or limit
  - **Then** An admin can edit configured payment-limit values.
- **Scenario 3**
  - **Given** an admin is authorized to change business configuration
  - **When** the admin updates a fee or limit
  - **Then** Updated values are used by the relevant fee and limit checks without requiring an application redeployment.

### US-FR-25 — Audit money movements and administrative actions
**Priority:** Must

**Module(s):** Accounts and Wallet, Biller Catalog, Fees and Commissions, Fraud Checks (extra)

**User story:** As the system, I want to audit every money movement and administrative action so that important operations can be traced.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a money movement or administrative action occurs
  - **When** the system records the action
  - **Then** Every wallet money movement is recorded in the ledger and has a corresponding audit record.
- **Scenario 2**
  - **Given** a money movement or administrative action occurs
  - **When** the system records the action
  - **Then** Every administrative action has an audit record, even when it does not change a wallet balance.
- **Scenario 3**
  - **Given** a money movement or administrative action occurs
  - **When** the system records the action
  - **Then** The audit log is a separate entity from the ledger and records the actor, action, timestamp, and reason or related operation reference.
- **Scenario 4**
  - **Given** a money movement or administrative action occurs
  - **When** the system records the action
  - **Then** Related ledger and audit records are linked using an operation/reference identifier where applicable.
- **Scenario 5**
  - **Given** a money movement or administrative action occurs
  - **When** the system records the action
  - **Then** The ledger remains the source for wallet-balance calculations; the audit log does not replace it.

### US-FR-26 — View daily payment and revenue totals
**Priority:** Could

**Module(s):** Payment Processing, Fees and Commissions, Biller Integration

**User story:** As an admin, I want to view daily payment totals, service fees, agent commissions, and failures by biller so that I can monitor PayLink's daily activity.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** an admin requests daily activity totals
  - **When** the system generates or displays the daily summary
  - **Then** The system provides daily totals for payments.
- **Scenario 2**
  - **Given** an admin requests daily activity totals
  - **When** the system generates or displays the daily summary
  - **Then** The system provides daily service-fee totals.
- **Scenario 3**
  - **Given** an admin requests daily activity totals
  - **When** the system generates or displays the daily summary
  - **Then** The system provides daily agent-commission totals.
- **Scenario 4**
  - **Given** an admin requests daily activity totals
  - **When** the system generates or displays the daily summary
  - **Then** The system provides daily failure totals grouped by biller.

---

### Business Rules and Scope Constraints

The active functional user stories are numbered US-FR-1 through US-FR-26. FR-27 is retained only as a historical reference to the removed completed-payment refund request; it is not an active requirement and its identifier must not be reused.

- Failed payments automatically release their held funds and transition to Refunded. This is the release of reserved funds, not a refund of a completed payment.
- Unknown payments keep their funds held until the outcome is confirmed.
- While a payment is internally Unknown and its outcome is uncertain, the customer-facing status is Pending or Processing, not Failed or Rejected. Failed or Rejected is displayed only when that outcome is confirmed.
- A failure notification includes the failure reason whenever it is available.
- Failure to deliver an SMS, email, or push notification does not change the payment outcome, reverse a successful payment, or prevent payment processing from completing.
- If settlement data conflicts with PayLink's recorded payment state, the system flags the discrepancy for investigation and support review; it does not automatically change the recorded payment state.
- More than five payments within 60 seconds from one account triggers a 10-minute block, as specified by the assignment brief. This rule retains its Should priority.
- Customer-facing transaction types are Wallet top-up, Bill payment, and Refund. Agent commission is recorded as a ledger movement but does not need to be presented as a separate customer-facing transaction type.
- NetCo is optional and is not part of the minimum required biller integrations.
- The agent cash top-up authorization and transfer flow is an explicit refinement supplied by the user; the assignment brief does not fully detail that workflow.
- The ledger fields describe a suitable design for recording movements and deriving balances; they are not presented as a verbatim list of mandatory fields from the assignment brief.


---

## Non-Functional Requirements

The six NFRs below are taken from Section 3.3 of the assignment brief. The brief requires at least six measurable NFRs and expects tests or reports to demonstrate their targets. The refined wording makes the verification method clearer without inventing additional numeric targets.

### NFR-1 — Correctness
**Original target:** Zero double charges and zero negative balances in the concurrency and duplicate tests.

**Refined requirement:** During the automated duplicate-request and concurrent-payment tests, PayLink must not charge the same payment more than once and must never allow a wallet's available balance to become negative.

**Verification:**
- Submit the same payment request more than once with the same idempotency key; verify that only one payment and one corresponding wallet charge are recorded.
- Submit two payments concurrently from a wallet whose available balance can cover only one; verify that one payment succeeds, the other is rejected, and the available balance never becomes negative.
- The tests must pass with zero violations.

**Clarification:** The duplicate-request test uses the same idempotency key for retries. Matching payment details with different keys are not treated as duplicates; semantic duplicate detection is outside the current scope.

### NFR-2 — Performance
**Original target:** 100 payments per second sustained for 1 minute against the mock billers.

**Refined requirement:** PayLink must successfully complete at least 100 bill payments per second for 60 consecutive seconds while integrated with the project's mock billers.

**Verification:**
- Run an end-to-end load test using the mock billers as controlled simulations of the external biller services.
- Maintain a workload sufficient for PayLink to complete at least 100 successful payments per second for 60 consecutive seconds.
- Count a payment only when PayLink has received a successful biller outcome and moved the payment to Completed.
- Record the number of successful completed payments per second and the test duration in the test report.
- Use mock billers so that external service response behavior is controlled and repeatable, and the test does not depend on real biller availability.

**Remaining test-design details:** The brief does not specify response-time limits, test hardware, or the number of concurrent clients. These should be documented in the performance test plan so results are reproducible. The throughput target itself is defined here as successful payments reaching Completed, not merely incoming requests.

### NFR-3 — Resilience
**Original target:** A biller outage does not stop payments to other billers.

**Refined requirement:** If one biller is unavailable, PayLink must continue to accept and process payment requests for other available billers; the unavailable biller's failure must not bring down or block the other biller integrations. Requests sent to the unavailable live biller follow the payment lifecycle in Section 2.5 and BR-9: the request remains in `SentToBiller` until the configured 10-second live-biller timeout; if no response is received, it moves to `Unknown`. The funds remain held while the outcome is uncertain. The system re-queries an `Unknown` payment after 1, 5, and 15 minutes (up to three attempts), then uses the internal settlement-file reconciliation step to confirm the outcome. A later confirmed success moves it to `Completed`; a confirmed refusal or settlement-file confirmation that the payment was not made moves it to `Failed`, after which the held funds are released.

**Verification:**
- Simulate an outage of one mock biller and submit payment requests to that biller.
- Verify that each unanswered live-biller request follows the specified timeout and lifecycle behavior: it becomes `Unknown` after 10 seconds, and its funds remain held.
- Verify that the system performs up to three re-query attempts after 1, 5, and 15 minutes, then verifies that unresolved outcomes are checked against settlement data as an internal system step.
- While the first biller is unavailable, submit payment requests to at least one other healthy mock biller.
- Verify that requests to the healthy biller continue through the normal payment flow and are not blocked by the unavailable biller.

**Remaining implementation detail:** The brief does not define a separate recovery-time objective for restoring an unavailable biller. No additional recovery-time target is introduced here.

### NFR-4 — Modifiability
**Original target:** Adding a biller touches only the Biller Integration module and configuration.

**Refined requirement (Design B):** Biller and service information is stored as data/configuration and managed through the existing administration functionality. Adding a biller must not require code changes to the Biller Catalog or other business modules. If the biller uses an integration protocol/API not already supported, only a new adapter within the Biller Integration module and its configuration may require code changes. Existing adapters remain unchanged.

**Verification:**
- Add a new mock biller through the existing biller-management functionality by supplying its metadata and configuration.
- Verify that its name, services, required input fields, limits, and active status can be maintained as data/configuration without changing the Biller Catalog or other business-module code.
- If the new biller uses a new protocol/API, implement a new adapter within the Biller Integration module.
- Review the version-control diff and verify that existing business modules and existing biller adapters remain unchanged.

**Design interpretation:** Biller and service metadata is configuration/data managed through the existing administration functionality. A new provider protocol or API requires a new adapter in the Biller Integration module; it must not require code changes to the Biller Catalog or other existing business modules.

### NFR-5 — Auditability
**Original target:** 100% of money movements have an audit record with who, when, and why. The refined project requirement extends this measurable target to administrative actions as well, consistent with FR-25.

**Refined requirement:** 100% of money movements and administrative actions performed in PayLink must have corresponding audit records. Each record must identify who or what initiated the action, when it occurred, and why it occurred.

**Verification:**
- Exercise every supported money-movement path, including wallet top-up, payment hold, hold release, completed payment, and agent commission.
- Exercise administrative actions, including adding/editing/disabling billers, changing fees or limits, and blocking/unblocking accounts.
- Compare the performed actions with the audit records.
- Verify that 100% of money movements and administrative actions have an audit record containing the actor, timestamp, and reason or operation reference.

**Implementation detail to define:** Automated actions should identify the responsible system/service as the actor. The reason may be recorded as an action type, reason field, or linked operation reference, provided it is traceable. Administrative actions are included in the 100% target.

### NFR-6 — Testability
**Original target:** At least 70% line coverage on domain logic, measured in CI.

**Refined requirement:** The automated test suite must achieve at least 70% line coverage for the domain-logic code. The CI pipeline must run the tests and generate a JaCoCo line-coverage report so that the coverage result is reported as part of the pipeline.

**Verification:**
- Run the automated tests in CI.
- Use JaCoCo to measure line coverage for the domain-logic code.
- Generate and publish the JaCoCo coverage report as a CI result.
- Verify that the reported line coverage for domain logic is at least 70%.

**Implementation notes:** JaCoCo is the selected coverage tool because it is suitable for Java and Maven projects and integrates with JUnit 5 and Spring Boot. It can be configured in the Maven `pom.xml` and used by the CI pipeline to generate the required report. The exact package/module scope counted as domain logic and any exclusions must be identified in the project configuration. Whether the CI build is configured to fail automatically when coverage falls below 70% is a pipeline-enforcement choice; the required coverage target and report remain 70% minimum.

## Resolved Decisions Summary

1. **Audit log scope — FR-25 and NFR-5:** Resolved. Audit records cover 100% of money movements and administrative actions, with actor, timestamp, and reason or related operation reference.

2. **Notification retry scope:** Resolved. Failed SMS and email notifications are retried up to three times and then marked undelivered. Push notifications are required for completed and failed payment outcomes, but no push retry policy is specified or added.

3. **Biller addition — FR-6 and NFR-4:** Resolved using Design B. Biller/service metadata is configuration data managed through the existing administration functionality. A new provider protocol may require a new adapter in Biller Integration, without changes to existing business modules or adapters.

4. **Performance measurement — NFR-2 and mock billers:** Resolved. The target is 100 successful payments reaching `Completed` per second for 60 consecutive seconds. Mock billers provide controlled, repeatable simulations of external providers.

5. **Ledger versus audit log — FR-5, FR-25, and NFR-5:** Resolved. The ledger records financial movements and is the source for wallet-balance calculations. The separate audit log records who/what performed an action, when, and why, including non-financial administrative actions. Related records are linked by an operation/reference ID where applicable.

6. **Duplicate and concurrent correctness — NFR-1 and FR-10:** Resolved. A retry of the same logical payment reuses its original idempotency key. A new payment uses a new key, even if its details match an earlier payment. Matching details with different keys are not automatically treated as duplicates; semantic duplicate detection is outside the current scope.

7. **Unknown payment customer status — FR-11 and FR-13:** Resolved. An internally Unknown payment is shown to the customer as Pending or Processing while its outcome is uncertain. It is not shown as Failed or Rejected until that outcome is confirmed.

8. **Notification delivery independence — FR-22 and FR-23:** Resolved. Failure notifications include the failure reason when available. A notification delivery failure does not change the payment outcome, reverse a successful payment, or prevent payment processing from completing.

9. **Settlement discrepancies — FR-13:** Resolved. If settlement data conflicts with PayLink's recorded payment state, the discrepancy is flagged in the reconciliation report for support investigation. The system does not automatically change the recorded payment state.


## Open Decisions

The following implementation details still require a team decision during project setup. They do not change the defined business requirements or represent unresolved contradictions:

1. **NFR-6 domain-logic coverage scope:** Identify the packages/modules that count as domain logic and configure any exclusions explicitly in JaCoCo. The required target is at least 70% line coverage, reported by the CI pipeline.
2. **NFR-6 CI enforcement:** Decide whether the CI pipeline should fail the build automatically when JaCoCo reports less than 70% line coverage. The coverage target itself is already defined.
3. **NFR-3 recovery-time objective:** The payment behavior during an outage is defined by the payment lifecycle and timeout/re-query rules above. The brief does not specify a separate recovery-time objective for restoring a biller; none is assumed.

## Technical and Delivery Constraints (Not NFRs)

The following items appear in the brief but belong under technical, architectural, or delivery requirements rather than the six NFRs in Section 3.3:

- A relational database with at least 10 tables and schema migrations stored in the repository.
- At least 20 documented REST endpoints and one asynchronous flow.
- At least five design patterns used for justified reasons.
- A layered or hexagonal modular monolith in Phase 1, followed by an event-driven or service-based evolution of Notifications.
- Dockerfiles and a Docker Compose setup for the application, database, and mock billers.
- A GitHub Actions pipeline that builds, lints, tests, reports coverage, builds images, and deploys locally.

These are explicit technical and architecture constraints. They should be documented, but should not be counted as additional NFRs in place of the six expected quality requirements.

---

## Decision Register and Rationale

This register preserves the reasoning behind the team's resolved requirement decisions. The questions are recorded to explain why a clarification was needed; they are not open questions. Items that still require a decision are listed separately in the Open Decisions section. These refinements do not replace the assignment brief, and project-scope choices are identified as such.

| Question or ambiguity identified | Decision made |
|---|---|
| **1. Can the requirements be refined, or must the team implement only the exact wording in the PDF?** The brief requires user stories and acceptance criteria but does not define every operational detail. | Requirements may be clarified and made testable, but refinements must not contradict the brief's fixed business rules, required priorities, payment lifecycle, NFR targets, or technical constraints. Team decisions are documented separately from requirements stated explicitly in the PDF. |
| **2. Does FR-27 allow a customer to refund a payment that has already reached Completed?** This conflicts with the lifecycle statement that Completed is a final state. | FR-27 (requesting a refund of a completed payment) is removed from the refined scope. Completed remains final and cannot transition to Refunded. The team does not implement customer-requested refunds of completed payments. |
| **3. What does Refunded mean if completed payments cannot be refunded?** The brief also says a failed payment's held funds are released and the lifecycle includes Failed → Refunded. | Refunded represents the release of funds that were held for a failed payment. It is not a refund of a completed payment. The release occurs only after the system confirms that the biller did not receive the payment. |
| **4. What happens when a biller times out and the payment outcome is unknown?** Releasing funds immediately could allow a customer to spend money for a payment that may have succeeded. | The payment moves to Unknown after the 10-second live-biller timeout. Funds remain held. The system re-queries after 1, 5, and 15 minutes (up to three attempts) and then uses settlement-file reconciliation to establish the outcome. Funds are released only after a failure is confirmed. |
| **5. Should Unknown be displayed to customers as a payment status?** The brief defines Unknown as an internal lifecycle state but does not prescribe its customer-facing wording. | Unknown remains an internal state. While the outcome is uncertain, the customer sees Pending or Processing, never Failed or Rejected. Failed or Rejected is displayed only after the corresponding outcome is confirmed. |
| **6. Are all payment-state transitions allowed, and can a final state change later?** | Only the transitions in Section 2.5 of the PDF are allowed, with the team's clarification that Completed, Rejected, and Refunded are final. Unknown can become Completed or Failed only after the biller's outcome is confirmed. |
| **7. What does the Basic versus Verified account distinction change?** The PDF specifies different daily limits but does not describe other differences. | The distinction is limited to the daily payment limit: 5,000 EGP for Basic and 30,000 EGP for Verified. No additional transaction restrictions are introduced solely because of the verification level. |
| **8. Which information is required at registration, and when is an account active?** The brief says a customer can register and has a Basic verification level, but does not fully detail the registration/activation sequence. | Initial registration requires a phone number and password. An email address may also be associated with the account. The account becomes active only after verification through either SMS or email. For later login, at least one registered login identifier is required, according to the agreed authentication refinement. |
| **9. Should the biller be modeled as a user-story actor, and does it need its own user stories?** A biller is an external system/company rather than a human user. | External billers remain actors in the relevant use-case diagrams because PayLink communicates with them. No separate biller user stories are written; biller integration behavior is expressed through system-oriented requirements and acceptance criteria. |
| **10. Should the Notification Provider be a separate external actor?** Notifications are delivered through external channels/providers, but the PDF describes the customer receiving SMS and push messages. | Notification Provider is not modeled as a separate use-case actor. The customer is the recipient, and system-oriented user stories describe notification sending and retry behavior. |
| **11. Should notification retries apply to every channel?** The brief explicitly gives a retry rule for SMS or email but also requires push notifications. | Failed SMS and email notifications are retried up to three times and then marked undelivered. Push notifications are sent for completed and failed payments; no push retry policy is added because the brief does not specify one. |
| **12. Is NetCo mandatory?** The biller list includes NetCo, while FR-15 says at least three billers and calls NetCo batch optional. | ElectroCo, AquaCo, and TopUpNet are the three required integrations. NetCo is optional and is not included in the minimum required billers. |
| **13. Is Reconciliation a separate module in the current design?** The PDF labels Reconciliation as an extra module, describes settlement-file comparison, and also mentions evolving Reconciliation in the Phase 2 architecture work. | For the current refined requirements and design, reconciliation is treated as an internal settlement-file processing responsibility rather than a separate business module. It is not removed as a required behavior: settlement data must still be used to resolve Unknown payments and identify differences. **This is a team scope/design choice; the Phase 2 deliverable in the PDF explicitly mentions Reconciliation in its architecture-evolution work and should be checked when finalizing the Phase 2 plan.** |
| **14. Should every transaction retry create a new payment?** The brief requires idempotency but does not explain how keys are reused. | A retry of the same logical payment reuses the same idempotency key and returns the original result without creating another payment or wallet movement. A genuinely new payment uses a new key. Matching details with different keys are not automatically treated as duplicates. |
| **15. Does every transaction need a ledger entry, even if it never changes a wallet balance?** | Every actual wallet balance movement must have a ledger entry. A request rejected before any wallet balance changes does not need a ledger entry. Wallet balances are derived from ledger entries; they are not directly overwritten. |
| **16. Is the ledger the same as the audit log?** Both relate to financial operations, but their purposes differ. | They are separate records with separate responsibilities. The ledger records financial movements and supports balance calculation. The audit log records who or what performed an action, when, and why, including administrative actions that do not move money. Related records use an operation/reference identifier where applicable. |
| **17. How should an agent-performed payment and its commission be represented?** The brief specifies a 40% commission but does not prescribe the data model. | The agent performs a payment on behalf of a customer. The commission is 40% of the service fee, applies to agent-performed payments, and is credited to the agent's wallet when the payment completes. The commission movement is recorded in the ledger. The domain model keeps `commissionAmount` in Payment; no separate AgentCommission class or per-agent commission-rate attribute is required. |
| **18. Can an agent cash top-up be performed by any user?** The brief names agent cash top-ups but does not detail authorization. | The system verifies that the person performing the cash top-up is an Agent before allowing the transfer of the cash received into the customer's wallet. A successful top-up is recorded in the ledger. |
| **19. Should biller and service information be one entity or separate?** The brief lists billers and their services but does not prescribe the domain model. | Biller and Service are modeled separately. A biller provides one or more services, and each service holds its own required input fields and status. |
| **20. Should fee calculation be represented by a FeeCalculator or FeeRule domain class?** The brief requires configurable fee rules, but a calculation service is not itself a core business entity. | Fee calculation remains a responsibility of the Fees and Commissions module. A FeeCalculator service is not added to the domain-level class diagram, and no separate FeeRule domain class is introduced there. Fee and limit values remain configurable as required by FR-24. |
| **21. Should Promotion be an attribute of Biller or a separate class?** Promotions have their own dates and status and apply to a selected biller. | Promotion is modeled as a separate class associated with Biller. A biller may have multiple promotions over time; each promotion belongs to one biller and has a start date, end date, and status. |
| **22. Should Admin and Support Employee have their own attributes in the domain class diagram?** Both share common account information with other user types. | User is an abstract parent class containing shared user attributes. Customer, Agent, Admin, and SupportEmployee inherit from User. Admin and SupportEmployee remain empty subclasses in the domain class diagram because their role-specific behavior does not require additional domain attributes at this stage. |
| **23. Should Customer and Agent each have a separate wallet?** The brief describes customer wallets and agent commission credited to an agent wallet. | Each Customer and each Agent owns one Wallet. Admin and SupportEmployee do not own wallets. |
| **24. Should FR-26 remain the reconciliation report requirement after removing the completed-payment refund requirement?** Removing FR-27 from the refined set changes the numbering of the later optional report requirement. | The daily report requirement is retained and renumbered as FR-26 in the refined requirements. It covers daily payment totals, service fees, agent commissions, and failures grouped by biller. |
| **25. Should the system's automatic actions be represented as actions by a human actor in the audit log?** | Automated actions identify the responsible system/service as the actor. Human administrative actions identify the responsible Admin or Support Employee. The audit log records the actor, timestamp, and reason or related operation reference. |
| **26. How should the 100-payments-per-second performance target be measured?** The brief gives a throughput target but does not specify whether incoming requests or completed payments count. | Count successful payments that reach Completed, not merely incoming requests. Demonstrate at least 100 completed payments per second for 60 consecutive seconds against controlled mock billers. |
| **27. What exactly must change when a new biller is added?** The brief's modifiability target says adding a biller should touch only Biller Integration and configuration. | Biller and service metadata is managed as data/configuration through the existing catalog functionality. A new adapter may be added inside Biller Integration when a new protocol/API is needed. Existing business modules and existing adapters remain unchanged. |
| **28. Are all money movements and administrative actions required to be audited?** The NFR describes money movements, while FR-25 also names administrative actions. | Both are covered. Every money movement and every administrative action must have an audit record. Ledger entries remain the source for balances; audit records provide traceability. |
| **29. Should the user stories be written only for human actors?** Some requirements describe internal system behavior rather than an action initiated by a customer or employee. | User stories that describe automatic behavior use the actor name **the system**. Human-facing capabilities use the corresponding actor names: **customer**, **agent**, **admin**, and **support employee**. External billers remain use-case actors where relevant, but do not receive separate user stories. |
| **30. Which module names should be used across the stakeholder table and user stories?** The project document and the refined requirements need consistent terminology. | Use the module names from Section 3.1 of the PDF consistently: Accounts and Wallet, Biller Catalog, Payment Processing, Biller Integration, Fees and Commissions, Notifications, Fraud Checks (extra), and Reconciliation (extra). The current project-scope decision about treating reconciliation internally is recorded above; it does not change the PDF's official module name. |
| **31. What should customers see while a payment is internally Unknown?** The brief's hard case says the customer is told that the payment is being processed. | Display Pending or Processing while the outcome is uncertain. Do not display Failed or Rejected until that outcome is confirmed. |
| **32. What happens if a notification cannot be delivered?** The brief's hard case requires the payment to complete even when the SMS provider is down. | Notification delivery failure does not change the payment outcome, reverse a successful payment, or prevent payment processing from completing. A failure notification includes the failure reason when available. |
| **33. What happens when settlement data conflicts with PayLink's recorded payment state?** The brief's settlement hard case requires a difference to be reported for support review. | Flag the discrepancy in the reconciliation report for support investigation. Do not automatically change the recorded payment state. |
| **34. What is the exact velocity-rule threshold?** The phrase "too many payments" is not measurable. | More than five payments within 60 seconds from one account triggers a 10-minute block. The requirement retains Should priority, matching the fixed business rule in the assignment brief. |

The decisions in this table reflect the team's agreed refinements as of this version of the requirements document. Any later change to a decision must also be reflected in the affected user stories, acceptance criteria, diagrams, and prompt log so that the project artifacts remain consistent.
