@startuml
title PayLink - Pay a Bill Sequence Diagram

autonumber

actor Customer
participant "PayLink System" as System
participant Service
participant Biller
participant Payment
participant Wallet
participant LedgerEntry
participant Notification

== Select Bill ==

Customer -> System: selectService(serviceId)
System -> Service: getServiceDetails()
Service --> System: serviceDetails
System --> Customer: displayRequiredFields()

== Enter and Validate Bill Information ==

Customer -> System: submitBillDetails(billDetails)
System -> Service: validateBillDetails(billDetails)

alt Invalid bill details
    Service --> System: validationFailed
    System --> Customer: displayValidationError()

else Valid bill details
    Service --> System: validationSuccessful
    System -> Biller: verifyBillDetails(billDetails)
    Biller --> System: billDetailsConfirmed
    System --> Customer: displayBillAmount()

    == Calculate Payment ==

    System -> System: calculateServiceFee()
    System -> System: calculateTotalAmount()
    System --> Customer: displayPaymentSummary(billAmount, serviceFee, totalAmount)

    == Confirm Payment ==

    Customer -> System: confirmPayment()
    System -> Wallet: checkAvailableBalance(totalAmount)
    Wallet --> System: availableBalance

    alt Insufficient balance
        System --> Customer: displayInsufficientBalance()

    else Sufficient balance

        System -> Payment: createPayment(paymentDetails)
        Payment --> System: paymentCreated(PENDING)

        System -> Payment: generatePaymentReference()
        Payment --> System: paymentReference

        System -> Wallet: deductAmount(totalAmount)
        Wallet -> LedgerEntry: createDebitEntry(totalAmount)
        LedgerEntry --> Wallet: debitEntryRecorded

        System -> Biller: processBillPayment(paymentReference, billAmount)

        alt Bill payment successful
            Biller --> System: paymentSuccessful
            System -> Payment: updateStatus(SUCCESS)

            System -> Notification: createNotification()
            Notification --> Customer: sendSuccessNotification()

            System --> Customer: displayPaymentReceipt()

        else Bill payment failed
            Biller --> System: paymentFailed

            System -> Wallet: refundAmount(totalAmount)
            Wallet -> LedgerEntry: createRefundEntry(totalAmount)
            LedgerEntry --> Wallet: refundEntryRecorded

            System -> Payment: updateStatus(FAILED)

            System -> Notification: createNotification()
            Notification --> Customer: sendFailureNotification()

            System --> Customer: displayPaymentFailure()
        end
    end
end

@enduml
