# IPA23 — Institution Clearance and Grade

**Original question:** [IPA23/IPA23.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA23/IPA23.txt)  
**Original Java implementation:** [IPA23.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA23/IPA23.java)  
**C# implementation:** [IPA23.cs](IPA23.cs)

## 1. Problem summary

Create an `Institution` class with six attributes:

| Attribute | Type | Meaning |
|---|---|---|
| `institutionId` | `int` | Institution ID |
| `institutionName` | `string` | Institution name |
| `noOfStudentsPlaced` | `int` | Students placed |
| `noOfStudentsCleared` | `int` | Students cleared |
| `location` | `string` | Institution location |
| `grade` | `string` | Calculated grade |

The constructor takes the first five attributes, excluding grade. Read four institutions, then a location and an institution name.

Implement two methods:

1. `FindNumClearancedByLoc()`: sum the number of students cleared by all institutions at the requested location.
2. `UpdateInstitutionGrade()`: find the institution by name, calculate and assign its grade, and return that Institution object.

## 2. Method 1 — total students cleared by location

```csharp
public static int FindNumClearancedByLoc(
    Institution[] institutions, string location)
```

- Compare locations case-insensitively.
- Add `noOfStudentsCleared` for every matching institution.
- Return 0 if no institution matches.

Do not stop after the first matching location; multiple institutions can be in the same city.

## 3. Method 2 — calculate and assign institution grade

```csharp
public static Institution UpdateInstitutionGrade(
    Institution[] institutions, string institutionName)
```

The written question explicitly requires a single Institution object, because institution names are unique.

1. Find the institution by case-insensitive name comparison.
2. Calculate:

```text
Rating = (noOfStudentsPlaced * 100) / noOfStudentsCleared
```

3. If rating is at least 80, assign grade `A`; otherwise assign grade `B`.
4. Return the same updated object.
5. Return null if the institution is not found.

**Important:** The implementation uses `100.0` so the calculation uses floating-point division. Integer division could incorrectly round a rating such as 79.9 down to 79 or 80.1 down to 80.

## 4. Original sample — dry run

| ID | Institution | Placed | Cleared | Location |
|---:|---|---:|---:|---|
| 111 | Amrita | 5,000 | 10,000 | Chennai |
| 222 | Karunya | 16,000 | 20,000 | Coimbatore |
| 333 | AppleTech | 10,000 | 12,000 | Chennai |
| 444 | Aruna | 6,000 | 10,000 | Vellore |

Requested location = Chennai; institution = Karunya.

**Clearance total:**
- Amrita: 10,000
- AppleTech: 12,000
- Total = 22,000

**Karunya grade:**

```text
Rating = (16000 * 100) / 20000
       = 80
```

Since 80 is at least 80, grade = A.

Expected output:

```text
22000
Karunya::A
```

## 5. Source-code issues corrected

The original Java implementation has several deviations from the written question:

1. The question asks for one Institution object, but Java returns an array. C# returns the single matching object.
2. The Java main calculates the grade while printing, rather than assigning the grade inside `UpdateInstitutionGrade()`. C# assigns it in the required method.
3. The Java output prints the grade from the object; the C# solution does the same after the method updates it.
4. The Java no-match output omits the word “the” compared with one wording in the statement. This solution follows the exact output string specified in the question: `No Institute is available with the specified name`.

## 6. Important edge cases

- Multiple institutions in the same location: sum all their cleared-student counts.
- Location matching is case-insensitive.
- Institution-name matching is case-insensitive.
- Rating exactly 80 receives grade A.
- Rating below 80 receives grade B.
- A missing location returns 0 and triggers the location message in Main.
- A missing institution name returns null and triggers the institution message.
- Grade must be stored on the object before it is returned.
- The question guarantees cleared students exceed placed students, so the denominator is non-zero and rating is below 100.

## 7. Complexity analysis

Let `n` be the number of institutions.

| Method | Time | Extra space |
|---|---:|---:|
| `FindNumClearancedByLoc()` | O(n) | O(1) |
| `UpdateInstitutionGrade()` | O(n) | O(1) |

Each method performs a single traversal and uses constant additional space.

## 8. C# concepts used

- Classes, private fields and parameterized constructors.
- Getters and setters.
- Arrays of objects and `foreach`.
- Case-insensitive comparison using `StringComparison.OrdinalIgnoreCase`.
- Returning an object reference or null.
- Updating an object's state through a setter.
- Floating-point arithmetic with `double`.
- Exact output formatting with string concatenation.

## 9. Common mistakes

1. Returning an array when the method contract asks for one object.
2. Returning only the institution ID rather than the Institution object.
3. Summing only the first institution found in a location.
4. Comparing names or locations case-sensitively.
5. Using integer arithmetic for the rating.
6. Assigning the grade only in Main instead of inside the required method.
7. Using `rating > 80` instead of `rating >= 80`.
8. Forgetting to return null when the institution is not found.
9. Printing a different no-match message from the question's required wording.
