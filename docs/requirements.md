# PayLink — Refined User Stories

This document expresses the refined functional requirements as user stories with acceptance criteria.

## Accounts and Wallet

### US-FR-1 — Register and activate a customer account
**Priority:** Must

**User story:** As a prospective customer, I want to register using a phone number and password and verify my account through SMS or email so that I can activate and use PayLink.

**Acceptance criteria:**
- Registration requires a phone number and password.
- An email address may also be associated with the account.
- The system must not allow two accounts to share the same phone number or email credentials.
- The account becomes active only after the user completes verification through either SMS or email.
- A customer who has not completed verification must not be treated as having an active account.

### US-FR-2 — Upgrade to a verified account
**Priority:** Should

**User story:** As a customer, I want to complete the verified-account process so that my account receives the higher daily payment limit.

**Acceptance criteria:**
- The system supports Basic and Verified account levels.
- The daily payment limit is 5,000 EGP for Basic accounts and 30,000 EGP for Verified accounts.
- The distinction between Basic and Verified accounts is limited to the daily payment limit.
- No additional transaction restrictions are introduced based only on account level.

### US-FR-3 — View wallet balance and transaction history
**Priority:** Must

**User story:** As a customer, I want to view my available balance, held balance, and transaction history so that I can track my wallet activity.

**Acceptance criteria:**
- The wallet view displays available and held balances.
- The transaction history displays the amount and type of each transaction.
- A normal customer sees the bill amount, service fee, and total amount paid for a bill payment.
- An agent sees commission information and other information relevant to the agent's activity.
- The history displays information relevant to the role of the signed-in user.

### US-FR-4 — Add funds to a wallet
**Priority:** Must

**User story:** As a customer, I want to add funds to my wallet using a simulated card payment or an agent cash top-up so that I can pay bills through PayLink.

**Acceptance criteria:**
- The system supports wallet top-ups through a simulated card payment and through an agent cash top-up.
- If a simulated card top-up fails, the customer is prompted to retry.
- For an agent cash top-up, the system checks that the person performing the operation is an agent before allowing the operation.
- After the agent check succeeds, the agent can transfer the cash received from the customer into that customer's wallet.
- A successful top-up is recorded as a wallet movement in the ledger.

### US-FR-5 — Record wallet movements in a ledger
**Priority:** Must

**User story:** As the system, I want to record every wallet balance movement in a ledger and derive balances from those entries so that wallet balances remain traceable and consistent.

**Acceptance criteria:**
- Every wallet balance movement creates a ledger entry.
- Wallet balances are calculated from ledger entries and are never overwritten directly.
- Ledger entries identify the affected wallet, the related operation or reference, the entry type, the exact decimal amount, the affected balance category (available or held), and the creation time.
- The ledger supports movements between available and held balances.
- Monetary values use exact decimal representation; floating-point values are not used for money calculations.
- Ledger records cover wallet top-ups, payment holds, hold releases, completed payments, and agent commission movements.
- A payment hold reserves the bill amount plus the service fee by decreasing available balance and increasing held balance.
- When a payment completes, the held amount is consumed; available balance is not decreased a second time.
- When a payment fails, the held amount is released back to available balance.
- When a payment is Unknown, its held amount remains held until the outcome is confirmed.

## Biller Management and Payments

### US-FR-6 — Manage billers and services
**Priority:** Must

**User story:** As an administrator, I want to add, edit, and disable billers and their services so that PayLink can manage the bill-payment providers it supports.

**Acceptance criteria:**
- An administrator can add a biller.
- An administrator can edit biller and service information.
- An administrator can disable a biller or service.
- Disabled billers or services are not offered for new customer payments.

### US-FR-7 — View available billers and required information
**Priority:** Must

**User story:** As a customer, I want to view available billers and the information required by each biller so that I can provide the correct details for a bill inquiry or payment.

**Acceptance criteria:**
- The system displays the available billers and their services.
- The system displays the input fields required by the selected biller.
- The customer can identify the information required before submitting an inquiry.

