# IPA52 — Employee Department and Second-Highest Salary

**Original question:** [Question.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA52/Question.txt)  
**Original Java implementation:** [Solution.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA52/Solution.java)  
**C# implementation:** [Solution.cs](Solution.cs)

## 1. Problem summary

Create an `Employee` class with these attributes, in the required constructor order:

| Attribute | Type |
|---|---|
| `EmpId` | `int` |
| `EmpName` | `string` |
| `Dept` | `string` |
| `Rating` | `int` |
| `Salary` | `int` |

Implement the following methods in `Solution`:

```csharp
public static string[] findDept(Employee[] employees, int salary)

public static int findSecondHighestSalary(
    Employee[] employees,
    string department)

public static int findSecondHighestSalaryIncludingDuplicates(
    Employee[] employees,
    string department)
```

The first method returns departments for employees whose salary equals the requested salary and whose rating is at least 3. The second and third methods implement the two valid interpretations of second-highest salary.

## 2. Method — findDept

1. Return null for a null or empty employee array.
2. Create a `List<string>` to collect matching departments.
3. Skip null employee entries.
4. Check both conditions: employee salary equals the requested salary and employee rating is at least 3.
5. Add the employee's department when both conditions are satisfied.
6. Return null if no department was collected; otherwise return the list as an array.

The method preserves input order and duplicate department names because each qualifying employee contributes one department entry.

**Time complexity:** O(n)  
**Extra space:** O(k), where k is the number of matching employees.

## 3. Two interpretations of second-highest salary

The question does not say whether duplicate salaries should count as separate employee rankings. The statement also does not guarantee that employee salaries are unique. Therefore, both interpretations are implemented and tested.

### Interpretation A — duplicates count as separate employees

Method: `findSecondHighestSalaryIncludingDuplicates`

Sort the matching employees' salaries conceptually in descending order, retaining duplicates, and select the second position.

Example:

| Employee | Salary |
|---|---:|
| A | 68,000 |
| B | 68,000 |
| C | 35,000 |

Descending order: `68000, 68000, 35000`

**Result: 68,000**

### Interpretation B — second-highest distinct salary

Method: `findSecondHighestSalary`

Ignore repeated occurrences of the highest salary. Select the next lower distinct salary.

Using the same employees:

Distinct descending salaries: `68000, 35000`

**Result: 35,000**

### Comparison

| Matching salaries | Duplicates count as employees | Distinct salaries |
|---|---:|---:|
| 68,000; 68,000; 35,000 | 68,000 | 35,000 |
| 70,000; 50,000; 50,000 | 50,000 | 50,000 |
| 70,000; 70,000 | 70,000 | 0 |
| 90,000; 70,000; 50,000 | 70,000 | 70,000 |
| 45,000 only | 0 | 0 |

Both methods:
1. Filter employees by the requested department using `StringComparison.OrdinalIgnoreCase`.
2. Skip null employee entries.
3. Track the highest and second-highest values in one traversal.
4. Return 0 if a second qualifying value does not exist.

**Time complexity:** O(n) per method.  
**Extra space:** O(1).

No sorting or temporary salary array is required.

## 4. Original sample — dry run

Input employees:

| ID | Name | Department | Rating | Salary |
|---:|---|---|---:|---:|
| 101 | Arijit | Computer | 4 | 35,000 |
| 102 | Rakesh | Electronics | 2 | 18,000 |
| 103 | Mahima | Mechanical | 3 | 35,000 |
| 104 | Saniya | Mechanical | 5 | 68,000 |
| 105 | Rajesh | Computer | 1 | 30,000 |

Requested salary: 35,000  
Requested department: Mechanical

For `findDept`:
- Arijit qualifies: salary 35,000 and rating 4.
- Mahima qualifies: salary 35,000 and rating 3.
- Rajesh is excluded because rating 1 is below 3.

Result: `Computer, Mechanical`

For second-highest salary in Mechanical:
- Matching salaries are 35,000 and 68,000.
- Both interpretations return 35,000 because there is no duplicate salary.

Expected output:

```text
Computer, Mechanical
35000
```

## 5. Which interpretation does Main use?

`Main` calls `findSecondHighestSalary`, the second-highest DISTINCT salary version. This is the conventional interpretation of "second-highest salary" and keeps the exact two-line output required by the sample.

To use the duplicate-counting interpretation instead, replace:

```csharp
int secondHighestSalary = findSecondHighestSalary(
    employees,
    requestedDepartment);
```

with:

```csharp
int secondHighestSalary = findSecondHighestSalaryIncludingDuplicates(
    employees,
    requestedDepartment);
```

Both methods remain public and independently testable. Main intentionally prints only one result: printing both would change the question's expected output format.

## 6. Important correction to the Java implementation

The Java implementation sorts salaries in ascending order and checks adjacent values using `sal[i] < sal[i + 1]`. This has two problems:

1. It can access `sal[i + 1]` when `i` is already the last index, causing an out-of-bounds error.
2. It returns the first lower value before a larger value, which is not a reliable way to calculate the second-highest salary.

The C# implementation uses a one-pass maximum/second-maximum calculation for both interpretations.

The Java `findDept` method repeatedly resizes an array. The C# solution uses `List<string>` and converts to an array once.

## 7. Edge cases

| Scenario | Distinct method | Duplicate-counting method |
|---|---:|---:|
| One matching employee | 0 | 0 |
| Two employees with the same salary | 0 | That salary |
| Repeated maximum plus a lower salary | Lower distinct salary | Maximum salary |
| No matching department | 0 | 0 |
| Department differs only by letter case | Match | Match |
| Null/empty array | 0 | 0 |
| Null employee entry | Skip | Skip |

The contract uses 0 to indicate no result. This assumes valid employee salaries are positive; a legitimate second salary of 0 would otherwise be indistinguishable from no result.

## 8. C# concepts used

- Classes, private fields and parameterized constructors.
- Properties as C# getters and setters.
- Arrays of objects.
- `List<string>` and `ToArray()`.
- Case-insensitive string comparison.
- One-pass maximum and second-maximum tracking.
- Boolean flags instead of unsafe sentinel assumptions.
- Invariant-culture integer parsing and formatting.

## 9. Verification

Dedicated tests cover the original sample, no-match output, both interpretations when the maximum salary is duplicated, a single matching employee, two equal salaries, all-distinct salaries, case-insensitive department matching and `findDept` filtering. The .NET 8 build and every dedicated scenario must pass before this solution is marked verified.
