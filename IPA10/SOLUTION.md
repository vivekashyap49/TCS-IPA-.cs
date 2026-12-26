# IPA10 — Employee Transport Management

**Original question:** [IPA10/IPA10.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA10/IPA10.txt)  
**C# implementation:** [IPA10.cs](IPA10.cs)

## 1. Problem summary

Create an `Employee` class with these private attributes:

| Attribute | Type | Meaning |
|---|---|---|
| `employeeId` | `int` | Employee identifier |
| `name` | `string` | Employee name |
| `branch` | `string` | Employee's branch |
| `rating` | `double` | Employee rating |
| `companyTransport` | `bool` | Whether the employee uses company transport |

Provide a parameterized constructor and public getters/setters. The C# implementation uses properties with `get` and `set`.

The program reads four employees and a branch name, then performs two independent operations:

1. Count employees who use company transport in the requested branch.
2. Find the second-highest-rated employee among employees who do **not** use company transport.

## 2. Important source-code correction

The written question says **all searches must be case-sensitive**, but the original Java implementation uses `equalsIgnoreCase()` for the branch comparison. These instructions conflict.

This C# solution follows the explicit question note and uses:

```csharp
string.Equals(employee.Branch, branch, StringComparison.Ordinal)
```

Therefore, `IT` and `it` are different branch values. Do not replace this comparison with `OrdinalIgnoreCase`.

The Java implementation first creates and sorts an array of employees who do not use company transport. The C# solution does not need to sort the array: it identifies the highest and second-highest eligible employees in one traversal.

## 3. Method 1 — count employees using company transport

Method signature:

```csharp
public static int findCountOfEmployeesUsingCompTransport(
    Employee[] employees,
    string branch)
```

### Conditions to count an employee

An employee is counted only when both conditions are true:

1. The employee's branch exactly matches the supplied branch (case-sensitive).
2. `CompanyTransport` is `true`.

### Logic

1. Return zero if the array is null or the branch is null/empty.
2. Initialize `count = 0`.
3. Traverse every employee.
4. Skip null entries.
5. Check the branch using `StringComparison.Ordinal`.
6. Also check that the employee uses company transport.
7. Increment the count only when both conditions match.
8. Return the count.

### Dry run

Using the supplied sample and requested branch `IT`:

| ID | Name | Branch | Transport | Counted? |
|---:|---|---|---|---|
| 1001 | Ashwa | IT | true | Yes |
| 1002 | Preeti | IT | true | Yes |
| 1003 | Uma | Admin | false | No |
| 1004 | Akash | Hardware | false | No |

Count = 2.

Output:

```text
2
```

If the branch is `it` (lowercase), no employee in the sample matches that exact branch. The method returns zero and the main method prints:

```text
No such Employees
```

## 4. Method 2 — find the second-highest rating without company transport

Method signature:

```csharp
public static Employee findEmployeeWithSecondHighestRating(
    Employee[] employees)
```

### Eligibility rule

Only employees whose `CompanyTransport` value is `false` participate in this ranking. Employees using company transport must be ignored, even if their ratings are higher.

### One-pass approach

Maintain two references:

- `highest`: highest-rated eligible employee seen so far.
- `secondHighest`: second-highest eligible employee seen so far.

For every employee:

1. Skip null employees.
2. Skip employees using company transport.
3. If no highest employee exists, or the current rating is greater than the highest rating:
   - Move the previous highest employee into `secondHighest`.
   - Make the current employee the new `highest`.
4. Otherwise, if no second-highest employee exists, or the current rating is greater than the second-highest rating, update `secondHighest`.
5. Return `secondHighest` after the loop.

The question guarantees that the combination of company-transport status and rating is unique. Therefore, two eligible employees cannot have the same rating.

### Dry run

From the sample:

| ID | Name | Rating | Transport | Considered? |
|---:|---|---:|---|---|
| 1001 | Ashwa | 5.0 | true | No |
| 1002 | Preeti | 4.0 | true | No |
| 1003 | Uma | 3.0 | false | Yes |
| 1004 | Akash | 4.5 | false | Yes |

Only Uma and Akash are eligible.

- After Uma: highest = Uma (3.0), secondHighest = null.
- After Akash: highest = Akash (4.5), secondHighest = Uma (3.0).

The method returns Uma.

Output:

```text
1003
Uma
```

## 5. Complete sample output

For the original sample input, the output is:

```text
2
1003
Uma
```

No prompts or extra labels are printed.

## 6. Complexity analysis

Let (n) be the number of employees.

| Method | Time complexity | Extra space |
|---|---:|---:|
| Count company-transport employees | (O(n)) | (O(1)) |
| Find second-highest rating | (O(n)) | (O(1)) |

Both methods use one traversal. The second method avoids sorting, which would take (O(n log n)) time.

## 7. C# concepts used

- **Class and object:** `Employee` represents an employee record.
- **Encapsulation:** Employee attributes are private.
- **Constructor:** Initializes all five attributes.
- **Properties:** `get` and `set` provide access to private fields.
- **Object array:** `Employee[]` stores the four employee records.
- **foreach:** Traverses employees without managing array indexes.
- **Boolean condition:** `CompanyTransport` filters eligible employees.
- **StringComparison.Ordinal:** Enforces case-sensitive branch matching.
- **Two-reference technique:** Tracks the highest and second-highest eligible employee in one pass.
- **null:** Indicates that no second-highest eligible employee exists.

## 8. Important edge cases and source-question ambiguity

- No employee in the requested branch uses company transport: return zero and print `No such Employees`.
- Branch differs only by letter case: it must not match.
- Employees using company transport have the highest ratings: ignore them for the second-highest calculation.
- All employees use company transport: the second-highest method returns null and the main method prints `All Employees using company transport`.
- Fewer than two employees do not use company transport: a second-highest employee does not exist, so the method returns null.

**One ambiguity in the original question:** it specifies the null message for the case where all employees use company transport, but does not specify a separate output when exactly one employee is eligible. The implementation returns null whenever there are fewer than two eligible employees; the main method retains the exact null-result message required by the question. This is a limitation in the question's output specification, not a reason to return the highest-rated employee as the second-highest.

## 9. Common mistakes to avoid

1. Including employees who use company transport in the rating calculation.
2. Finding the second-highest rating among all employees instead of only eligible employees.
3. Using case-insensitive branch comparison despite the question's explicit note.
4. Sorting the array unnecessarily.
5. Returning the highest-rated employee when there is no second-highest employee.
6. Forgetting the exact output messages.
7. Printing the employee's rating when the question asks for ID and name.