### US-FR-8 — Inquire about a bill and review its cost
**Priority:** Must

**User story:** As a customer, I want to inquire about a bill and see its amount, service fee, and total cost before paying so that I can decide whether to proceed.

**Acceptance criteria:**
- The system sends the inquiry using the selected biller's required integration format.
- When the biller returns a bill amount, the system calculates the applicable service fee.
- The system displays the bill amount, service fee, and total amount payable before the customer confirms payment.
- The fee calculation follows the configured business rules in US-FR-16.

### US-FR-9 — Pay a bill using the wallet
**Priority:** Must

**User story:** As a customer, I want to pay an inquired bill from my PayLink wallet so that the bill can be submitted to the selected biller.

**Acceptance criteria:**
- The customer can initiate payment after reviewing the bill amount, service fee, and total.
- The system checks that the wallet has sufficient available funds for the total amount.
- The system reserves the total amount before sending the payment request to the biller.
- The payment follows the lifecycle defined in US-FR-11.
- The customer-facing transaction history identifies the operation as a bill payment and displays the relevant amount information.

### US-FR-10 — Prevent duplicate payment processing
**Priority:** Must

**User story:** As the system, I want to use an idempotency key for payment requests so that retrying the same request does not create duplicate payments.

**Acceptance criteria:**
- Each payment request is associated with an idempotency key.
- When the same key is received again, the system returns the original request's result.
- Repeated requests with the same key do not create another payment or duplicate wallet movement.

### US-FR-11 — Enforce the payment lifecycle
**Priority:** Must

**User story:** As the system, I want every payment to follow the defined payment states and transitions so that payment outcomes and wallet movements remain consistent.

**Acceptance criteria:**
- A payment starts in Initiated.
- Initiated transitions to FundsHeld when fraud checks pass and the wallet has sufficient funds.
- Initiated transitions to Rejected when fraud checks fail or funds are insufficient.
- FundsHeld transitions to SentToBiller when the payment request is sent to the biller.
- SentToBiller transitions to Completed when the biller confirms the payment.
- SentToBiller transitions to Failed when the biller refuses the payment.
- SentToBiller transitions to Unknown when no response is received within the configured timeout.
- Unknown can transition to Completed or Failed only after the outcome is later confirmed.
- Failed transitions to Refunded when the held funds are released to the wallet.
- Completed, Rejected, and Refunded are final states.
- Completed must not transition to Refunded.
- Unknown payments must not be refunded automatically while the biller's outcome is uncertain.
- The customer-facing status is displayed as Rejected or Failed, as applicable; the internal Unknown state is not exposed as a customer-facing status.

### US-FR-12 — Hold and release funds according to payment outcome
**Priority:** Must

**User story:** As the system, I want to reserve the payment total before contacting the biller and release it when the payment fails so that customers cannot spend funds already committed to a pending payment.

**Acceptance criteria:**
- Before contacting the biller, the system moves the bill amount plus service fee from available balance to held balance.
- If the payment completes, the system consumes the held amount without subtracting it from available balance again.
- If the payment fails, the system automatically releases the held amount to available balance and records the release in the ledger.
- A failed payment reaches Refunded after its held funds are released.
- If the payment is Unknown, the held amount remains reserved until the outcome is confirmed.
- A payment that is Completed is final and is not refunded.

### US-FR-13 — Handle biller timeouts and unknown outcomes
**Priority:** Must

**User story:** As the system, I want to handle biller timeouts and re-query payments with unknown outcomes so that I do not release funds while a payment may have succeeded.

**Acceptance criteria:**
- A live biller request times out after 10 seconds.
- If no response is received within the timeout, the payment becomes Unknown.
- The system keeps the payment amount held while the outcome remains uncertain.
- The system re-queries an Unknown payment up to three times, after 1, 5, and 15 minutes.
- If the outcome remains unresolved after the retries, the payment is handled through reconciliation.
- The system releases held funds only after it has confirmation that the payment failed or was not made.

