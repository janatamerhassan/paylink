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
