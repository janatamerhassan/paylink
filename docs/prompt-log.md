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

> "A) 1. first registration requires phone number, then later log in requires at least one is required 2. account is activated when its verified through email or sms 3. Should we keep the difference between basic and verified accounts limited to the daily payment limit, as the brief explicitly states?: YES. 4. for each user display only relevant information, when its a normal user only display the amount paid + service fee = total amount paid, if its an agent display the commission and other relevant info. for each type of transaction, display the amount and type. 5. retry if failed 6. make the cash top-up workflow so that the system needs to check that the user is agent so that they can send the money given to them by the user to the user's balance. 7.

- Wallet top-up
- Bill payment
- Refund, only 8. make the ledger entry fields so that it doesnt conflict with any business rules 9. make it display rejected or failed 10. remove FR-27, completed payment is a final state 11. Should push notifications also have three retries: no 12. what do you mean like make its priority must instead of should? 13. no netCo is optional"

> "leave it at should"

> "mazen s ai tool connted"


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

**User prompt (summary)**

Asked whether FR-19's priority should be changed to Must or remain as specified.

**Assistant answer (summary)**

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

---

## PayLink diagrams and final requirements discussions — previously unlogged prompts

The following prompts and answers were not present in the earlier sections of this log. Prompts are quoted where their wording is available; otherwise, they are summarized.

### 15. FR-15 should be a system-oriented user story

**User prompts**

> "FR-15: it says the system should support different biller formats it doesnt relate to the customer as a user story so modify it in requirements.md to match the pdf"

> "the actor names i just changed, change it in the requirements.md"

**Assistant answer (summary)**

Changed the FR-15 user story to describe PayLink's responsibility rather than a customer's goal:

> As the system, I want to integrate with multiple billers using their respective integration formats and protocols so that PayLink can process bill inquiries and payments across different bill-payment services.

The acceptance criteria and priority were retained. The actor-name changes were applied without replacing the refined requirements or use cases with a different set taken directly from the PDF.

### 16. Use-case actor names and notification provider

**User prompts**

> "only change the actor names to follow the pdf but the requirements and use cases remains from the refined not from the pdf"

> "is it required or mentioned in the pdf?"

**Assistant answer (summary)**

Use the PDF's actor terminology where applicable while preserving the refined use cases and requirements. The Admin actor is named **Admin**, and the support role is named **Support Employee**. The Notification Provider was discussed as an external service, but it was not required as a separate actor by the brief. The notification functionality remains within PayLink; the Customer diagram includes **Receive Payment Notification**, connected to Customer.

### 17. Remove the standalone reconciliation module

**User prompts**

> "remove the reconcilation module with its user stories including the operations user actor and its diagram"

> "remove it as a seperate module but leave it as a step for unknow payments"

**Assistant answer (summary)**

Removed reconciliation as a standalone module and removed its separate user story and Operations User actor. Kept settlement-file reconciliation as an internal step in the handling of Unknown payments, after the three re-query attempts. If settlement data confirms success, the payment becomes Completed; if it confirms no payment, it becomes Failed and held funds are released. If the outcome remains unconfirmed, funds stay held. The NFR-3 and architecture wording was adjusted to avoid describing a separate reconciliation module.

### 18. Whether every actor needs a user story

**User prompts**

> "user stories are written for each user of the system right?"

> "but actors can be external systems or human users"

> "so thats why it should have user stories"

> "what are user stories usually written for, all actors or only certain actors"

**Assistant answer (summary)**

An actor in a use-case diagram can be a human or an external system. User stories are generally written for users or stakeholders with goals involving the system; not every actor must automatically have a separate story. An external system can have a story if it has a meaningful goal, but integration interactions are often captured as system requirements or system-oriented stories. The project brief does not require a separate user story for every diagram actor.

### 19. External Biller user stories and use-case diagram

**User prompts**

> "from the pdf, do i need to write external biller user story?"

> "no user stories for external biller but have it as a use case diagram right"

**Assistant answer (summary)**

The PDF does not explicitly require a separate External Biller user story. Keep External Biller as an actor in the relevant use-case diagram because it interacts with PayLink. Represent its bill inquiry, payment request, payment result, and asynchronous callback interactions in the diagram. The corresponding PayLink responsibilities remain covered by system-oriented user stories.

### 20. Renumber the last requirement

**User prompt**

> "change the last requirement numbering to be 26"

**Assistant action**

Changed the final requirement's story identifier in `docs/requirements.md` from **US-FR-28** to **US-FR-26**, leaving its title, user story, acceptance criteria, and priority unchanged.

### 21. Check whether FR-26 is represented in the Admin diagram

**User prompt**

> "is FR-26 complete in the diagram or is there missing use cases"

**Assistant answer (summary)**

The Admin diagram needs the use case **View Daily Payment and Revenue Totals**. One use case is sufficient; the report's required contents can be specified in its description or a note rather than split into four separate use cases. The required report contents are total payments, total service fees, total agent commissions, and total payment failures per biller. The repository's use-case diagram file was empty at the time, so the actual diagram could not be checked until the user supplied its code.