### US-FR-14 — Process asynchronous biller callbacks
**Priority:** Must

**User story:** As the system, I want to process asynchronous payment callbacks from billers so that payments can be updated when the final result arrives after the initial response.

**Acceptance criteria:**
- The system supports asynchronous callbacks from TopUpNet.
- An initial accepted response does not by itself mark the payment as Completed.
- A later success callback updates the payment to Completed.
- A later failure callback updates the payment to Failed and triggers the required held-fund release.
- Duplicate callbacks do not cause duplicate state changes or wallet movements.

### US-FR-15 — Integrate with multiple billers
**Priority:** Must

**User story:** As a customer, I want to pay through multiple billers that use different integration formats so that PayLink can support different bill-payment services.

**Acceptance criteria:**
- The implementation supports at least three billers: ElectroCo, AquaCo, and TopUpNet.
- ElectroCo is integrated through REST JSON and supports inquiry by meter number.
- AquaCo is integrated through its SOAP-style XML over HTTP interface and handles its distinct field names and error codes.
- TopUpNet is integrated through REST JSON and supports asynchronous payment results through callbacks.
- The integrations handle each biller's documented response behavior and payment outcome.
- NetCo is optional and is not required for the minimum implementation.
- Changes to ElectroCo's API, including changed field names, amounts expressed in piasters, and signed requests, should be isolated to the ElectroCo integration rather than requiring changes to the other biller integrations.

### US-FR-16 — Calculate service fees
**Priority:** Must

**User story:** As the system, I want to calculate service fees according to the biller category and configured promotions so that customers are charged the correct total.

**Acceptance criteria:**
- Electricity and water payments have a fixed service fee of 2.50 EGP.
- Mobile top-ups have a service fee of 1.5% of the top-up amount, with a minimum fee of 1 EGP.
- Internet payments have a fee of 2 EGP for amounts up to and including 200 EGP, and 4 EGP for amounts above 200 EGP.
- A promotion can set the service fee to zero for one selected biller during configurable start and end dates.
- The system displays the applicable fee and total amount before the customer confirms payment.
- Fee calculations use exact decimal monetary values.

## Agents, Limits, and Support

### US-FR-17 — Pay bills on behalf of customers and earn commission
**Priority:** Should

**User story:** As an agent, I want to make bill payments on behalf of customers so that I can provide payment services and earn a commission.

**Acceptance criteria:**
- An agent can initiate a bill payment on behalf of a customer.
- The system identifies the agent associated with the payment.
- When the payment completes, PayLink credits the agent's wallet with a commission equal to 40% of the service fee.
- The commission is recorded as a ledger movement in the agent's wallet.
- The commission is credited only when the payment completes.

### US-FR-18 — Enforce single-payment and daily limits
**Priority:** Must

**User story:** As the system, I want to enforce single-payment and daily payment limits so that payments outside the permitted limits are rejected.

**Acceptance criteria:**
- A single payment must be at least 5 EGP and no more than 10,000 EGP.
- The daily payment limit is 5,000 EGP for Basic accounts.
- The daily payment limit is 30,000 EGP for Verified accounts.
- A payment that exceeds the applicable single-payment or daily limit is rejected.
- The system provides a clear reason when it rejects a payment for exceeding a limit.

### US-FR-19 — Block excessive payment attempts
**Priority:** Should

**User story:** As the system, I want to temporarily block an account that makes too many payment attempts in a short period so that rapid repeated payments are limited.

**Acceptance criteria:**
- The system tracks payment attempts per account.
- More than five payments within 60 seconds from one account triggers a 10-minute block.
- The block prevents the account from making further payments during the blocking period.
- This rule retains the Should priority.

### US-FR-20 — Search payment records
**Priority:** Must

**User story:** As a support user, I want to search for a payment by its reference and view its full history so that I can investigate customer payment issues.

