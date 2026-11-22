# Prompt Log

## Earlier prompts

> "write "mazen" in requirements.md file in docs in paylink repo"

> "change mazen to jana in the requirmenets.md and save the prompt in the prompt-log.md"

> "change fr-01 to a user story"

> "no from the pdf"

## PayLink requirements refinement

> "A) accounts and wallet module: mandatory fields: email or phone and password. verification is through sms or email. two accounts cant share the same credentials. suggest a way to verify a verified account. affects only daily limits, what are the other transaction restrictions? . transaction history: biller name, amount, status: successful, failed. if card payment fails, it should ask the user to retry. explain the agent cash payment process as it's mentioned in the pdf. fill the missing parts in the FR-4 using the business rules part in the pdf. what are transaction types, are they identified by their state? but probably add money to balance, bill payment. make the ledger entry have the attributes in which the balance is not overwritten, also use the payment scenario in section 2.5, first calculate the balance, calculate the amount paid, then subtract the amount paid from the balance and save the new value."

> "dont assume, use only the pdf and the previous answers to decision questions and write the requirement before and after refinement so i can see the difference"

> "failed payments should refund automatically right?"

> "this is updated in the requirements right?"

> "A) 1. first registration requires phone number, then later log in requires at least one is required 2. account is activated when its verified through email or sms 3. Should we keep the difference between basic and verified accounts limited to the daily payment limit, as the brief explicitly states?: YES. 4. for each user display only relevant information, when its a normal user only display the amount paid + service fee = total amount paid, if its an agent display the commission and other relevant info. for each type of transaction, display the amount and type. 5. retry if failed 6. make the cash top-up workflow so that the system needs to check that the user is agent so that they can send the money given to them by the user to the user's balance. 7.\n\n- Wallet top-up\n- Bill payment\n- Refund, only 8. make the ledger entry fields so that it doesnt conflict with any business rules 9. make it display rejected or failed 10. remove FR-27, completed payment is a final state 11. Should push notifications also have three retries: no 12. what do you mean like make its priority must instead of should? 13. no netCo is optional"

> "leave it at should"


---

## PayLink requirements refinement — prompts and answers

The user prompts below are quoted. Assistant responses are recorded as concise summaries of the answers and decisions made in the conversation.

### 1. Initial refinement instructions

**User prompt**

> "A) accounts and wallet module: mandatory fields: email or phone and password. verification is through sms or email. two accounts cant share the same credentials. suggest a way to verify a verified account. affects only daily limits, what are the other transaction restrictions? . transaction history: biller name, amount, status: successful, failed. if card payment fails, it should ask the user to retry. explain the agent cash payment process as it's mentioned in the pdf. fill the missing parts in the FR-4 using the business rules part in the pdf. what are transaction types, are they identified by their state? but probably add money to balance, bill payment. make the ledger entry have the attributes in which the balance is not overwritten, also use the payment scenario in section 2.5, first calculate the balance, calculate the amount paid, then subtract the amount paid from the balance and save the new value."

**Assistant answer (summary)**

- Keep the distinction between transaction type and payment state: a transaction type describes the operation; a payment state describes its position in the payment lifecycle.
- The brief defines wallet top-up, bill payment, and refund-related operations. Agent commission must also be recorded as a wallet movement when earned.
- Do not overwrite wallet balances. Record every movement in ledger entries and derive balances from those entries.
- For a payment, reserve the bill amount plus service fee by moving it from available balance to held balance. If the payment completes, consume the held amount; do not subtract it from available balance a second time. If it fails, release the held amount back to available balance. If it is Unknown, keep the amount held.
- The brief does not fully specify the agent cash top-up workflow, so it should not be invented as if it were explicitly stated there.
- Basic and verified account daily limits are 5,000 EGP and 30,000 EGP respectively. Other account-level restrictions should not be invented.

### 2. Request to show original and refined requirements

**User prompt**

> "dont assume, use only the pdf and the previous answers to decision questions and write the requirement before and after refinement so i can see the difference"

**Assistant answer (summary)**

Use the assignment PDF and the user's explicit decisions as the sources. Show each original functional requirement before its refined version, make changes visible, and label any additional user-provided refinement separately from rules stated in the PDF. Do not fill gaps with assumptions.

### 3. Automatic handling of failed payments