### 22. Add the FR-26 report contents to the Admin diagram

**User supplied diagram**

The user provided the current PlantUML Admin diagram, containing Log In, Manage Billers and Services, Configure Fees and Limits, View Daily Payment and Revenue Totals, and Record Audit Logs, with audit logging included by the biller-management and fee/limit-configuration use cases.

**User request**

> "do that"

This referred to making the report contents explicit in the diagram.

**Assistant answer (summary)**

Kept the existing use cases and relationships, and added a note beside **View Daily Payment and Revenue Totals** listing:
- Total payments
- Total service fees
- Total agent commissions
- Total payment failures per biller

No additional use cases were needed.

### 23. Download PlantUML diagrams

**User prompt**

> "how do i download diagrams on plantUML"
**Assistant answer (summary)**

Explained that a rendered diagram can be saved as an image and recommended SVG for documentation because it remains sharp when resized, with PNG as an alternative when required.

### 24. Include diagrams in GitHub documentation

**User prompt**

> "if its for documantation on github what do i do"

**Assistant answer (summary)**

Recommended committing both the editable PlantUML source (`.puml`) and the rendered SVG image in the repository, then embedding the SVG in Markdown with a relative image path. Suggested keeping source files under `docs/design/` and rendered images under `docs/design/images/`.

### 25. Safari opens the webpage save dialog instead of saving the diagram

**User prompt (context)**

The user shared a screenshot of Safari's Save dialog after right-clicking the rendered PlantUML diagram.

**Assistant answer (summary)**

Explained that Safari was opening **Save Webpage**, not **Save Image As**. Suggested canceling the dialog and right-clicking directly on the rendered diagram. If Safari still offers only webpage saving, ask for the exact PlantUML website/editor URL to provide the correct export steps.

### 26. Update the prompt log again

**User prompt**

> "save all unlogged prompts with answers in this conversation and previous ones to pompt-log.md"

**Assistant action**

Append the previously unlogged PayLink prompts and concise assistant answer/decision summaries to this file, avoiding duplication of prompts already recorded in earlier sections.

---

## Name for prompt-log attribution

**User name:** Lydia Ayman

**Purpose:** Use this name as the author/attribution name in the PayLink prompt log where a student or author name is required. Do not change the existing prompt history or other project content solely for this attribution.


---

## PayLink payment state diagram refinements

### 27. Improve the payment state diagram layout and readability

**User prompts**

> "why does it look different and unclean to what you gave me before"

> "okay show me first"

> "send me plantUml then i will confirm whether to change or not"

> "okay yes"

**Assistant answer and refinement summary**

The user reviewed the rendered payment state diagram and pointed out that its layout looked different and less clean than the earlier version. Rather than committing another change immediately, the assistant provided the PlantUML source for review first. The user approved the revised version before it was committed.

The approved refinement focused on making the diagram cleaner and easier to follow while preserving the agreed payment lifecycle:

- Set the main flow to run from left to right.
- Used orthogonal connector lines and adjusted node and rank spacing to improve alignment.
- Applied consistent typography, rounded state corners, and subdued state borders.
- Used distinct, restrained fills to distinguish normal processing states, successful outcomes, failure/rejection outcomes, the refunded state, and the Unknown state.
- Kept the main transitions readable, including the routes from Sent to Biller to Completed, Failed, or Unknown, and the later confirmation paths from Unknown.
- Added a note to Unknown showing the re-query schedule (1, 5, and 15 minutes), settlement-data check if unresolved, and the rule that funds remain held until the outcome is confirmed.
- Used hidden links only as layout hints to encourage a more organized arrangement; they do not represent additional payment transitions.

**User review and decision**

The user requested a preview of the PlantUML source before approving any change. The revised diagram was approved and committed to:

`docs/design/payment-state-diagram.puml`

**Final decision**

Accept the revised layout and styling. Keep the payment-state behavior consistent with the requirements; the refinement was primarily visual and did not introduce new payment states or business rules.

---

## PayLink functional-requirement extraction and class-diagram work — previously unlogged prompts

This section records the remaining prompts from the November 22–23, 2026 PayLink conversations that were not already represented above. Exact wording is quoted where available; otherwise, prompts are summarized. Existing entries covering FR-15, actor naming, reconciliation, FR-26, and payment-state diagram styling are not repeated.

### 28. Extract functional requirements and review refinement scope

**User prompts**

> "Extract the functional requirements from the document"

> "what are the ambiguities/inconsistencies, conflicts with business/NFR rules, and what should be refined before user stories?"

> "does the pdf allow us to refine or do we have to implement only the given requirements?"

**Assistant answer (summary)**

