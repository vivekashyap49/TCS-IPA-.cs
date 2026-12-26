# IPA42 — Person, Student and Faculty (Inheritance)

**Original question:** [IPA42.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA42/IPA42.txt)  
**Original Java implementation:** [IPA42.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA42/IPA42.java)  
**C# implementation:** [IPA42.cs](IPA42.cs)

## 1. Problem summary

Build a small inheritance hierarchy:

```text
             Person
             /    \
        Student   Faculty
```

### Base class — Person

| Attribute | Type |
|---|---|
| `firstName` | `string` |
| `lastName` | `string` |
| `age` | `int` |
| `gender` | `char` |

### Derived class — Student

Inherits all `Person` attributes and adds:

| Attribute | Type |
|---|---|
| `rollNo` | `string` |
| `course` | `string` |
| `semester` | `int` |
| `GPA` | `double` |

### Derived class — Faculty

Inherits all `Person` attributes and adds:

| Attribute | Type |
|---|---|
| `employeeId` | `string` |
| `department` | `string` |
| `designation` | `string` |
| `salary` | `double` |

The main method reads two students and two faculty members. It then prints the student with the highest GPA and the faculty member with the highest salary.

## 2. Method 1 — findHighestGPAStudent

### Logic

1. If the array is null or empty, return null.
2. Set the current highest student to null.
3. Traverse the array.
4. Skip null elements.
5. If no student has been selected, select the current student.
6. Otherwise, replace the selected student only when the current GPA is strictly greater.
7. Return the selected Student object.

**Time complexity:** O(n)  
**Extra space:** O(1)

Using a strict greater-than comparison means equal GPAs retain the first student in input order.

## 3. Method 2 — findHighestPaidFaculty

The logic is identical, but the comparison uses salary:

1. Return null for a null or empty array.
2. Traverse the faculty array.
3. Skip null elements.
4. Keep the first faculty member initially.
5. Replace the current selection only when a strictly higher salary is found.
6. Return the selected Faculty object.

**Time complexity:** O(n)  
**Extra space:** O(1)

Equal salaries retain the first faculty member in input order.

## 4. Important issue in the original Java implementation

The Java methods begin with:

```java
Student h = s[0];
Faculty h = f[0];
```

This causes an array-index error when an array is empty, even though the question explicitly requires returning null for an empty array.

The C# implementation checks for null and empty arrays before accessing any element. It also safely skips null elements.

The original program reads exactly two students and two faculty members, so the normal sample does not expose this edge case. The methods themselves are nevertheless written to satisfy the stated empty-array requirement.

## 5. C# inheritance — how it works

### Base class

```csharp
public class Person
{
    private string firstName;
    private string lastName;
    private int age;
    private char gender;

    public Person(string firstName, string lastName, int age, char gender)
    {
        this.firstName = firstName;
        this.lastName = lastName;
        this.age = age;
        this.gender = gender;
    }
}
```

### Derived class

```csharp
public class Student : Person
{
    public Student(
        string firstName,
        string lastName,
        int age,
        char gender,
        string roll,
        string course,
        int semester,
        double gpa)
        : base(firstName, lastName, age, gender)
    {
        // Initialize Student-specific fields here.
    }
}
```

The `: base(...)` expression calls the parent class constructor. This initializes the inherited Person fields before the Student constructor finishes.

Faculty uses the same pattern.

## 6. Original sample — dry run

### Students

| Roll | Course | GPA |
|---|---|---:|
| Roll1 | Course1 | 3.8 |
| Roll2 | Course2 | 3.9 |

Roll2 has the highest GPA, so the selected Student object is returned.

### Faculty

| Employee ID | Department | Salary |
|---|---|---:|
| ID1 | Department1 | 90,000.0 |
| ID2 | Department2 | 100,000.0 |

ID2 has the highest salary, so the selected Faculty object is returned.

Expected output:

```text
Roll2
Course2
3.9
ID2
Department2
100000.0
```

## 7. Edge cases

| Scenario | Expected behaviour |
|---|---|
| Empty student array | Return null |
| Empty faculty array | Return null |
| Null array | Return null |
| Null entries inside an array | Skip them |
| Highest GPA at first position | Return first student |
| Highest GPA at last position | Return last student |
| Equal GPAs | Keep first student |
| Highest salary at first position | Return first faculty member |
| Highest salary at last position | Return last faculty member |
| Equal salaries | Keep first faculty member |
| Decimal GPA and salary | Preserve decimal output |

## 8. Common mistakes

1. Accessing array index zero before checking whether the array is empty.
2. Forgetting `: base(...)` in the derived-class constructor.
3. Repeating Person fields in Student and Faculty instead of inheriting them.
4. Using `>=` instead of `>` when the first item should win ties.
5. Returning only the GPA or salary rather than the corresponding object.
6. Comparing student GPA with faculty salary.
7. Printing the full name when the output requires roll/course or employee ID/department.
8. Losing the decimal representation of double values.

## 9. C# concepts used

- Inheritance with `: Person`.
- Base constructor invocation with `: base(...)`.
- Encapsulation using private fields.
- Parameterized constructors.
- Getter and setter methods.
- Arrays of derived-class objects.
- Null checks.
- Linear maximum selection.
- Stable first-in-input tie handling.
- Invariant-culture double parsing and formatting.

## 10. Verification

The regression suite includes the original sample, maximum-at-first cases, equal GPA/salary tie cases, and decimal GPA/salary output. The methods also explicitly handle null and empty arrays. The solution is marked verified only after the .NET 8 build and every dedicated IPA42 scenario pass.