**User prompt**

> "failed payments should refund automatically right?"

**Assistant answer**

Yes. Under the payment lifecycle in Section 2.5, a payment that reaches Failed should automatically release its held funds back to the customer's available wallet balance and transition to Refunded. This is a release of reserved funds, rather than returning money that was already finally charged.

- Failed → Refunded: automatic release of held funds.
- Unknown: funds remain held until the outcome is confirmed.
- Completed: final state; it cannot transition to Refunded.

### 4. Whether the requirements file had been updated

**User prompt**

> "this is updated in the requirements right?"

**Assistant answer**

The behavior had been clarified in the conversation, but the assistant had not yet edited the actual requirements.md file. The requirements should explicitly state that failed payments release held funds and become Refunded, Unknown payments keep funds held, and Completed is final.

### 5. Account, history, top-up, ledger, and lifecycle decisions

**User prompt**

> "A) 1. first registration requires phone number, then later log in requires at least one is required 2. account is activated when its verified through email or sms 3. Should we keep the difference between basic and verified accounts limited to the daily payment limit, as the brief explicitly states?: YES. 4. for each user display only relevant information, when its a normal user only display the amount paid + service fee = total amount paid, if its an agent display the commission and other relevant info. for each type of transaction, display the amount and type. 5. retry if failed 6. make the cash top-up workflow so that the system needs to check that the user is agent so that they can send the money given to them by the user to the user's balance. 7.

- Wallet top-up
- Bill payment
- Refund, only 8. make the ledger entry fields so that it doesnt conflict with any business rules 9. make it display rejected or failed 10. remove FR-27, completed payment is a final state 11. Should push notifications also have three retries: no 12. what do you mean like make its priority must instead of should? 13. no netCo is optional"

**Assistant answer (summary)**

The following decisions were confirmed:

1. **Registration:** A phone number is mandatory at first registration.
2. **Login:** At least one login identifier (phone number or email) is required.
3. **Activation:** The account becomes active after verification through either email or SMS.
4. **Account levels:** Basic and verified accounts differ only in their daily payment limits. No additional restrictions are introduced.
5. **Transaction history:** Display information relevant to the user's role.
   - Normal customer: bill amount + service fee = total amount paid.
   - Agent: commission and other relevant agent information.
   - Each transaction displays its amount and type.
6. **Failed card top-up:** Allow the user to retry.
7. **Agent cash top-up:** Check that the person performing the cash top-up is an agent before allowing the agent to transfer the cash received from the customer into that customer's wallet. This is a user-provided workflow refinement; the brief does not detail the full process.
8. **Customer-facing transaction types:** Wallet top-up, bill payment, and refund. Commission still needs a ledger record because it changes the agent's wallet, but it does not need to be added as a customer-facing transaction type.
9. **Ledger:** Every balance movement must be recorded; balances must be derived from ledger entries. Use exact decimal monetary values, not floating-point values. A suitable ledger design must support available and held balance movements and must not conflict with the payment lifecycle.
10. **Payment status display:** Display Rejected or Failed to the customer rather than exposing the internal Unknown state.
11. **FR-27:** Remove it entirely. Completed is a final state and cannot transition to Refunded.
12. **Failed payment:** Automatically release held funds and transition to Refunded, as described in the lifecycle.
13. **Push notifications:** No retry mechanism. The brief's three-retry rule applies to SMS or email notifications.
14. **NetCo:** Optional; it is not required for implementation.

### 6. FR-19 priority

**User prompt**

> "what do you mean like make its priority must instead of should?"

**Assistant answer (summary)**

The question was whether to keep FR-19's original priority or raise it. FR-19 concerns blocking an account for 10 minutes after more than five payments within 60 seconds. The brief labels it Should.

**User prompt**

> "leave it at should"

**Assistant answer**

Keep FR-19 at **Should**, exactly as specified in the brief. Do not change it to Must.

### 7. Confirmed payment lifecycle rules

The agreed lifecycle behavior is:

