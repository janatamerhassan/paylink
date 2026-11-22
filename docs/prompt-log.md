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