**Acceptance criteria:**
- Support users can search for a payment using its reference.
- The system displays the payment's full recorded history.
- The history includes the payment's state changes and related information needed to investigate the payment.

### US-FR-21 — Block and unblock customer accounts
**Priority:** Should

**User story:** As a support user, I want to block or unblock a customer account so that I can respond to account-related support or security issues.

**Acceptance criteria:**
- An authorized support user can block an account.
- An authorized support user can unblock an account.
- The account's block or unblock action is recorded in the audit log.

## Notifications, Administration, and Reconciliation

### US-FR-22 — Notify customers of payment outcomes
**Priority:** Must

**User story:** As a customer, I want to receive notifications when a payment completes or fails so that I know its outcome.

**Acceptance criteria:**
- The system sends SMS and push notifications for completed and failed payments.
- The notification communicates the relevant payment outcome.
- Push notifications are not retried if delivery fails.

### US-FR-23 — Retry failed SMS and email notifications
**Priority:** Should

**User story:** As the system, I want to retry failed SMS or email notifications so that temporary delivery failures do not immediately result in an undelivered notification.

**Acceptance criteria:**
- A failed SMS or email notification is retried up to three times.
- If delivery still fails after the retries, the notification is marked undelivered.
- The retry rule applies to SMS and email, not push notifications.

### US-FR-24 — Configure fees and limits without redeployment
**Priority:** Should

**User story:** As an administrator, I want to edit fee and limit values without redeploying the application so that business-rule changes can be applied through configuration.

**Acceptance criteria:**
- An administrator can edit configured service-fee values.
- An administrator can edit configured payment-limit values.
- Updated values are used by the relevant fee and limit checks without requiring an application redeployment.

### US-FR-25 — Audit money movements and administrative actions
**Priority:** Must

**User story:** As the system, I want to audit every money movement and administrative action so that important operations can be traced.

**Acceptance criteria:**
- Every wallet money movement is recorded.
- Every administrative action is recorded.
- Audit records contain enough information to identify the action and trace when it occurred.
- Audit records do not replace the wallet ledger; wallet balances continue to be derived from ledger entries.

### US-FR-26 — Reconcile payments using settlement data
**Priority:** Should

**User story:** As an operations user, I want to reconcile payment records against a biller's settlement file so that unresolved payment outcomes can be confirmed.

**Acceptance criteria:**
- The system can process the relevant daily settlement file.
- The reconciliation identifies payment outcomes that need to be confirmed or corrected.
- Reconciliation can resolve payments that remained Unknown after the configured re-query attempts.
- Held funds are released only when reconciliation confirms that the payment was not made.

### US-FR-28 — View daily payment and revenue totals
**Priority:** Could

**User story:** As an administrator, I want to view daily payment totals, service fees, agent commissions, and failures by biller so that I can monitor PayLink's daily activity.

**Acceptance criteria:**
- The system provides daily totals for payments.
- The system provides daily service-fee totals.
- The system provides daily agent-commission totals.
- The system provides daily failure totals grouped by biller.

---

## Notes on scope and agreed refinements

- FR-27 (requesting a refund for a completed payment) has been removed. Completed is a final payment state and cannot transition to Refunded.
- Failed payments automatically release their held funds and transition to Refunded. This is the release of reserved funds, not a refund of a completed payment.
- Unknown payments keep their funds held until the outcome is confirmed.
- Customer-facing transaction types are Wallet top-up, Bill payment, and Refund. Agent commission is recorded as a ledger movement but does not need to be presented as a separate customer-facing transaction type.
- Customer-facing payment statuses show Rejected or Failed as applicable; Unknown remains an internal payment state.
- NetCo is optional and is not part of the minimum required biller integrations.
- The agent cash top-up authorization and transfer flow is an explicit refinement supplied by the user; the assignment brief does not fully detail that workflow.
- The ledger fields describe a suitable design for recording movements and deriving balances; they are not presented as a verbatim list of mandatory fields from the assignment brief.