- Initiated → FundsHeld when fraud checks pass and sufficient funds are available.
- Initiated → Rejected when fraud checks fail or funds are insufficient.
- FundsHeld → SentToBiller when the request is sent.
- SentToBiller → Completed when the biller confirms.
- SentToBiller → Failed when the biller refuses.
- SentToBiller → Unknown when no response arrives within the timeout.
- Unknown → Completed or Failed only after later confirmation.
- Failed → Refunded when held funds are released to the wallet.
- Completed, Rejected, and Refunded are final states.
- Unknown payments must not be refunded automatically while the biller's outcome remains uncertain.

**FR-27 is removed.** The requirements set therefore contains FR-1 through FR-26 and FR-28; there is no FR-27.

---

## Subsequent PayLink refinements — previously unlogged prompts

The following entries record the later requirement-refinement discussion that had not yet been added to this log. Where the exact original wording was not available in the current conversation, the prompt is recorded as a summary rather than presented as a verbatim quote.

### 8. Biller configuration and extensibility

**User prompt (summary)**

Clarify how adding billers should work under the modifiability requirement, and choose between a configuration-driven design and one that requires changes to the Biller Catalog.

**Assistant answer (summary)**

The user selected **Design B**:
- Biller and service metadata is stored as data/configuration and managed through the existing administration functionality.
- Adding a biller must not require code changes to the Biller Catalog or other business modules.
- If a provider uses a protocol/API that is not already supported, a new adapter may be implemented within the Biller Integration module, together with its configuration.
- Existing adapters remain unchanged.

### 9. Performance target measurement

**User prompt (summary)**

Clarify what counts toward the NFR-2 target of 100 payments per second for one minute, and how mock billers should be used in the performance test.

**Assistant answer (summary)**

The agreed target is **100 successfully completed payments per second for 60 consecutive seconds**. A payment counts only after the biller confirms success and PayLink moves it to `Completed`. Mock billers simulate external providers under controlled, repeatable conditions so the test does not depend on real biller availability.

### 10. Ledger and audit-log separation

**User prompt (summary)**

Clarify whether the ledger and audit log should be separate entities and what each should record.

**Assistant answer (summary)**

Keep them as separate entities with different responsibilities:
- The ledger records financial movements and remains the source of truth for wallet-balance calculations.
- The audit log records the actor, action, timestamp, and reason or related operation reference. It covers money movements and administrative actions.
- Related records should be linked by an operation/reference ID where appropriate. The audit log does not replace the ledger, and the ledger does not replace the audit log.

### 11. Idempotency and matching payment details

**User prompt (summary)**

Clarify whether matching payment details should be treated as the same payment, even when the idempotency keys differ.

**Assistant answer (summary)**

The idempotency key identifies a retry of the same logical request:
- A retry of the same logical payment reuses the same key and returns the original result.
- A new payment uses a new key, even if its details match a previous payment.
- Matching details with different keys are not automatically treated as duplicates. Semantic duplicate detection is a separate feature and is not required by the brief.

### 12. Check consistency with the assignment brief

**User prompt**

> "so now the requirement is consistent with the behavior specified in the doc."

**Assistant answer (summary)**

The requirements were checked against the assignment brief. The core payment lifecycle and the agreed refinements were consistent, but several details still needed to be made explicit: customer-facing processing information for Unknown payments, a clear failure reason in SMS, notification-provider outages not affecting payment completion, duplicate callback logging, the specified settlement discrepancy case, and an unambiguous definition of the velocity-rule count. The assistant also identified the Given/When/Then acceptance-criteria format as a required formatting change.

### 13. Convert acceptance criteria and remove the push-retry extension

**User prompt**

> "write the acceptance criteria in the Given/When/Then format, remove any assumption or extension on push notification requirement, remove fr-27 yes"

**Assistant answer (summary)**

Updated `docs/requirements.md`:
- Reformatted the acceptance criteria as Given/When/Then scenarios.
- Kept SMS and push notifications for completed and failed payment outcomes.
- Removed the push-notification retry requirement because the brief specifies retries for SMS and email, not push.
- Limited the three-retry rule to SMS and email.
- Kept FR-27 absent from the requirements and removed the obsolete FR-27 note.
- Preserved the other agreed requirements and priorities.

### 14. Update this prompt log

**User prompt**

> "update the prompt-log with all the unlogged prompts in this chat"

**Assistant action**

Add the unlogged refinement prompts and their corresponding decision summaries to this file. The earlier push-notification decision remains no push retries; the latest requirements update restores that behavior in line with the brief.