- Extract the functional requirements and preserve their identifiers and priorities from the assignment brief.
- Before converting them into user stories, identify ambiguities and conflicts with business rules, the payment lifecycle, NFRs, and technical/architecture constraints.
- Refinement is allowed to clarify and complete requirements, but it must not contradict fixed business rules, required Must-level behavior, lifecycle constraints, NFRs, or architecture constraints. Record decisions and distinguish explicit brief content from team decisions.
- Issues discussed included the conflict between FR-27 and the rule that Completed is final, the distinction between Failed and the release of held funds, Unknown-payment handling, biller-specific inquiry capabilities, and the optional status of NetCo.

### 29. Clarify the PlantUML GitHub browser extension

**User prompts**

> "can this extension upload the code on github"

> "what does the extension do?"

> "can you take plantUMl code and upload it in the repo design folder?"

> "upload the rest of the diagrams each actor but only the updated version"

**Assistant answer (summary)**

- The PlantUML GitHub browser extension renders existing PlantUML source files in GitHub's browser interface; it does not upload, create, or commit source files to the repository.
- Repository changes must be made separately by committing or uploading the .puml source files.
- The user requested the remaining actor diagrams to be uploaded to the repository's design folder, using only their updated versions rather than older drafts.

### 30. Decide whether FeeCalculator belongs in the class diagram

**User prompt (summary)**

Asked whether a FeeCalculator class should be added to the PayLink domain-level class diagram.

**Assistant answer (summary)**

Do not add FeeCalculator to the domain-level class diagram. It represents a calculation/service responsibility rather than a core domain entity. Keep fee calculation rules in the requirements; a service class may be considered later in a design-level diagram if needed. Do not introduce a separate FeeRule class.

### 31. Model agent commission and attributes

**User prompts (available wording and summaries)**

> "why does agent have no attributes?"

> "no add these attributes"

Asked whether the commission amount needs a special specification in the class diagram, and whether the agent should have a commission-rate attribute.

**Assistant answer and decisions (summary)**

- Add agentId to Agent, as explicitly requested, even though User already has the inherited userId.
- The user initially accepted adding both agentId and commissionRate, then the recommendation was to remove commissionRate because the rate is a fixed business rule rather than a necessary per-agent attribute. Retain agentId only.
- Keep commissionAmount in Payment. It represents the commission associated with an agent-performed payment. The condition for when it applies and when it is credited belongs in the requirements/business rules; the user decided that an extra explanatory note in the class diagram was unnecessary.
- Do not create a separate AgentCommission class.

### 32. Decide whether Promotion is a class

**User prompt**

> "promotion goes in which class or is it a class?"

**Assistant answer (summary)**
Model Promotion as a separate domain class rather than placing its attributes inside Biller. A biller can have multiple promotions over time, and each promotion belongs to one biller. The class includes promotionId, startDate, endDate, and status.

### 33. Keep Admin and SupportEmployee empty subclasses

**User prompt (summary)**

Asked why Admin and SupportEmployee had no attributes.

**Assistant answer and decision (summary)**

They inherit common identity and account attributes from the abstract User class. Their roles and permissions are not necessarily represented as additional attributes in this domain model. The user explicitly requested that Admin and SupportEmployee remain empty subclasses.

### 34. Refine the class diagram's package layout and spacing

**User prompts (available wording and summaries)**

> "package names still overlap"

> "theres a floating performs under auditlog"

> "no the spaces are large here"

Asked for repeated revisions to prevent package names, association labels, multiplicities, and connector lines from overlapping.

**Assistant answer and decisions (summary)**

- Adjust the PlantUML layout and spacing to improve readability.
- Reduce the visual weight of package/section borders relative to association lines where possible.
- Remove packages when their labels and borders create overlap or clutter.
- Keep Admin and SupportEmployee empty, as requested.
- Avoid excessive whitespace; use a compact but readable layout.
- Use hidden relationships only as layout hints, not as domain associations.
- The user supplied a final package-based version with nodesep 75, ranksep 90, orthogonal lines, directional associations, and hidden layout hints, and explicitly designated that version as final for upload.

### 35. Upload the final domain-level class diagram

**User request**

> "this is final upload this to github in design folder"

The user supplied the complete final PlantUML source for PayLink - Domain-Level Class Diagram.

**Assistant action**

Uploaded the supplied source to:

docs/design/class-diagram.puml

in repository janatamerhassan/paylink, branch main. The previous file was an empty placeholder and was replaced with the complete supplied diagram. The assistant fetched the file after the commit and verified that it begins with @startuml and ends with @enduml.

Commit: e71c6ae9c0cf3d92883d726794063217235d2a8d

### 36. Update the prompt log with all remaining prompts

**User prompt**

> "log all unlogged prompts on prompt-log.md"

**Assistant action**

Append the remaining unlogged prompts and concise answer/decision summaries from the recent PayLink functional-requirement and class-diagram conversations, while preserving the existing prompt-log content and avoiding duplicate entries.


---

## PayLink ER diagram design and repository update — November 23, 2026

### 37. Review and refine the ER diagram

**User prompts and decisions (summary)**

The user reviewed the PayLink ER diagram and requested these changes and clarifications:

