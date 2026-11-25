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
- [Open Decisions](#open-decisions)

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

### US-1 — Register and activate a customer account
**Priority:** Must

**Module(s):** Accounts and Wallet

**User story:** As a customer, I want to register using a phone number and password and verify my account through SMS or email so that I can activate and use PayLink.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a prospective customer is registering
  - **When** the customer submits a registration form containing a phone number and password
  - **Then** Registration requires a phone number and password.
- **Scenario 2**
  - **Given** a prospective customer is registering
  - **When** the customer adds an email address to the registration details
  - **Then** An email address may also be associated with the account.
- **Scenario 3**
  - **Given** a prospective customer is registering
  - **When** the system checks the submitted phone number and email against existing accounts
  - **Then** The system must not allow two accounts to share the same phone number or email credentials.
- **Scenario 4**
  - **Given** a prospective customer is registering
  - **When** the customer successfully verifies the account through SMS or email
  - **Then** The account becomes active only after the customer completes verification through either SMS or email.
- **Scenario 5**
  - **Given** a prospective customer is registering
  - **When** the customer attempts to access PayLink before completing verification
  - **Then** A customer who has not completed verification must not be treated as having an active account.

### US-2 — Upgrade to a verified account
**Priority:** Should

**Module(s):** Accounts and Wallet

**User story:** As a customer, I want to complete the verified-account process so that my account receives the higher daily payment limit.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a customer has a PayLink account
  - **When** the system assigns an initial verification level to a newly created account
  - **Then** The system supports Basic and Verified account levels.
- **Scenario 2**
  - **Given** a customer has a PayLink account
  - **When** the system determines the daily payment limit for a Basic account
  - **Then** The daily payment limit is 5,000 EGP for Basic accounts and 30,000 EGP for Verified accounts.
- **Scenario 3**
  - **Given** a customer has a PayLink account
  - **When** the customer completes the required verification process and the account is upgraded
  - **Then** The distinction between Basic and Verified accounts is limited to the daily payment limit.
- **Scenario 4**
  - **Given** a customer has a PayLink account
  - **When** the system evaluates a transaction for an account based on its verification level
  - **Then** No additional transaction restrictions are introduced based only on account level.

### US-3 — View wallet balance and transaction history
**Priority:** Must

**Module(s):** Accounts and Wallet

**User story:** As a customer, I want to view my available balance, held balance, and transaction history so that I can track my wallet activity.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a customer or agent is signed in
  - **When** the customer or agent opens the wallet overview
  - **Then** The wallet view displays available and held balances.
- **Scenario 2**
  - **Given** a customer or agent is signed in
  - **When** the customer or agent opens the transaction-history page
  - **Then** The transaction history displays the amount and type of each transaction.
- **Scenario 3**
  - **Given** a customer or agent is signed in
  - **When** a customer opens the details of a bill-payment transaction
  - **Then** A normal customer sees the bill amount, service fee, and total amount paid for a bill payment.
- **Scenario 4**
  - **Given** a customer or agent is signed in
  - **When** an agent opens the details of an activity that may earn commission
  - **Then** An agent sees commission information and other information relevant to the agent's activity.
- **Scenario 5**
  - **Given** a customer or agent is signed in
  - **When** the signed-in user requests transaction history for their account
  - **Then** The history displays information relevant to the role of the signed-in user.

### US-4 — Add funds to a wallet
**Priority:** Must

**Module(s):** Accounts and Wallet

**User story:** As a customer, I want to add funds to my wallet using a simulated card payment or an agent cash top-up so that I can pay bills through PayLink.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a customer is adding money to a wallet
  - **When** the customer submits a card top-up or an agent submits a cash top-up
  - **Then** The system supports wallet top-ups through a simulated card payment and through an agent cash top-up.
- **Scenario 2**
  - **Given** a customer is adding money to a wallet
  - **When** the simulated payment provider returns a failed result for a card top-up
  - **Then** If a simulated card top-up fails, the customer is prompted to retry.
- **Scenario 3**
  - **Given** a customer is adding money to a wallet
  - **When** an agent submits a cash top-up request for a customer
  - **Then** For an agent cash top-up, the system checks that the person performing the operation is an agent before allowing the operation.
- **Scenario 4**
  - **Given** a customer is adding money to a wallet
  - **When** the agent's identity and authorization have been verified
  - **Then** After the agent check succeeds, the agent can transfer the cash received from the customer into that customer's wallet.
- **Scenario 5**
  - **Given** a customer is adding money to a wallet
  - **When** the card or agent top-up is confirmed as successful
  - **Then** A successful top-up is recorded as a wallet movement in the ledger.

### US-5 — Record wallet movements in a ledger
**Priority:** Must

**Module(s):** Accounts and Wallet

**User story:** As the system, I want to record every wallet balance movement in a ledger and derive balances from those entries so that wallet balances remain traceable and consistent.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a wallet operation changes a balance
  - **When** a wallet operation posts a change to a wallet balance
  - **Then** Every wallet balance movement creates a ledger entry.
- **Scenario 2**
  - **Given** a wallet operation changes a balance
  - **When** the system creates or retrieves records for a wallet movement and its audit event
  - **Then** The ledger and audit log are separate entities with separate responsibilities; one does not replace the other.
- **Scenario 3**
  - **Given** a wallet operation changes a balance
  - **When** the system calculates a wallet balance for display or validation
  - **Then** Wallet balances are calculated from ledger entries and are never overwritten directly.
- **Scenario 4**
  - **Given** a wallet operation changes a balance
  - **When** the system creates a ledger entry for a wallet movement
  - **Then** Ledger entries identify the affected wallet, the related operation or reference, the entry type, the exact decimal amount, the affected balance category (available or held), and the creation time.
- **Scenario 5**
  - **Given** a wallet operation changes a balance
  - **When** a wallet operation transfers value between the available and held balance categories
  - **Then** The ledger supports movements between available and held balances.
- **Scenario 6**
  - **Given** a wallet operation changes a balance
  - **When** the system stores or processes a monetary amount
  - **Then** Monetary values use exact decimal representation; floating-point values are not used for money calculations.
- **Scenario 7**
  - **Given** a wallet operation changes a balance
  - **When** a wallet top-up, payment hold, hold release, completed payment, or commission credit is posted
  - **Then** Ledger records cover wallet top-ups, payment holds, hold releases, completed payments, and agent commission movements.
- **Scenario 8**
  - **Given** a wallet operation changes a balance
  - **When** the system retrieves ledger details for a recorded financial movement
  - **Then** Ledger entries contain financial-movement information, including the affected wallet, operation reference, entry type, amount, balance category, and timestamp; they are not required to duplicate all audit details.
- **Scenario 9**
  - **Given** a wallet operation changes a balance
  - **When** the system places a payment hold for the bill amount and service fee
  - **Then** A payment hold reserves the bill amount plus the service fee by decreasing available balance and increasing held balance.
- **Scenario 10**
  - **Given** a wallet operation changes a balance
  - **When** the biller confirms that a payment has completed
  - **Then** When a payment completes, the held amount is consumed; available balance is not decreased a second time.
- **Scenario 11**
  - **Given** a wallet operation changes a balance
  - **When** the biller confirms that a payment has failed
  - **Then** When a payment fails, the held amount is released back to available balance.
- **Scenario 12**
  - **Given** a wallet operation changes a balance
  - **When** the payment enters the Unknown state before its outcome is confirmed
  - **Then** When a payment is Unknown, its held amount remains held until the outcome is confirmed.

### Biller Management and Payments

### US-6 — Manage billers and services
**Priority:** Must

**Module(s):** Biller Catalog

**User story:** As an admin, I want to add, edit, and disable billers and their services so that PayLink can manage the bill-payment providers it supports.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** an admin is authorized to manage billers
  - **When** the admin submits a request to add a new biller
  - **Then** An admin can add a biller.
- **Scenario 2**
  - **Given** an admin is authorized to manage billers
  - **When** the admin saves changes to an existing biller's or service's information
  - **Then** An admin can edit biller and service information.
- **Scenario 3**
  - **Given** an admin is authorized to manage billers
  - **When** the admin confirms that a biller or service should be disabled
  - **Then** An admin can disable a biller or service.
- **Scenario 4**
  - **Given** an admin is authorized to manage billers
  - **When** a customer requests the list of billers and services available for a new payment
  - **Then** Disabled billers or services are not offered for new customer payments.

### US-7 — View available billers and required information
**Priority:** Must

**Module(s):** Biller Catalog

**User story:** As a customer, I want to view available billers and the information required by each biller so that I can provide the correct details for a bill inquiry or payment.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a customer is choosing a biller or service
  - **When** the customer opens the biller catalog
  - **Then** The system displays the available billers and their services.
- **Scenario 2**
  - **Given** a customer is choosing a biller or service
  - **When** the customer selects a particular biller or service
  - **Then** The system displays the input fields required by the selected biller.
- **Scenario 3**
  - **Given** a customer is choosing a biller or service
  - **When** the customer prepares to submit an inquiry for the selected service
  - **Then** The customer can identify the information required before submitting an inquiry.

### US-8 — Inquire about a bill and review its cost
**Priority:** Must

**Module(s):** Payment Processing, Biller Integration, Fees and Commissions

**User story:** As a customer, I want to inquire about a bill and see its amount, service fee, and total cost before paying so that I can decide whether to proceed.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a customer has selected a biller and supplied its inquiry details
  - **When** the customer submits the completed inquiry details to PayLink
  - **Then** The system sends the inquiry using the selected biller's required integration format.
- **Scenario 2**
  - **Given** a customer has selected a biller and supplied its inquiry details
  - **When** the selected biller returns a response containing the bill amount
  - **Then** When the biller returns a bill amount, the system calculates the applicable service fee.
- **Scenario 3**
  - **Given** a customer has selected a biller and supplied its inquiry details
  - **When** PayLink receives the biller's inquiry response and prepares the result for display
  - **Then** The system displays the bill amount, service fee, and total amount payable before the customer confirms payment.
- **Scenario 4**
  - **Given** a customer has selected a biller and supplied its inquiry details
  - **When** PayLink determines the fee for the returned bill using the configured fee rules
  - **Then** The fee calculation follows the configured business rules in US-16.

### US-9 — Pay a bill using the wallet
**Priority:** Must

**Module(s):** Accounts and Wallet, Payment Processing, Biller Integration

**User story:** As a customer, I want to pay an inquired bill from my PayLink wallet so that the bill can be submitted to the selected biller.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a customer has reviewed a bill inquiry
  - **When** the customer confirms the reviewed bill and its total amount
  - **Then** The customer can initiate payment after reviewing the bill amount, service fee, and total.
- **Scenario 2**
  - **Given** a customer has reviewed a bill inquiry
  - **When** PayLink validates the wallet balance against the bill amount plus service fee
  - **Then** The system checks that the wallet has sufficient available funds for the total amount.
- **Scenario 3**
  - **Given** a customer has reviewed a bill inquiry
  - **When** PayLink approves the payment for processing after the funds check succeeds
  - **Then** The system reserves the total amount before sending the payment request to the biller.
- **Scenario 4**
  - **Given** a customer has reviewed a bill inquiry
  - **When** the payment is created and its lifecycle processing begins
  - **Then** The payment follows the lifecycle defined in US-11.
- **Scenario 5**
  - **Given** a customer has reviewed a bill inquiry
  - **When** the customer opens the completed or attempted payment in transaction history
  - **Then** The customer-facing transaction history identifies the operation as a bill payment and displays the relevant amount information.

### US-10 — Prevent duplicate payment processing
**Priority:** Must

**Module(s):** Payment Processing

**User story:** As the system, I want to use an idempotency key for payment requests so that retrying the same request does not create duplicate payments.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a payment request has an idempotency key
  - **When** PayLink creates a payment request for processing
  - **Then** Each payment request is associated with an idempotency key.
- **Scenario 2**
  - **Given** a payment request has an idempotency key
  - **When** PayLink receives another request carrying an idempotency key already used for an earlier request
  - **Then** When the same key is received again, the system returns the original request's result.
- **Scenario 3**
  - **Given** a payment request has an idempotency key
  - **When** PayLink processes a retry of a request with the same idempotency key
  - **Then** Repeated requests with the same key do not create another payment or duplicate wallet movement.

### US-11 — Enforce the payment lifecycle
**Priority:** Must

**Module(s):** Payment Processing

**User story:** As the system, I want every payment to follow the defined payment states and transitions so that payment outcomes and wallet movements remain consistent.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a new payment request has been accepted for processing
  - **When** the system creates the payment record
  - **Then** The payment starts in Initiated.
- **Scenario 2**
  - **Given** a payment is in Initiated
  - **When** fraud checks pass and the wallet is confirmed to have sufficient available funds
  - **Then** The payment transitions to FundsHeld.
- **Scenario 3**
  - **Given** a payment is in Initiated
  - **When** fraud checks fail or the wallet is found to have insufficient available funds
  - **Then** The payment transitions to Rejected.
- **Scenario 4**
  - **Given** a payment is in FundsHeld
  - **When** PayLink dispatches the payment request to the biller
  - **Then** The payment transitions to SentToBiller.
- **Scenario 5**
  - **Given** a payment is in SentToBiller
  - **When** the biller returns a successful payment confirmation
  - **Then** The payment transitions to Completed.
- **Scenario 6**
  - **Given** a payment is in SentToBiller
  - **When** the biller returns a response refusing or declining the payment
  - **Then** The payment transitions to Failed.
- **Scenario 7**
  - **Given** a payment is in SentToBiller
  - **When** the configured response timeout expires without a response from the biller
  - **Then** The payment transitions to Unknown.
- **Scenario 8**
  - **Given** a payment is in Unknown
  - **When** a later biller response, re-query, or settlement reconciliation confirms the payment outcome
  - **Then** The payment transitions to Completed if the payment succeeded, or Failed if the payment failed.
- **Scenario 9**
  - **Given** a payment is in Failed
  - **When** PayLink releases the payment's held funds back to the wallet's available balance
  - **Then** The payment transitions to Refunded.
- **Scenario 10**
  - **Given** a payment is in Completed, Rejected, or Refunded
  - **When** a subsequent event attempts to change its payment state
  - **Then** The payment remains in its final state and does not transition to another state.
- **Scenario 11**
  - **Given** a payment is in Completed
  - **When** a refund or held-fund release is requested for that payment
  - **Then** The payment does not transition to Refunded, and the completed payment is not reversed.
- **Scenario 12**
  - **Given** a payment is in Unknown and its outcome has not been confirmed
  - **When** an automatic refund or held-fund release is triggered
  - **Then** The payment remains in Unknown and its held funds are not released.
- **Scenario 13**
  - **Given** a payment is in the internal Unknown state
  - **When** the customer requests or refreshes the payment status while the outcome is still uncertain
  - **Then** The customer sees a clear Pending or Processing status; the system does not display the payment as Failed or Rejected until that outcome is confirmed.

### US-12 — Hold and release funds according to payment outcome
**Priority:** Must

**Module(s):** Accounts and Wallet, Payment Processing

**User story:** As the system, I want to reserve the payment total before contacting the biller and release it when the payment fails so that customers cannot spend funds already committed to a pending payment.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a customer has initiated a bill payment
  - **When** PayLink approves the payment and is about to send the request to the biller
  - **Then** Before contacting the biller, the system moves the bill amount plus service fee from available balance to held balance.
- **Scenario 2**
  - **Given** a customer has initiated a bill payment
  - **When** the biller confirms that the payment was successful
  - **Then** If the payment completes, the system consumes the held amount without subtracting it from available balance again.
- **Scenario 3**
  - **Given** a customer has initiated a bill payment
  - **When** the biller confirms that the payment failed
  - **Then** If the payment fails, the system automatically releases the held amount to available balance and records the release in the ledger.
- **Scenario 4**
  - **Given** a customer has initiated a bill payment
  - **When** PayLink completes the release of held funds for a failed payment
  - **Then** A failed payment reaches Refunded after its held funds are released.
- **Scenario 5**
  - **Given** a customer has initiated a bill payment
  - **When** the payment enters the Unknown state because the biller's outcome is not yet known
  - **Then** If the payment is Unknown, the held amount remains reserved until the outcome is confirmed.
- **Scenario 6**
  - **Given** a customer has initiated a bill payment
  - **When** a refund or reversal is requested after the payment has reached Completed
  - **Then** A payment that is Completed is final and is not refunded.

### US-13 — Handle biller timeouts and unknown outcomes
**Priority:** Must

**Module(s):** Payment Processing, Biller Integration

**User story:** As the system, I want to handle biller timeouts and re-query payments with unknown outcomes so that I do not release funds while a payment may have succeeded.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a payment request has been sent to a live biller
  - **When** 10 seconds pass after the payment request is sent without a biller response
  - **Then** A live biller request times out after 10 seconds.
- **Scenario 2**
  - **Given** a payment request has been sent to a live biller
  - **When** the configured 10-second timeout expires and no biller response has arrived
  - **Then** If no response is received within the timeout, the payment becomes Unknown.
- **Scenario 3**
  - **Given** a payment request has been sent to a live biller
  - **When** the payment is marked Unknown following the timeout
  - **Then** The system keeps the payment amount held while the outcome remains uncertain.
- **Scenario 4**
  - **Given** a payment request has been sent to a live biller
  - **When** each scheduled re-query time is reached while the payment remains Unknown
  - **Then** The system re-queries an Unknown payment up to three times, after 1, 5, and 15 minutes.
- **Scenario 5**
  - **Given** a payment remains Unknown after the three re-query attempts
  - **When** the system receives and processes the biller's settlement file after all three re-query attempts
  - **Then** The system compares the settlement data with the unresolved payment record as an internal step for confirming the payment outcome.
- **Scenario 6**
  - **Given** a payment remains Unknown after the three re-query attempts
  - **When** a settlement record matches the unresolved payment and confirms successful receipt by the biller
  - **Then** The system updates the payment to Completed.
- **Scenario 7**
  - **Given** a payment remains Unknown after the three re-query attempts
  - **When** the settlement data confirms that the biller did not receive the payment
  - **Then** The system updates the payment to Failed and releases the held funds.
- **Scenario 8**
  - **Given** a payment remains Unknown after the three re-query attempts
  - **When** the settlement file contains no confirmation that resolves the payment outcome
  - **Then** The system keeps the held funds reserved and does not automatically release them.
- **Scenario 9**
  - **Given** a nightly settlement file lists a payment with a result that conflicts with PayLink's recorded payment state
  - **When** the system compares a nightly settlement entry with the corresponding recorded payment
  - **Then** The system flags the discrepancy in the reconciliation report for support to investigate and does not automatically change the recorded payment state.

### US-14 — Process asynchronous biller callbacks
**Priority:** Must

**Module(s):** Biller Integration, Payment Processing

**User story:** As the system, I want to process asynchronous payment callbacks from billers so that payments can be updated when the final result arrives after the initial response.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a payment has been submitted to TopUpNet
  - **When** TopUpNet sends a callback for a previously submitted payment
  - **Then** The system supports asynchronous callbacks from TopUpNet.
- **Scenario 2**
  - **Given** a payment has been submitted to TopUpNet
  - **When** TopUpNet returns an initial accepted response before sending the final result
  - **Then** An initial accepted response does not by itself mark the payment as Completed.
- **Scenario 3**
  - **Given** a payment has been submitted to TopUpNet
  - **When** TopUpNet sends a callback confirming payment success
  - **Then** A later success callback updates the payment to Completed.
- **Scenario 4**
  - **Given** a payment has been submitted to TopUpNet
  - **When** TopUpNet sends a callback reporting payment failure
  - **Then** A later failure callback updates the payment to Failed and triggers the required held-fund release.
- **Scenario 5**
  - **Given** a payment has been submitted to TopUpNet
  - **When** TopUpNet sends the same callback more than once for a payment
  - **Then** Duplicate callbacks do not cause duplicate state changes or wallet movements.

### US-15 — Integrate with multiple billers
**Priority:** Must

**Module(s):** Biller Integration

**User story:** As the system, I want to integrate with multiple billers using their respective integration formats and protocols so that PayLink can process bill inquiries and payments across different bill-payment services.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** PayLink is integrating or processing a request for a supported biller
  - **When** PayLink is configured with the required supported biller integrations
  - **Then** The implementation supports at least three billers: ElectroCo, AquaCo, and TopUpNet.
- **Scenario 2**
  - **Given** PayLink is integrating or processing a request for a supported biller
  - **When** PayLink sends an inquiry or payment request to ElectroCo
  - **Then** ElectroCo is integrated through REST JSON and supports inquiry by meter number.
- **Scenario 3**
  - **Given** PayLink is integrating or processing a request for a supported biller
  - **When** PayLink sends an inquiry or payment request to AquaCo
  - **Then** AquaCo is integrated through its SOAP-style XML over HTTP interface and handles its distinct field names and error codes.
- **Scenario 4**
  - **Given** PayLink is integrating or processing a request for a supported biller
  - **When** PayLink sends a payment request to TopUpNet and awaits its asynchronous result
  - **Then** TopUpNet is integrated through REST JSON and supports asynchronous payment results through callbacks.
- **Scenario 5**
  - **Given** PayLink is integrating or processing a request for a supported biller
  - **When** PayLink receives and processes a response from a supported biller
  - **Then** The integrations handle each biller's documented response behavior and payment outcome.
- **Scenario 6**
  - **Given** PayLink is integrating or processing a request for a supported biller
  - **When** the project scope is finalized and the optional NetCo integration is considered
  - **Then** NetCo is optional and is not required for the minimum implementation.
- **Scenario 7**
  - **Given** PayLink is integrating or processing a request for a supported biller
  - **When** ElectroCo changes its API field names, amount units, or request-signing requirements
  - **Then** Changes to ElectroCo's API, including changed field names, amounts expressed in piasters, and signed requests, should be isolated to the ElectroCo integration rather than requiring changes to the other biller integrations.

### US-16 — Calculate service fees
**Priority:** Must

**Module(s):** Fees and Commissions

**User story:** As the system, I want to calculate service fees according to the biller category and configured promotions so that customers are charged the correct total.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a customer is reviewing or confirming a bill payment
  - **When** PayLink calculates the fee for an electricity or water bill
  - **Then** Electricity and water payments have a fixed service fee of 2.50 EGP.
- **Scenario 2**
  - **Given** a customer is reviewing or confirming a bill payment
  - **When** PayLink calculates the fee for a mobile top-up
  - **Then** Mobile top-ups have a service fee of 1.5% of the top-up amount, with a minimum fee of 1 EGP.
- **Scenario 3**
  - **Given** a customer is reviewing or confirming a bill payment
  - **When** PayLink calculates the fee for an internet payment
  - **Then** Internet payments have a fee of 2 EGP for amounts up to and including 200 EGP, and 4 EGP for amounts above 200 EGP.
- **Scenario 4**
  - **Given** a customer is reviewing or confirming a bill payment
  - **When** PayLink evaluates a payment for a biller covered by an active promotion
  - **Then** A promotion can set the service fee to zero for one selected biller during configurable start and end dates.
- **Scenario 5**
  - **Given** a customer is reviewing or confirming a bill payment
  - **When** PayLink prepares the bill-payment summary for the customer before confirmation
  - **Then** The system displays the applicable fee and total amount before the customer confirms payment.
- **Scenario 6**
  - **Given** a customer is reviewing or confirming a bill payment
  - **When** PayLink performs a service-fee calculation using a monetary amount
  - **Then** Fee calculations use exact decimal monetary values.

### Agents, Limits, and Support

### US-17 — Pay bills on behalf of customers and earn commission
**Priority:** Should

**Module(s):** Accounts and Wallet, Payment Processing, Fees and Commissions

**User story:** As an agent, I want to make bill payments on behalf of customers so that I can provide payment services and earn a commission.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** an agent is making a payment on behalf of a customer
  - **When** an agent submits a bill-payment request on behalf of a customer
  - **Then** An agent can initiate a bill payment on behalf of a customer.
- **Scenario 2**
  - **Given** an agent is making a payment on behalf of a customer
  - **When** PayLink creates the payment record from an agent-initiated request
  - **Then** The system identifies the agent associated with the payment.
- **Scenario 3**
  - **Given** an agent is making a payment on behalf of a customer
  - **When** the biller confirms that the agent-assisted payment has completed
  - **Then** When the payment completes, PayLink credits the agent's wallet with a commission equal to 40% of the service fee.
- **Scenario 4**
  - **Given** an agent is making a payment on behalf of a customer
  - **When** PayLink posts the commission earned from a completed agent-assisted payment
  - **Then** The commission is recorded as a ledger movement in the agent's wallet.
- **Scenario 5**
  - **Given** an agent is making a payment on behalf of a customer
  - **When** an agent-assisted payment reaches a failed, rejected, or otherwise non-completed outcome
  - **Then** The commission is credited only when the payment completes.

### US-18 — Enforce single-payment and daily limits
**Priority:** Must

**Module(s):** Fraud Checks (extra), Payment Processing

**User story:** As the system, I want to enforce single-payment and daily payment limits so that payments outside the permitted limits are rejected.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a customer attempts to make a payment
  - **When** the customer submits a payment amount for validation
  - **Then** A single payment must be at least 5 EGP and no more than 10,000 EGP.
- **Scenario 2**
  - **Given** a customer attempts to make a payment
  - **When** PayLink calculates the daily total for a customer whose account level is Basic
  - **Then** The daily payment limit is 5,000 EGP for Basic accounts.
- **Scenario 3**
  - **Given** a customer attempts to make a payment
  - **When** PayLink calculates the daily total for a customer whose account level is Verified
  - **Then** The daily payment limit is 30,000 EGP for Verified accounts.
- **Scenario 4**
  - **Given** a customer attempts to make a payment
  - **When** the submitted amount or resulting daily total exceeds an applicable limit
  - **Then** A payment that exceeds the applicable single-payment or daily limit is rejected.
- **Scenario 5**
  - **Given** a customer attempts to make a payment
  - **When** PayLink returns the result of a payment attempt that has been rejected for exceeding a limit
  - **Then** The system provides a clear reason when it rejects a payment for exceeding a limit.

### US-19 — Block an account after more than five payments within 60 seconds
**Priority:** Should

**Module(s):** Fraud Checks (extra)

**User story:** As the system, I want to block an account for 10 minutes when it makes more than five payments within 60 seconds so that rapid repeated payments from the same account are limited.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** an account has initiated payments
  - **When** each new payment attempt is recorded for the account's rolling 60-second window
  - **Then** The system tracks the number of payments made by that account during the window.
- **Scenario 2**
  - **Given** an account has made more than five payments within a rolling 60-second window
  - **When** the sixth payment attempt is recorded within the same rolling 60-second window
  - **Then** The system blocks that account from making further payments for 10 minutes.
- **Scenario 3**
  - **Given** an account has not exceeded five payments within a rolling 60-second window
  - **When** the system evaluates an account whose rolling-window count is five payments or fewer
  - **Then** The velocity rule does not block the account under this threshold.
- **Scenario 4**
  - **Given** an account is making payment attempts
  - **When** the account's payment-velocity rule is reviewed for prioritization
  - **Then** This rule retains the Should priority.

### US-20 — Search payment records
**Priority:** Must

**Module(s):** Payment Processing

**User story:** As a support employee, I want to search for a payment by its reference and view its full history so that I can investigate customer payment issues.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a support employee is investigating a payment
  - **When** the support employee submits a payment reference in the search request
  - **Then** support employees can search for a payment using its reference.
- **Scenario 2**
  - **Given** a support employee is investigating a payment
  - **When** PayLink finds a payment matching the submitted reference
  - **Then** The system displays the payment's full recorded history.
- **Scenario 3**
  - **Given** a support employee is investigating a payment
  - **When** the support employee opens the matching payment's history
  - **Then** The history includes the payment's state changes and related information needed to investigate the payment.

### US-21 — Block and unblock customer accounts
**Priority:** Should

**Module(s):** Accounts and Wallet, Fraud Checks (extra)

**User story:** As a support employee, I want to block or unblock a customer account so that I can respond to account-related support or security issues.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a support employee is authorized to manage account access
  - **When** an authorized support employee submits a request to block a customer account
  - **Then** An authorized support employee can block an account.
- **Scenario 2**
  - **Given** a support employee is authorized to manage account access
  - **When** an authorized support employee submits a request to unblock a blocked customer account
  - **Then** An authorized support employee can unblock an account.
- **Scenario 3**
  - **Given** a support employee is authorized to manage account access
  - **When** PayLink successfully applies a block or unblock action to the customer account
  - **Then** The account's block or unblock action is recorded in the audit log.

### Notifications and Administration

### US-22 — Notify customers of payment outcomes
**Priority:** Must

**Module(s):** Notifications

**User story:** As a customer, I want to receive notifications when a payment completes or fails so that I know its outcome.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a payment reaches a completed or failed outcome
  - **When** a payment state changes to Completed or Failed
  - **Then** The system sends SMS and push notifications for completed and failed payments.
- **Scenario 2**
  - **Given** a payment reaches a completed or failed outcome
  - **When** the notification content is prepared for a completed payment or for a failed payment with an available failure reason
  - **Then** The notification communicates the relevant payment outcome and, for a failed payment, includes the failure reason when that reason is available.

### US-23 — Retry failed notifications
**Priority:** Should

**Module(s):** Notifications

**User story:** As the system, I want to retry failed SMS and email notifications so that temporary delivery failures do not immediately result in an undelivered notification.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** an SMS or email notification delivery attempt fails
  - **When** an SMS or email provider reports that a notification delivery attempt has failed
  - **Then** A failed SMS or email notification is retried up to three times.
- **Scenario 2**
  - **Given** an SMS or email notification delivery attempt fails
  - **When** the third retry attempt also fails and no further retry remains
  - **Then** If delivery still fails after the retries, the notification is marked undelivered.

### US-24 — Configure fees and limits without redeployment
**Priority:** Should

**Module(s):** Fees and Commissions, Fraud Checks (extra)

**User story:** As an admin, I want to edit fee and limit values without redeploying the application so that business-rule changes can be applied through configuration.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** an admin is authorized to change business configuration
  - **When** the admin submits and saves a change to a configured service fee
  - **Then** An admin can edit configured service-fee values.
- **Scenario 2**
  - **Given** an admin is authorized to change business configuration
  - **When** the admin submits and saves a change to a configured payment limit
  - **Then** An admin can edit configured payment-limit values.
- **Scenario 3**
  - **Given** an admin is authorized to change business configuration
  - **When** a payment or fee calculation reads the updated configuration after the change is saved
  - **Then** Updated values are used by the relevant fee and limit checks without requiring an application redeployment.

### US-25 — Audit money movements and administrative actions
**Priority:** Must

**Module(s):** Accounts and Wallet, Biller Catalog, Fees and Commissions, Fraud Checks (extra)

**User story:** As the system, I want to audit every money movement and administrative action so that important operations can be traced.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** a money movement or administrative action occurs
  - **When** a wallet operation posts a money movement
  - **Then** Every wallet money movement is recorded in the ledger and has a corresponding audit record.
- **Scenario 2**
  - **Given** a money movement or administrative action occurs
  - **When** an authorized administrator or support employee performs an administrative action
  - **Then** Every administrative action has an audit record, even when it does not change a wallet balance.
- **Scenario 3**
  - **Given** a money movement or administrative action occurs
  - **When** PayLink creates the audit record for a money movement or administrative action
  - **Then** The audit log is a separate entity from the ledger and records the actor, action, timestamp, and reason or related operation reference.
- **Scenario 4**
  - **Given** a money movement or administrative action occurs
  - **When** PayLink stores the ledger and audit records associated with the same operation
  - **Then** Related ledger and audit records are linked using an operation/reference identifier where applicable.
- **Scenario 5**
  - **Given** a money movement or administrative action occurs
  - **When** PayLink calculates a wallet balance from its ledger entries
  - **Then** The ledger remains the source for wallet-balance calculations; the audit log does not replace it.

### US-26 — View daily payment and revenue totals
**Priority:** Could

**Module(s):** Payment Processing, Fees and Commissions, Biller Integration

**User story:** As an admin, I want to view daily payment totals, service fees, agent commissions, and failures by biller so that I can monitor PayLink's daily activity.

**Acceptance criteria:**
- **Scenario 1**
  - **Given** an admin requests daily activity totals
  - **When** the admin opens the daily activity summary for a selected date
  - **Then** The system provides daily totals for payments.
- **Scenario 2**
  - **Given** an admin requests daily activity totals
  - **When** PayLink aggregates the day's recorded bill payments
  - **Then** The system provides daily service-fee totals.
- **Scenario 3**
  - **Given** an admin requests daily activity totals
  - **When** PayLink aggregates the service fees associated with the day's payments
  - **Then** The system provides daily agent-commission totals.
- **Scenario 4**
  - **Given** an admin requests daily activity totals
  - **When** PayLink aggregates agent commissions and groups failed payments by biller
  - **Then** The system provides daily failure totals grouped by biller.

---

### Business Rules and Scope Constraints

The following rules consolidate the fixed business rules and required outcomes in the assignment brief (Sections 2.5–2.7), together with explicitly agreed project refinements. Values identified as configurable must be stored as configuration rather than hard-coded.

#### Payment lifecycle and wallet handling

- Every payment must be in exactly one state and may follow only the transitions defined in the payment lifecycle:
  - Initiated → FundsHeld when fraud checks pass and the wallet has sufficient available funds.
  - Initiated → Rejected when fraud checks fail or available funds are insufficient.
  - FundsHeld → SentToBiller when the payment request is sent to the biller.
  - SentToBiller → Completed when the biller confirms the payment.
  - SentToBiller → Failed when the biller refuses the payment.
  - SentToBiller → Unknown when no response is received within the biller timeout.
  - Unknown → Completed when a later callback, retry, or settlement result confirms payment.
  - Unknown → Failed when the biller later refuses the payment or reconciliation confirms that the payment was not made.
  - Failed → Refunded when the held funds are released back to the wallet.
- Completed, Rejected, and Refunded are final states; no further payment-state transitions are allowed from them.
- Funds must be held before the payment request is sent to the biller.
- A failed payment releases its held funds to the wallet. This is the release of reserved funds, not a refund of a completed payment.
- An Unknown payment must not be refunded automatically. Its funds remain held until the system confirms that the biller did not receive the payment.
- While a payment is internally Unknown and its outcome is uncertain, the customer-facing status is Pending or Processing, not Failed or Rejected. Failed or Rejected is displayed only when that outcome is confirmed.
- A repeated payment request with the same idempotency key must return the original result and must not create another payment or wallet charge.
- Every wallet balance movement must create a ledger entry. Wallet balances are derived from ledger entries and must not be overwritten directly.
- Concurrent payments must not cause a wallet's available balance to become negative. If the balance can cover only one of two simultaneous payments, one succeeds and the other is rejected.

#### Limits, fees, and commissions

| Rule | Required value or behavior |
|---|---|
| Daily payment limit — Basic account | 5,000 EGP |
| Daily payment limit — Verified account | 30,000 EGP |
| Minimum single payment | 5 EGP |
| Maximum single payment | 10,000 EGP |
| Electricity and water service fee | Fixed 2.50 EGP |
| Mobile top-up service fee | 1.5% of the top-up amount, with a minimum fee of 1 EGP |
| Internet service fee | 2 EGP for amounts up to and including 200 EGP; 4 EGP for amounts above 200 EGP |
| Promotion | The fee is 0 for one selected biller during a configurable promotion period with configurable start and end dates |
| Agent commission | 40% of the service fee, credited to the agent's wallet when the payment completes |
| Velocity rule | More than five payments within 60 seconds from one account triggers a 10-minute block; this rule retains its Should priority |

- The fee, limit, promotion, commission, and velocity-rule values must be configurable rather than hard-coded.
- Agent commission is credited only after the associated payment completes. It is recorded as a ledger movement in the agent's wallet.

#### Biller communication and payment recovery

- A live biller request has a timeout of 10 seconds. If no response is received within that time, the payment becomes Unknown.
- An Unknown payment is re-queried up to three times, after 1, 5, and 15 minutes. After these retries, it waits for reconciliation.
- PayLink must support the required integrations with ElectroCo, AquaCo, and TopUpNet, each using its documented protocol and response behavior. NetCo's daily batch integration is optional.
- TopUpNet may initially respond with "accepted" and later send the final success or failure result through an asynchronous callback.
- Duplicate TopUpNet callbacks must be ignored and logged; processing the same callback more than once must not complete or charge a payment more than once.
- If settlement data conflicts with PayLink's recorded payment state, the discrepancy must be flagged in the reconciliation report for support review. Reconciliation must not automatically overwrite the recorded payment state.
- Adding a new biller must require only a new integration and configuration; existing business modules must remain unchanged.

#### Notifications and monetary precision

- Completed and failed payments generate customer notifications through the supported channels.
- A failure notification includes a clear failure reason whenever one is available.
- Notification delivery failure must not change the payment outcome, reverse a successful payment, or prevent payment processing from completing.
- A failed SMS or email delivery is retried three times. If delivery still fails after the third retry, the notification is marked undelivered.
- All monetary values and calculations must use exact decimal types; floating-point types must never be used for money.

#### Agreed project scope refinements

- The distinction between Basic and Verified accounts is limited to the daily payment limit; no additional transaction restrictions are introduced based only on account level.
- Customer-facing transaction types are Wallet top-up, Bill payment, and Refund. Agent commission is recorded as a ledger movement but does not need to be presented as a separate customer-facing transaction type.
- The agent cash top-up authorization and transfer flow is an explicit project refinement; the assignment brief names agent cash top-ups but does not fully detail that workflow.
- FR-27, the completed-payment refund request, was removed. Completed payments remain final and cannot be refunded.
- The ledger fields in the requirements describe the agreed information needed to record movements and derive balances; they are not presented as a verbatim list of mandatory fields from the assignment brief.


---

## Non-Functional Requirements

The six NFRs below reflect the assignment brief's requirement for at least six measurable NFRs, with tests or reports demonstrating their targets. The refined wording makes the verification method clearer without inventing additional numeric targets.

### NFR-1 — Correctness

**Refined requirement:** During the automated duplicate-request and concurrent-payment tests, PayLink must not charge the same payment more than once and must never allow a wallet's available balance to become negative.

**Verification:**
- Submit the same payment request more than once with the same idempotency key; verify that only one payment and one corresponding wallet charge are recorded.
- Submit two payments concurrently from a wallet whose available balance can cover only one; verify that one payment succeeds, the other is rejected, and the available balance never becomes negative.
- The tests must pass with zero violations.

**Clarification:** The duplicate-request test uses the same idempotency key for retries. Matching payment details with different keys are not treated as duplicates; semantic duplicate detection is outside the current scope.

### NFR-2 — Performance

**Refined requirement:** PayLink must successfully complete at least 100 bill payments per second for 60 consecutive seconds while integrated with the project's mock billers.

**Verification:**
- Run an end-to-end load test using the mock billers as controlled simulations of the external biller services.
- Maintain a workload sufficient for PayLink to complete at least 100 successful payments per second for 60 consecutive seconds.
- Count a payment only when PayLink has received a successful biller outcome and moved the payment to Completed.
- Record the number of successful completed payments per second and the test duration in the test report.
- Use mock billers so that external service response behavior is controlled and repeatable, and the test does not depend on real biller availability.

**Remaining test-design details:** The brief does not specify response-time limits, test hardware, or the number of concurrent clients. These should be documented in the performance test plan so results are reproducible. The throughput target itself is defined here as successful payments reaching Completed, not merely incoming requests.

### NFR-3 — Resilience

**Refined requirement:** When one biller becomes unavailable, PayLink must continue accepting and processing valid payment requests for other available billers. The unavailability of one biller must not cause payment requests directed to other available billers to fail or be rejected.

**Verification:**
- Simulate one biller's service being unavailable during testing.
- Submit valid payment requests to another available biller.
- Verify that the requests to the available biller are accepted and processed through the normal payment flow.
- Verify that no request to the available biller fails solely because the other biller is unavailable.


### NFR-4 — Modifiability
**Refined requirement:** PayLink must allow a new biller to be added without requiring changes to existing business modules.

**Verification:**
- Add a new mock biller with its name, available services, required input fields, and service limits.
- Verify that the new biller appears in the biller list and that its services and details are displayed correctly.
- Verify that customers can select the new biller and submit a valid payment request for one of its services.
- Review the changes made to add the biller and verify that no existing business module was modified.

### NFR-5 — Auditability

**Refined requirement:** 100% of money movements and administrative actions performed in PayLink must have corresponding audit records. Each record must identify who or what initiated the action, when it occurred, and why it occurred.

**Verification:**
- Exercise every supported money-movement path, including wallet top-up, payment hold, hold release, completed payment, and agent commission.
- Exercise administrative actions, including adding/editing/disabling billers, changing fees or limits, and blocking/unblocking accounts.
- Compare the performed actions with the audit records.
- Verify that 100% of money movements and administrative actions have an audit record containing the actor, timestamp, and reason or operation reference.

### NFR-6 — Testability

**Refined requirement:** The automated test suite must achieve at least 70% line coverage for the domain-logic code. The CI pipeline must run automated tests and report line coverage for the domain-logic code.

**Verification:**
- Run the automated test suite in CI.
- Inspect the line-coverage report generated by the CI pipeline.
- Verify that the reported line coverage for domain-logic code is at least 70%.
