# IPA41 — Bank Accounts

**Original question:** [IPA41.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA41/IPA41.txt)  
**Original Java implementation:** [IPA41.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA41/IPA41.java)  
**C# implementation:** [IPA41.cs](IPA41.cs)

## 1. Problem summary

Create a `BankAccount` class with these private attributes:

| Attribute | Type | Meaning |
|---|---|---|
| `accountNumber` | `int` | Unique account number |
| `accountHolderName` | `string` | Account holder's name |
| `balance` | `double` | Current account balance |

Implement two static methods:

```csharp
public static double Withdraw(BankAccount[] accounts, int accountNumber)

public static double Deposit(BankAccount[] accounts, int accountNumber)
```

The requested transaction amount is read from the next input line inside the respective method, as required by the original Java method signatures.

- `Withdraw` deducts the requested amount and returns the updated balance.
- `Deposit` adds the requested amount and returns the updated balance.

The main method reads three accounts, then the withdrawal account number and amount, followed by the deposit account number and amount.

## 2. Important inconsistencies in the supplied Java question

There are three issues to be aware of.

### A. Withdrawal failure return values

The prose says that withdrawal returns `-1` for both a missing account and insufficient balance. But the Java method and main method distinguish the cases:

| Situation | Return value | Printed message |
|---|---:|---|
| Account not found | -2 | Sorry - Account not found |
| Insufficient balance | -1 | Sorry - Insufficient balance |
| Successful withdrawal | Updated balance | Updated balance |

This implementation follows the executable Java method and its main-method checks, because otherwise the two error messages cannot be distinguished.

### B. The original Java code does not update the stored balance

The Java method calculates `balance - amount` and returns it, but does not call the account setter. The deposit method has the same problem: it calculates the new balance but does not store it.

The written requirement explicitly says to deduct and add amounts to the account balance. This C# implementation updates the actual `BankAccount` object using its setter. Therefore, a later transaction on the same account sees the updated balance.

### C. A zero balance is a valid successful withdrawal

The prose says to print a returned balance greater than or equal to zero. The Java main method checks only `ans1 > 0`, which accidentally suppresses a successful withdrawal that leaves exactly zero.

This implementation uses `withdrawalResult >= 0`, so a full withdrawal prints `0.0`.

## 3. Method 1 — Withdraw

### Logic

1. Read the withdrawal amount from the next input line.
2. Check the account array.
3. Search for the requested account number.
4. If no account matches, return `-2`.
5. If the current balance is less than the withdrawal amount, return `-1`.
6. Otherwise, calculate the updated balance.
7. Store the updated balance in the matching account.
8. Return the updated balance.

**Time complexity:** O(n)  
**Extra space:** O(1)

The first matching account is used if duplicate account numbers are present.

## 4. Method 2 — Deposit

### Logic

1. Read the deposit amount from the next input line.
2. Search for the requested account number.
3. If no account matches, return `-1`.
4. Otherwise, add the deposit amount to the existing balance.
5. Store the new balance in the account.
6. Return the updated balance.

**Time complexity:** O(n)  
**Extra space:** O(1)

## 5. Input handling correction

The original Java methods read a transaction amount only after finding the account. If an account is missing, its amount remains unread and the next input operation can mistake that amount for the next account number.

The C# implementation consumes each transaction amount before searching. This keeps the fixed input sequence aligned even when an account number is not found:

```text
withdrawal account number
withdrawal amount
deposit account number
deposit amount
```

The public method signatures remain the same as the question: account array and account number.

## 6. Original sample — dry run

Input accounts:

| Account | Holder | Initial balance |
|---:|---|---:|
| 1001 | Alice | 5,000.0 |
| 1002 | Bob | 10,000.0 |
| 1003 | Charlie | 15,000.0 |

Withdrawal: account 1002, amount 5,000.0.

- Bob's initial balance is 10,000.0.
- 10,000.0 is sufficient.
- Updated balance = 10,000.0 - 5,000.0 = 5,000.0.
- The account object is updated and `5000.0` is returned.

Deposit: account 1001, amount 10,000.0.

- Alice's initial balance is 5,000.0.
- Updated balance = 5,000.0 + 10,000.0 = 15,000.0.
- The account object is updated and `15000.0` is returned.

Expected output:

```text
5000.0
15000.0
```

## 7. Edge cases covered

| Scenario | Expected behaviour |
|---|---|
| Successful withdrawal | Deduct amount and print updated balance |
| Insufficient balance | Print insufficient-balance message |
| Missing withdrawal account | Print account-not-found message |
| Withdrawal leaves exactly zero | Print `0.0` |
| Successful deposit | Add amount and print updated balance |
| Missing deposit account | Print account-not-found message |
| Withdrawal followed by deposit on same account | Deposit uses the already-updated balance |
| Decimal transaction amounts | Preserve decimal values |
| Missing account followed by another transaction | Input remains correctly aligned |

## 8. Common mistakes

1. Returning the original balance instead of the updated balance.
2. Calculating a new balance without storing it in the account object.
3. Confusing the `-1` insufficient-balance result with the `-2` missing-account result.
4. Using `> 0` instead of `>= 0` for a successful withdrawal.
5. Failing to consume a transaction amount when the account does not exist.
6. Creating multiple readers over the same standard input stream.
7. Using integer types for transaction amounts.
8. Printing a whole-number double without the decimal place expected by the sample.

## 9. C# concepts used

- Classes, private fields and parameterized constructors.
- Getter and setter methods.
- Arrays of objects.
- `foreach` loops.
- Updating object state through setters.
- Returning `double` values and sentinel values.
- Reading input line by line.
- Parsing and formatting doubles with invariant culture.
- Linear search.

## 10. Verification

The regression suite contains the original sample and dedicated cases for insufficient funds, zero remaining balance, missing withdrawal account, missing deposit account, sequential transactions on the same account, and decimal amounts. The solution is marked verified only after the .NET 8 build and every dedicated IPA41 scenario pass.