- Keep the single `USER` table, but enforce that only `CUSTOMER` and `AGENT` accounts can own a wallet; Admin and Support Employee accounts must not own wallets.
- Correct the `TRANSACTION`–`LEDGER_ENTRY` multiplicity.
- Use the inherited `USER.user_id` for agent identity rather than introducing a separate Agent table or independent `agent_id`.
- Keep `BILL_INQUIRY` in the ER diagram.
- Keep `FEE_RULE` as a configuration table because fee values must be editable without redeploying.
- Keep `PAYMENT_STATUS_HISTORY`, `BILLER_CALLBACK`, and `PAYMENT_LIMIT` as database-specific supporting entities where needed.

**Final decisions**

- `USER` remains the shared identity table. `WALLET.user_id` is a unique FK to `USER.user_id`, with a database trigger or equivalent constraint enforcing the CUSTOMER/AGENT-only ownership rule.
- `TRANSACTION.customer_id` and `TRANSACTION.performed_by_agent_id` both reference `USER.user_id`; the latter is nullable and must identify an AGENT.
- The general relationship is `TRANSACTION ||--o{ LEDGER_ENTRY`: a transaction may have zero or more ledger entries. A transaction rejected before changing a wallet balance may have none. The business rule is that every actual wallet balance change must have a corresponding ledger entry.
- Keep `BILL_INQUIRY`, `FEE_RULE`, `PAYMENT_STATUS_HISTORY`, `BILLER_CALLBACK`, and `PAYMENT_LIMIT` in the database ER diagram; these supporting/configuration tables do not all need to appear in the domain-level class diagram.
- Ledger entries record holds, charges, top-ups, and hold releases. Wallet balances are derived from ledger entries rather than overwritten directly.

### 38. Add the ER diagram and record the prompts

**User prompt**

> "add erd to github and prompts to prompt-log"

**Assistant action**

Added the finalized PlantUML ER diagram to `docs/design/erd.puml` in `janatamerhassan/paylink` on the `main` branch, and appended this design discussion and its decisions to this prompt log.


---

## PayLink sequence diagram design and documentation — November 23, 2026

The following prompts from the recent sequence-diagram discussion were not yet recorded above. Exact wording is quoted where available; repeated requests to create the same folder are consolidated.

### 40. Design the PayLink bill-payment sequence

**User prompt**

> "design sequence diagram for pay a bill respect the class diagram"

**Assistant answer (summary)**

Drafted a bill-payment interaction involving the Customer, PayLink System, Service, Biller, Payment, Wallet, LedgerEntry, and Notification. The flow covered selecting a service, entering and validating bill details, confirming the payment, checking the wallet balance, debiting the wallet, sending the payment to the biller, and handling success or failure with a notification and receipt/failure message.

### 41. Check PlantUML compatibility and provide the complete source

**User prompts**

> "r u sure its compatiable with plantuml"

> "okay give me the full"

**Assistant answer (summary)**

Reviewed the sequence-diagram syntax and supplied a complete PlantUML version. The diagram used sequence participants, message arrows, section dividers, and `alt/else/end` fragments for invalid bill details, insufficient balance, and biller success/failure outcomes.

### 42. Convert the same sequence diagram to Mermaid

**User prompts**

> "what about give me mermaid syntax for the same sequence"

> "give me the code"

**Assistant answer (summary)**

Provided the equivalent Mermaid `sequenceDiagram` source, preserving the same participants and payment flow. The user requested the raw code separately for direct copying.

### 43. Provide the PlantUML source again

**User prompt**

> "okay give me the plantUML syntax or code of this sequence diagram"

**Assistant answer (summary)**

Provided the complete PlantUML source corresponding to the Mermaid sequence, including payment-reference generation, wallet deduction, ledger recording, biller processing, status updates, notifications, and failure handling.

### 44. Create and populate the design file in GitHub

**User prompts**

> "create file at docs/design/"

> "create file at docs/design/"

> "add the sequence diagram s the last plantUML syntax or code in the docs/design/pay bill-sequence diagram.pml"

**Assistant action (recorded in this conversation)**

The requested destination was `docs/design/pay bill-sequence diagram.pml` in the PayLink repository. The PlantUML source was subsequently present at that path on the repository's default branch. The file contains the bill-payment sequence described above.

**Design note**

The diagram represents the main success and failure paths. The class diagram also contains a `Refund` subclass of `Transaction`; the sequence could be made more explicit in a future refinement by showing creation of a Refund transaction when a payment fails, rather than showing only the wallet refund and refund ledger entry.

### 45. Standardize stakeholder names and module names across requirements

**User prompt**

> "use actor name and user name in user stories also with names of modules in the pdf so everything is consistent"

**Assistant action and decisions**

- Updated `docs/requirements.md` so all 26 user stories use consistent actor names: customer, agent, admin, support employee, and system.
- Added a `Module(s)` label to each user story, using the module names from the assignment PDF.
- Updated the stakeholder table's related-modules column to use the same PDF module names.
- Kept Reconciliation out as a separate module, consistent with the project's earlier scope decision.
- Preserved the existing requirement IDs, priorities, acceptance criteria, and refinements.

