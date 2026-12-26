# IPA45 — Employee Yearly Salary and Progressive Tax

**Original question:** [Question.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA45/Question.txt)  
**Original Java implementation:** [Solution.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA45/Solution.java)  
**C# implementation:** [Solution.cs](Solution.cs)

## 1. Problem summary

Create an `Employee` class with the following attributes:

| Attribute | Type | Meaning |
|---|---|---|
| `name` | `string` | Employee name |
| `age` | `int` | Employee age |
| `salary` | `double` | Monthly salary |

The constructor must accept the attributes in the order shown above. Provide getters and setters.

Implement two static methods in `Solution`:

```csharp
public static double calculateYearlySalary(Employee emp)
public static double calculateTax(Employee emp)
```

The salary entered in the input is monthly salary. Yearly salary is monthly salary multiplied by 12.

## 2. Progressive tax slabs

Tax is calculated on annual salary, not monthly salary.

| Annual salary portion | Tax rate |
|---|---:|
| First 50,000 | 10% |
| Next 50,000 (50,001–100,000) | 20% |
| Amount above 100,000 | 30% |

This is a progressive tax calculation. A higher slab rate applies only to the portion of annual salary inside that slab; it does not apply to the entire salary.

For annual salary (Y):

[
T(Y)=
egin{cases}
0.10Y, & 0 < Y \leq 50{,}000 \\
5{,}000+0.20(Y-50{,}000), & 50{,}000 < Y \leq 100{,}000 \\
15{,}000+0.30(Y-100{,}000), & Y>100{,}000
end{cases}
]

## 3. Method 1 — calculateYearlySalary

1. Check whether the Employee reference is null.
2. Read the employee's monthly salary.
3. If the monthly salary is zero or negative, return 0.
4. Otherwise multiply the monthly salary by 12.
5. Return the yearly salary.

**Time complexity:** O(1)  
**Extra space:** O(1)

The age is stored as an Employee attribute but is not used in the supplied tax rules.

## 4. Method 2 — calculateTax

1. Calculate annual salary by calling `calculateYearlySalary`.
2. If annual salary is zero, return 0.
3. For annual salary up to 50,000, calculate 10% of the full annual salary.
4. For annual salary between 50,000 and 100,000, calculate 10% of the first 50,000 plus 20% of the excess.
5. For annual salary above 100,000, calculate 10% of the first 50,000, 20% of the next 50,000, and 30% of the remaining amount.
6. Return the total tax.

**Time complexity:** O(1)  
**Extra space:** O(1)

## 5. Original sample — dry run

Input:

```text
John
30
55000.0
```

- Monthly salary = 55,000
- Yearly salary = 55,000 × 12 = 660,000

Tax calculation:

| Portion | Calculation | Tax |
|---|---:|---:|
| First 50,000 | 50,000 × 10% | 5,000 |
| Next 50,000 | 50,000 × 20% | 10,000 |
| Remaining 560,000 | 560,000 × 30% | 168,000 |
| **Total** | | **183,000** |

Expected output:

```text
Yearly salary of John: 660000.0
Tax to be paid by John: 183000.0
```

## 6. Important correction to the original Java main method

The supplied Java program prints results only when both yearly salary and tax are non-zero:

```java
if (yearlySalary != 0 && tax != 0)
```

That condition suppresses output for a zero or negative monthly salary. However, the written question says the main method should print the values returned by both methods.

This C# implementation follows the written requirement and always prints both results. A zero or negative monthly salary therefore produces yearly salary `0.0` and tax `0.0`.

## 7. Edge cases

| Scenario | Monthly salary | Yearly salary | Tax |
|---|---:|---:|---:|
| Zero salary | 0 | 0 | 0 |
| Negative salary | -1,000 | 0 | 0 |
| First slab | 4,000 | 48,000 | 4,800 |
| Second slab | 5,000 | 60,000 | 7,000 |
| Third slab | 10,000 | 120,000 | 21,000 |
| Original sample | 55,000 | 660,000 | 183,000 |

## 8. Common mistakes

1. Treating the input salary as yearly salary when it is monthly salary.
2. Forgetting to multiply monthly salary by 12.
3. Applying 20% or 30% to the entire salary instead of only the relevant slab portion.
4. Calculating tax using monthly salary rather than annual salary.
5. Forgetting the base tax from the lower slabs.
6. Printing nothing when tax is zero, despite the written output requirement.
7. Using integer types for salary and tax.
8. Using culture-dependent number parsing or formatting.

## 9. C# concepts used

- Classes and encapsulation.
- Private fields.
- Parameterized constructors.
- Getter and setter methods.
- Static methods.
- Calling one static method from another.
- Conditional statements.
- Parsing and formatting `double` values with invariant culture.

## 10. Verification

Six dedicated regression scenarios cover the original sample, all three progressive-tax regions, zero salary and negative salary. The solution is marked verified only after the .NET 8 build and all dedicated IPA45 scenarios pass.
