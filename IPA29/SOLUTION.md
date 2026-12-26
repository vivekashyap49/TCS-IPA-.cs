# IPA29 — Calculate Interest

**Original question:** [Question_Calculate_Interest.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA29/Question_Calculate_Interest.txt)  
**Original Java implementation:** [Calculate_Interest.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA29/Calculate_Interest.java)  
**C# implementation:** [Calculate_Interest.cs](Calculate_Interest.cs)

## 1. Problem summary

Create an `Account` class with:

| Attribute | Type | Meaning |
|---|---|---|
| `id` | `int` | Account identifier |
| `balance` | `double` | Account balance |
| `interestRate` | `double` | Interest rate |
 
Read the account ID, balance, interest rate and number of years. Call `calculateInterest()` and print the result to exactly three decimal places.

## 2. Important inconsistency in the source question

The wording says “Find total interest of an amount” and supplies a formula whose formatting is ambiguous. However, the original Java implementation explicitly calculates:

```text
result = interestRate + (interestRate / 100) * years
```

It does **not** use the account balance.

This rewrite preserves the original Java program's executable behaviour to remain compatible with the source solution and its regression case. Do not silently replace it with simple interest on the balance.

If the intended task is actually to calculate simple interest in currency, the usual formula would be:

```text
simpleInterest = balance * interestRate * years / 100
```

That is a different requirement and produces a different answer. The question author needs to clarify which formula the assessment expects.

## 3. Method contract

```csharp
public static double calculateInterest(Account account, int years)
```

1. Read the account's interest rate.
2. Calculate `(rate / 100.0) * years`.
3. Add that increase to the original rate.
4. Return the result as a double.

The method throws an argument-null exception if the Account reference itself is null.

## 4. Regression example

Input:

```text
1
10000
5
2
```

- Account ID = 1
- Balance = 10000
- Interest rate = 5
- Years = 2

Calculation:

```text
percentageIncrease = (5 / 100) * 2 = 0.1
result = 5 + 0.1 = 5.1
```

Expected output:

```text
5.100
```

## 5. Output formatting

The Java source uses `System.out.format("%.3f", interest)`. C# uses:

```csharp
result.ToString("F3", CultureInfo.InvariantCulture)
```

This ensures exactly three digits after the decimal point and a period as the decimal separator, independent of the machine's regional settings.

## 6. Complexity analysis

| Measure | Complexity |
|---|---:|
| Time | O(1) |
| Extra space | O(1) |

Only a fixed number of arithmetic operations are performed.

## 7. C# concepts used

- Classes, private fields and parameterized constructors.
- Getters and setters.
- Object creation and method calls.
- Floating-point arithmetic.
- Null argument validation.
- Parsing numeric input with invariant culture.
- Fixed-point formatting with `F3`.

## 8. Common mistakes

1. Using integer division instead of `100.0`.
2. Accidentally changing the Java formula to simple interest on balance.
3. Printing fewer or more than three decimal places.
4. Using culture-dependent decimal separators.
5. Confusing the interest rate with the currency interest amount.
6. Assuming the balance must be used even though the original Java method does not use it.