---

## PayLink PlantUML extension and refund sequence diagram — November 23, 2026

The following prompts continue the sequence-diagram work recorded above. They were made after the question about why the PlantUML code was not working as a diagram in the GitHub extension.

### 46. Troubleshoot PlantUML not rendering in the GitHub extension

**User prompt**

> "okay why the plantUML code not working on the github extension as diagram"

**Assistant answer (summary)**

Explained that GitHub itself generally displays PlantUML source files as code rather than rendering them as diagrams, and that rendering requires a compatible preview/browser extension or PlantUML rendering service. Also identified the file extension as a possible compatibility issue: some tools recognize .puml or .plantuml more reliably than .pml. Recommended using a .puml extension and opening the file with the extension's PlantUML preview command in VS Code.

### 47. Design a sequence diagram for refunding a failed payment

**User prompt**

> "design sequence diagram \"refund a failed payment\" respect the class diagram"

**Assistant answer (summary)**

Designed a failed-payment refund sequence using the Customer, conceptual PayLink System controller, Payment, Wallet, Refund, LedgerEntry, and Notification participants. The flow verifies that the original payment has failed, checks refund eligibility, creates a separate Refund transaction (which inherits from Transaction), releases the held wallet amount, records the refund movement in a LedgerEntry, updates the Refund to COMPLETED and the original Payment to REFUNDED, and notifies the customer. The ineligible path displays a refund error.

**Design clarification**

The wallet operation is a release of previously held funds, not a second debit or a new payment. The Refund participant represents the Refund domain class; the PayLink System is a conceptual controller and is not an additional domain class. Operation names in the sequence are illustrative interactions and do not imply that these methods have already been declared in the class diagram.

### 48. Convert the failed-payment refund sequence to Mermaid

**User prompt**

> "give the mermaid version"

**Assistant answer (summary)**

Provided Mermaid sequenceDiagram syntax equivalent to the PlantUML refund flow, retaining the same participants, eligibility alternative, refund transaction creation, held-funds release, ledger entry, status updates, and customer notification.

### 49. Add the PlantUML refund sequence to the GitHub repository

**User prompt**

> "Add the plantUML syntax into docs/design/ refund-sequence-diagram.puml"

**Assistant action**

Created the new file:

docs/design/refund-sequence-diagram.puml

in repository janatamerhassan/paylink on the default branch. The file contains the PlantUML sequence for confirming a failed payment and processing the refund.

Commit: 2923981e4b26c86eaedcaf40b8fa3f2886b29090

### 50. Update the prompt log with the prompts from the extension/refund discussion

**User prompt**

> "Add the prompts that after the why the plantuml not working on github any prompts after that add it to the prompt-log.md"

**Assistant action**

Append the prompts and concise answer/action summaries from the PlantUML troubleshooting and failed-payment refund sequence discussion to this file. Preserve the existing prompt history and do not duplicate earlier entries.


## CI workflow failure investigation — November 24, 2026

### 51. Investigate the failed GitHub Actions run

**User prompt**

> "Yes there's red cross."

**Assistant action and explanation**

Inspected the latest GitHub Actions run and its job logs. The checkout, Java setup, basic lint check, and Maven application build steps passed. The test step failed while starting the Spring Boot application: Hibernate could not determine the SQL dialect because the test context had no available database connection. The Docker image build did not run because the test step failed.

Inspected the test class and application configuration. The existing `@SpringBootTest` test loads the full application context, while `application.properties` expects SQL Server connection values from `DB_URL`, `DB_USERNAME`, and `DB_PASSWORD`. Recommended adding an H2 in-memory database for tests only, keeping SQL Server as the application's actual database.

### 52. Defer fixing the CI test failure and log this conversation

**User prompt**

> "Okay i understand the problem but we will leave like that right now and i want you to save all the prompts of that chat in docs/prompt-log.md"

**Assistant action**

Recorded the prompts from this CI failure investigation and the corresponding findings in this prompt log. The database/test configuration has intentionally not been changed; the failing test remains as-is for now.


---

## PayLink CI workflow setup and troubleshooting — November 24, 2026

This section records the CI workflow setup, documentation changes, initial test failure, and the selected Phase 1 fix.

### 53. Set up the CI workflow

**User prompts (summary)**

The user asked for the remaining CI workflow setup steps, then asked for all files needed for CI to be created in the GitHub repository.

**Assistant actions and decisions (summary)**

- Created the GitHub Actions workflow at `.github/workflows/ci.yml`.
- Configured it to run on:
  - Pushes to `main`.
  - Pull requests targeting `main`.
  - Manual execution through `workflow_dispatch`.
- Added a `build-and-test` job on `ubuntu-latest` that checks out the repository, sets up Temurin Java 21 with Maven dependency caching, and runs:
  `./mvnw --batch-mode --no-transfer-progress clean verify`.
