# IPA50 — Bank Account Fund Transfer

**Original question:** [Question.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA50/Question.txt)  
**Original Java implementation:** [Answer.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA50/Answer.java)  
**C# implementation:** [Answer.cs](Answer.cs)

## 1. Problem summary

Implement three domain classes and one utility operation:

- `BankAccount`: account number, account-holder name and balance.
- `Transaction`: transaction code, transferred amount and timestamp.
- `InsufficientBalanceException`: a custom exception for an insufficient source balance.
- `BankUtils.transferFunds`: validates and performs the transfer, then returns a Transaction.

The main method reads two accounts, the transfer amount and transaction code. It prints balances before the transfer, then prints the updated balances and transaction details after a successful transfer.

## 2. Transfer rules

A transfer is valid only when:

1. Both account references are non-null.
2. The transaction code is not blank.
3. The transfer amount is finite and greater than zero.
4. The source account has at least the requested amount.

The source account is allowed to transfer its entire balance. Therefore, insufficient balance means:

[
\text{source balance} < \text{transfer amount}
]

If the source balance is insufficient, throw `InsufficientBalanceException` before changing either account.

## 3. Method — BankUtils.transferFunds

1. Validate the source and destination account references.
2. Validate the transaction code and positive finite amount.
3. Compare the source balance with the transfer amount.
4. Throw `InsufficientBalanceException` if the source balance is smaller.
5. Subtract the amount from the source account.
6. Add the amount to the destination account.
7. Generate a timestamp in `yyyy-MM-dd HH:mm:ss` format.
8. Return a `Transaction` containing the transaction code, amount and timestamp.

**Time complexity:** O(1)  
**Extra space:** O(1)

Both balances are changed only after every validation succeeds. The method accepts an exact-balance transfer; it does not incorrectly reject a transfer that leaves the source account at zero.

## 4. Original sample — dry run

Initial accounts:

| Account | Holder | Balance |
|---|---|---:|
| 1 | John | 5,000.0 |
| 2 | Jane | 10,000.0 |

Transfer amount: 2,000.0  
Transaction code: `T0001`

- Source balance after transfer = 5,000 − 2,000 = 3,000.
- Destination balance after transfer = 10,000 + 2,000 = 12,000.
- A Transaction object is returned with code `T0001`, amount 2,000.0 and the current timestamp.

Stable output:

```text
Before Transfer:
Account 1: John - 12345 - 5000.0
Account 2: Jane - 67890 - 10000.0

After Transfer:
Account 1: John - 12345 - 3000.0
Account 2: Jane - 67890 - 12000.0

Transaction Details:
Transaction Code: T0001
Amount Transferred: 2000.0
Timestamp: <current local timestamp>
```

The timestamp is intentionally dynamic; regression tests check the timestamp label and stable transaction fields rather than a fixed date.

## 5. Insufficient balance

If the source balance is 5,000 and the requested transfer is 6,000:

- The method throws `InsufficientBalanceException`.
- Neither account balance is changed.
- No Transaction object is returned.
- Main prints `Insufficient Balance in Account 1`.

## 6. Important correction to the Java implementation

The supplied Java method checks whether source balance is strictly greater than the transfer amount. This rejects an exact-balance transfer.

The written requirement says to throw only when the source account has insufficient balance. An account with exactly the transfer amount has sufficient funds, so this C# solution uses:

```csharp
if (fromAccount.getBalance() < amount)
```

The Java sample implementation also calculates new balances without updating the BankAccount objects. This C# method updates both account objects, which is necessary for the transfer operation to have an actual state change.

## 7. Edge cases

| Scenario | Expected behaviour |
|---|---|
| Source balance greater than amount | Transfer succeeds |
| Source balance exactly equals amount | Transfer succeeds; source becomes 0 |
| Source balance less than amount | Throw custom exception; no balances change |
| Zero or negative amount | Reject with argument exception |
| NaN or infinite amount | Reject with argument exception |
| Null account reference | Reject with argument exception |
| Decimal amount | Preserve decimal precision in the double value |
| Blank transaction code | Reject with argument exception |

## 8. C# concepts used

- Encapsulation with private fields and getters/setters.
- Static utility methods.
- Custom exception classes and exception handling.
- Object mutation through method calls.
- Date/time formatting with invariant culture.
- Invariant-culture numeric parsing and formatting.

## 9. Verification

Five regression scenarios cover the original transfer, insufficient funds, exact-balance transfer, decimal transfer and invalid negative amount. The solution is marked verified only after the .NET 8 build and all dedicated IPA50 scenarios pass.
