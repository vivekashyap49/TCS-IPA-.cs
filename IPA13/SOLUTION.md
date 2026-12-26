# IPA13 — Autonomous Car

**Original question:** [IPA13/IPA13.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA13/IPA13.txt)  
**Original Java implementation:** [IPA13.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA13/IPA13.java)  
**C# implementation:** [IPA13.cs](IPA13.cs)

## 1. Problem summary

Create an `AutonomousCar` class with these attributes:

| Attribute | C# type | Meaning |
|---|---|---|
| `CarId` | `int` | Unique car identifier |
| `Brand` | `string` | Car brand |
| `NoOfTestsConducted` | `int` | Total tests conducted |
| `NoOfTestsPassed` | `int` | Total tests passed |
| `Environment` | `string` | Test environment |
| `Grade` | `string` | Calculated grade |

The constructor accepts the first five attributes in the order shown. The grade is calculated later by `updateCarGrade()`.

The `Solution` class implements two static methods:

### Method 1 — `findTestPassedByEnv()`

```csharp
public static int findTestPassedByEnv(
    AutonomousCar[] cars,
    string environment)
```

- Find every car tested in the requested environment.
- Add the `NoOfTestsPassed` values of all matching cars.
- Return zero if no car belongs to that environment.
- Environment matching is case-insensitive, following the original Java implementation.

### Method 2 — `updateCarGrade()`

```csharp
public static AutonomousCar updateCarGrade(
    AutonomousCar[] cars,
    string brand)
```

- Find the first car whose brand matches the requested brand.
- Calculate its rating using:

```text
rating = (NoOfTestsPassed * 100) / NoOfTestsConducted
```

- Assign `A1` if rating is at least 80; otherwise assign `B2`.
- Return the updated car object.
- Return null if no matching car exists or the rating cannot be calculated.

Brand matching is case-insensitive, following the original Java code.

## 2. Important discrepancy in the source

The written question says that `updateCarGrade()` returns one `AutonomousCar` object. However, the original Java implementation declares an `AutonomousCar[]` return type, collects every car with the requested brand, and prints all matching cars.

These are different contracts. This C# rewrite follows the written question's singular-object requirement and returns the **first matching car**. If the assessment expects every matching car, the method signature and output loop must instead use an array.

## 3. Step-by-step logic

### `findTestPassedByEnv()`

1. Check whether the array or requested environment is null/blank. If so, return zero.
2. Initialize `totalTestsPassed = 0`.
3. Traverse every car using `foreach`.
4. Compare its environment with the requested environment using `StringComparison.OrdinalIgnoreCase`.
5. If they match, add the car's passed-test count.
6. Return the accumulated total.

### `updateCarGrade()`

1. Check whether the array or requested brand is null/blank. If so, return null.
2. Traverse the car array in input order.
3. Compare each car's brand with the requested brand without considering letter case.
4. For the first match, check that at least one test was conducted.
5. Calculate the integer percentage rating.
6. Assign `A1` when the rating is at least 80; otherwise assign `B2`.
7. Return the updated object immediately.
8. If no car matches, return null.

The implementation uses `long` for the multiplication by 100 so the intermediate calculation is less likely to overflow.

## 4. Dry run — original sample

Input:

| Car | Brand | Tests conducted | Tests passed | Environment |
|---:|---|---:|---:|---|
| 100 | Tesla | 1000 | 500 | Hills |
| 200 | Ford | 2000 | 1500 | Desert |
| 300 | Royce | 3000 | 1700 | Hills |
| 400 | Mercedez | 1000 | 400 | Desert |

Requested environment: `Desert`  
Requested brand: `Mercedez`

### First method: total tests passed in Desert

- Ford: 1500
- Mercedez: 400

```text
1500 + 400 = 1900
```

### Second method: grade for Mercedez

```text
rating = (400 * 100) / 1000
       = 40
```

Since 40 is below 80, the grade is `B2`.

Expected output:

```text
1900
Mercedez::B2
```

## 5. Grade calculation and threshold

| Tests passed | Tests conducted | Rating | Grade |
|---:|---:|---:|---|
| 80 | 100 | 80% | A1 |
| 95 | 100 | 95% | A1 |
| 79 | 100 | 79% | B2 |
| 799 | 1000 | 79.9% (integer rating 79) | B2 |
| 40 | 100 | 40% | B2 |

The question uses integer attributes and integer division. Therefore, the fractional part is discarded before the grade threshold is checked. Exactly 80 qualifies for `A1`.

## 6. No-match behaviour

If no car matches the requested environment, `findTestPassedByEnv()` returns zero and the main method prints:

```text
There are no tests passed in this particular environment
```

If no car matches the requested brand, `updateCarGrade()` returns null and the main method prints:

```text
No Car is available with the specified brand
```

## 7. Complexity analysis

Let (n) be the number of cars.

| Method | Time complexity | Extra space |
|---|---:|---:|
| `findTestPassedByEnv()` | (O(n)) | (O(1)) |
| `updateCarGrade()` | (O(n)) worst case | (O(1)) |

Both methods use a single traversal and do not create additional arrays or lists.

## 8. C# concepts used

- **Class and object:** Each car is represented by an `AutonomousCar` object.
- **Auto-properties:** `get` and `set` provide the required getters and setters.
- **Parameterized constructor:** Initializes the five input attributes.
- **Array of objects:** `AutonomousCar[]` stores the four cars.
- **foreach:** Traverses the car objects.
- **StringComparison.OrdinalIgnoreCase:** Compares environment and brand without case sensitivity.
- **long:** Protects the intermediate multiplication in the rating calculation.
- **Conditional operator:** Assigns `A1` or `B2`.
- **null:** Represents the absence of a usable matching result.

## 9. Edge cases covered

1. Case-insensitive environment matching.
2. Case-insensitive brand matching.
3. Exactly 80% rating receives `A1`.
4. A rating below 80 receives `B2`.
5. No car matches the requested environment.
6. No car matches the requested brand.
7. Duplicate brands — the first matching car is returned, as required by the singular-object interpretation.
8. Zero or negative tests conducted — a rating cannot be calculated, so the method returns null rather than dividing by zero.

## 10. Common mistakes to avoid

1. Returning only one car's passed-test count instead of summing all matching cars.
2. Using case-sensitive comparison when the original Java code uses `equalsIgnoreCase()`.
3. Forgetting to assign the calculated grade to the object's `Grade` property.
4. Using `>` instead of `>=` for the 80 threshold.
5. Returning a brand string instead of the updated `AutonomousCar` object.
6. Forgetting to handle a null result.
7. Dividing by zero when no tests were conducted.
8. Confusing the written question's single-object return type with the original Java code's array return type.