- Added a `docker-build` job that depends on `build-and-test`, checks out the repository, and builds the Docker image with:
  `docker build --tag paylink:ci .`
- Added a 15-minute timeout to both jobs, read-only repository-content permissions, and concurrency cancellation for superseded runs.
- No GitHub Actions secrets are required for this workflow because it does not publish an image, deploy the application, or connect to a production service.
- The Docker build runs only if Maven verification succeeds.

Workflow file: `.github/workflows/ci.yml`.

### 54. Correct the README's Spring Boot version

**User prompt**

> "yes correct the readme"

This followed the observation that `pom.xml` specifies Spring Boot 4.2.0 while the README still described Spring Boot 3.x.

**Assistant action**

Updated `README.md` so its Spring Boot version description matches the project's `pom.xml` (Spring Boot 4.2.0). The CI documentation was also included in the README.

### 55. Test the workflow and investigate the red failure

**User prompts (summary)**

The user asked for the next steps to test the workflow and reported that the GitHub Actions run showed a red cross.

**Assistant investigation (summary)**

- Reviewed the workflow and its run output.
- The Maven test phase failed while loading the Spring Boot test application context.
- The test used `@SpringBootTest`, which attempted to initialize the application's JPA/database infrastructure.
- The application's datasource configuration expects `DB_URL`, `DB_USERNAME`, and `DB_PASSWORD`; the CI job did not start or connect to SQL Server.
- Hibernate consequently could not obtain JDBC metadata to determine the SQL dialect.
- This was a test-configuration/database dependency issue, not evidence that the Docker image build itself had failed. The Docker job was skipped because it depends on the successful Maven job.

### 56. Choose a database-independent test for the current Phase 1 CI skeleton

**User decision**

> "okay proceed with option 1"

The user selected the database-independent test approach for now and deferred SQL Server-backed integration testing to Phase 2.

**Assistant action**

Updated `src/test/java/com/paylink/PaylinkApplicationTests.java` on `main` so the Spring Boot context test excludes the JDBC datasource, Hibernate JPA, and JPA repository auto-configurations:

```java
package com.paylink;

import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

@SpringBootTest(properties = {
        "spring.autoconfigure.exclude="
                + "org.springframework.boot.jdbc.autoconfigure.DataSourceAutoConfiguration,"
                + "org.springframework.boot.hibernate.autoconfigure.HibernateJpaAutoConfiguration,"
                + "org.springframework.boot.data.jpa.autoconfigure.DataJpaRepositoriesAutoConfiguration"
})
class PaylinkApplicationTests {

    @Test
    void contextLoads() {
    }

}
```

This keeps the current smoke test independent of a running SQL Server instance. It verifies that the application context can start with those database-related auto-configurations excluded; it does **not** test database connectivity, JPA mappings, repositories, or API/database integration.

### 57. Next verification steps and deferred Phase 2 work

**Assistant instructions given to the user**

1. Pull the latest GitHub changes into the local project:
   `cd ~/Downloads/paylink && git pull origin main`
2. Run the test locally:
   `./mvnw test`
3. Check the new GitHub Actions run at the repository's Actions page.
4. If the local test fails, share the complete error output before making further changes.

**Current status at the time of this log entry**

- The updated test file was committed to `main`.
- The new workflow run triggered by that commit had not yet been confirmed as successful.
- The user still needs to pull the commit and run the local test, then verify the GitHub Actions result.
- For Phase 2, add proper unit tests and SQL Server-backed integration tests for the API/database, including the required hard-case tests. The current database-independent context smoke test is only a temporary Phase 1 CI skeleton check; it is not a substitute for those tests.

## Required examples: correcting an initially incorrect AI answer

The two examples below are based on the team's recorded decisions in the **Questions, ambiguities, and decisions** table in `docs/requirements.md`. The improved prompts are reconstructed from the user's recorded corrections; they are not presented as verbatim quotations unless the original wording is available.

### Example 1 — Removing refunds for completed payments

**Initial AI mistake**

The initial refinement treated FR-27 as a valid feature for requesting a refund of a completed payment. This was inconsistent with the payment lifecycle, which defines Completed as a final state.

**Improved user prompt**

> "Remove FR-27. A completed payment is a final state and cannot transition to Refunded. Keep the distinction between releasing funds held for a failed payment and refunding a completed payment."

**Corrected result / decision**

- Remove FR-27 from the refined requirements.
- Completed remains a final state; no customer-requested refund of a completed payment is supported.
- Refunded is used only after a payment has Failed and its held funds are released to the customer's available wallet balance.
- Unknown payments keep their funds held until the biller's outcome is confirmed.

**Why the prompt was better**

It identified the exact requirement to remove and stated the lifecycle rule that the refinement had to preserve. It also clarified what Refunded means, preventing the failed-payment fund release from being confused with a refund of a completed payment.

### Example 2 — Limiting notification retries to SMS and email

**Initial AI mistake**

The initial AI interpretation extended the three-retry rule to push notifications. The assignment brief specifies retries for SMS or email; it does not define a retry policy for push notifications.

**Improved user prompt**

> "Write the acceptance criteria in the Given/When/Then format, remove any assumption or extension on the push notification requirement, and remove FR-27."

**Corrected result / decision**

- Retry failed SMS and email notifications up to three times, then mark them undelivered.
- Send push notifications for completed and failed payment outcomes.
- Do not add a push-notification retry policy because it is not specified in the brief.

**Why the prompt was better**

It explicitly restricted the requirements to what the brief states and identified the unsupported extension to remove. It also requested the required Given/When/Then acceptance-criteria format, making the resulting requirements easier to verify.

### Additional examples based on explicit user decisions

The examples below are limited to cases where the user explicitly corrected the proposed requirements/design or made a clear decision that changed the deliverable. Routine requests, implementation instructions, troubleshooting steps, and tasks that did not record a substantive decision have been excluded.

### Example 3 — Preserve refined requirements while aligning actor names

**Initial issue**

The proposed update risked replacing the refined requirements and use cases with the versions from the assignment PDF, although the requested change was only to align actor names.

**User correction**

> "only change the actor names to follow the pdf but the requirements and use cases remains from the refined not from the pdf"

**Decision and corrected result**

Use the actor names from the PDF, but retain the team's refined requirements and use cases.

**Improvement**

The scope of the change was explicit, preventing previously agreed refinements from being overwritten.

### Example 4 — Remove Reconciliation as a separate module, but retain it in Unknown-payment handling

**Initial issue**

Reconciliation had been represented as a standalone module with its own user stories, Operations User actor, and diagram.

**User decisions**

> "remove the reconcilation module with its user stories including the operations user actor and its diagram"

> "remove it as a seperate module but leave it as a step for unknow payments"

**Decision and corrected result**

Remove the standalone Reconciliation module, its user stories, Operations User actor, and separate diagram. Keep settlement-file reconciliation as an internal step when resolving Unknown payments.

**Improvement**

The design retained the required Unknown-payment resolution behavior without treating Reconciliation as a separate system module.

### Example 5 — Make FR-15 a system-oriented user story

**Initial issue**

FR-15 described the system's ability to support different biller formats, which did not represent a customer goal.

**User correction**

> "FR-15: it says the system should support different biller formats it doesnt relate to the customer as a user story so modify it in requirements.md to match the pdf"

**Decision and corrected result**

Rewrite FR-15 from the system's perspective to describe PayLink integrating with multiple billers using their respective formats and protocols. Retain the requirement's acceptance criteria and priority.

**Improvement**

The story now reflects the system-level responsibility instead of assigning it an unsuitable customer perspective.

### Example 6 — Do not create an External Biller user story

**Initial question and decision**

> "from the pdf, do i need to write external biller user story?"

The user clarified the intended distinction:

> "no user stories for external biller but have it as a use case diagram right"

**Decision and corrected result**

Do not create a separate user story for External Biller. Keep External Biller as an actor in the use-case diagram.

**Improvement**

The deliverables distinguish between an actor in a use-case diagram and a stakeholder for whom a user story is written.

### Example 7 — Apply the user's explicit ER-diagram decisions

**Initial issue**

The ER diagram needed corrections to reflect the user's chosen data model and business constraints.

**User decisions (recorded from the ER-diagram review)**

- Keep one shared USER table; do not add a separate Agent table.
- Only Customer and Agent accounts may own wallets; Admin and Support Employee accounts may not.
- Use USER.user_id for agent identity.
- Keep BILL_INQUIRY and FEE_RULE in the ER diagram.
- Keep PAYMENT_STATUS_HISTORY, BILLER_CALLBACK, and PAYMENT_LIMIT as supporting database entities.
- Correct the Transaction–LedgerEntry multiplicity: a transaction may have zero or more ledger entries, while every actual wallet-balance change must have a ledger entry.

**Decision and corrected result**

The ER diagram was updated to reflect these choices, including the Customer/Agent-only wallet ownership rule and the shared USER identity.

**Improvement**

The ER model now records the user's explicit decisions about identity, wallet ownership, ledger movements, and supporting entities rather than introducing a separate Agent entity or omitting selected database entities.

### Example 8 — Define NFR-2 using successfully completed payments

**Initial ambiguity**

The target of 100 payments per second could have been interpreted as incoming payment requests rather than completed payments.

**User decision (recorded from the NFR-2 clarification)**

The user specified that the performance target should measure successfully completed payments, not merely incoming requests, and that mock billers should be used for controlled testing.

**Decision and corrected result**

The target is 100 successfully completed payments per second for 60 consecutive seconds. A payment counts only when the biller confirms success and PayLink moves it to Completed. Mock billers provide controlled, repeatable responses.

**Improvement**

The NFR measures completed business outcomes, making the performance target unambiguous and testable.



---

## Final requirements review — November 25, 2026

The following entries record the user's final review decisions before exporting `docs/requirements.md`. Prompts are summarized where the full original wording was not retained.

### 59. Clarify the customer-facing status of Unknown payments

**User prompt (summary)**

Clarify what the customer should see when a payment is internally in the Unknown state and is still pending or processing.

**User decision and resulting requirement**

- Keep Unknown as an internal payment state.
- While the outcome is uncertain, display **Pending** or **Processing** to the customer.
- Do not display the payment as Failed or Rejected until that outcome is confirmed.
- Keep the held funds reserved until the outcome is confirmed.

**Where recorded**

Updated the customer-facing payment-status acceptance criterion and the Business Rules, Resolved Decisions Summary, and Decision Register in `docs/requirements.md`. This clarification supersedes the earlier wording that could have displayed Failed or Rejected while the outcome was still unknown.

### 60. Include the failure reason in failure notifications

**User prompt (summary)**

Require the failure notification to include the reason for the failed payment.

**User decision and resulting requirement**

A failure notification must include the failure reason whenever that reason is available.

**Where recorded**

Added this condition to the notification acceptance criteria for FR-22 and the relevant business-rule summaries in `docs/requirements.md`.

### 61. Make notification delivery independent of payment processing

**User prompt (summary)**

Add an explicit rule describing the effect of a notification delivery failure on the payment.

**User decision and resulting requirement**

A notification delivery failure:
- Does not change the payment outcome.
- Does not reverse a successful payment.
- Does not prevent payment processing from completing.

**Where recorded**

Added the rule to the Business Rules, Resolved Decisions Summary, and Decision Register in `docs/requirements.md`.

### 62. Flag settlement discrepancies for investigation

**User prompt (summary)**

Decide whether a mismatch between the biller's settlement data and PayLink's recorded payment state should be flagged for investigation rather than automatically changing the payment state.

**User decision and resulting requirement**

Flag the discrepancy in the reconciliation report for support investigation. Do not automatically change the recorded payment state.

This applies when settlement data conflicts with an already recorded payment state. It is distinct from using settlement data to resolve a genuinely Unknown payment after the required re-query attempts.

**Where recorded**

Added a settlement-discrepancy acceptance scenario to FR-13 and documented the decision in the Business Rules, Resolved Decisions Summary, and Decision Register in `docs/requirements.md`.

### 63. Replace the vague FR-19 velocity wording with the exact business rule

**User prompt (summary)**

Replace the vague phrase "too many payments" with the precise velocity rule stated in the assignment PDF.

**User decision and resulting requirement**

More than **five payments within 60 seconds from one account** triggers a **10-minute block**. Keep FR-19 at **Should** priority, as specified in the brief. The requirement describes payments, not an independently invented threshold for failed or rejected attempts.

**Where recorded**

Updated the FR-19 title, user story, and acceptance criteria in `docs/requirements.md`, while preserving its Should priority.

---

## Consolidated project decisions — November 25, 2026

## Resolved Decisions Summary and Decision Register

The following sections have been moved from `docs/requirements.md` to keep the requirements document focused on requirements. They preserve the team's agreed decisions and the rationale behind them.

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
| **6. Are all payment-state transitions allowed, and can a final state change later?** | Only the payment-state transitions specified in the assignment brief are allowed, with the team's clarification that Completed, Rejected, and Refunded are final. Unknown can become Completed or Failed only after the biller's outcome is confirmed. |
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
| **30. Which module names should be used across the stakeholder table and user stories?** The project document and the refined requirements need consistent terminology. | Use the module names specified in the assignment brief consistently: Accounts and Wallet, Biller Catalog, Payment Processing, Biller Integration, Fees and Commissions, Notifications, Fraud Checks (extra), and Reconciliation (extra). The current project-scope decision about treating reconciliation internally is recorded above; it does not change the PDF's official module name. |
| **31. What should customers see while a payment is internally Unknown?** The brief's hard case says the customer is told that the payment is being processed. | Display Pending or Processing while the outcome is uncertain. Do not display Failed or Rejected until that outcome is confirmed. |
| **32. What happens if a notification cannot be delivered?** The brief's hard case requires the payment to complete even when the SMS provider is down. | Notification delivery failure does not change the payment outcome, reverse a successful payment, or prevent payment processing from completing. A failure notification includes the failure reason when available. |
| **33. What happens when settlement data conflicts with PayLink's recorded payment state?** The brief's settlement hard case requires a difference to be reported for support review. | Flag the discrepancy in the reconciliation report for support investigation. Do not automatically change the recorded payment state. |
| **34. What is the exact velocity-rule threshold?** The phrase "too many payments" is not measurable. | More than five payments within 60 seconds from one account triggers a 10-minute block. The requirement retains Should priority, matching the fixed business rule in the assignment brief. |

The decisions in this table reflect the team's agreed refinements as of this version of the requirements document. Any later change to a decision must also be reflected in the affected user stories, acceptance criteria, diagrams, and prompt log so that the project artifacts remain consistent.
