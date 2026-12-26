# IPA15 — Phone

**Original question:** [IPA15/IPA15.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA15/IPA15.txt)  
**Original Java implementation:** [IPA15.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA15/IPA15.java)  
**C# implementation:** [IPA15.cs](IPA15.cs)

## 1. Problem summary

Create a `Phone` class with four attributes in this exact constructor order:

| Attribute | C# type | Meaning |
|---|---|---|
| `PhoneId` | `int` | Unique phone identifier |
| `Os` | `string` | Operating system |
| `Brand` | `string` | Phone brand |
| `Price` | `int` | Phone price |

The class uses C# auto-properties (`get; set;`) and a parameterized constructor.

The main method reads four phones, then a brand to search for and an operating system to search for.

## 2. Method 1 — `findPriceForGivenBrand()`

```csharp
public static int findPriceForGivenBrand(Phone[] phones, string brand)
```

1. Visit every phone in the array.
2. Compare its brand with the requested brand without considering letter case.
3. Add the price of every matching phone.
4. Return the total.
5. Return `0` if no phone matches.

Do not stop after the first matching phone. Multiple phones can have the same brand, and every matching price must be included.

## 3. Method 2 — `getPhoneIdBasedOnOs()`

```csharp
public static Phone getPhoneIdBasedOnOs(Phone[] phones, string os)
```

Return the matching `Phone` object only when both conditions are true:

- The phone's OS matches the requested OS, case-insensitively.
- The phone's price is greater than or equal to 50,000.

If either condition fails for every phone, return `null`.

The question states that no two phones have the same OS, so at most one phone can match the requested OS.

## 4. Important discrepancies in the Java source

The written question explicitly says that `getPhoneIdBasedOnOs()` returns a `Phone` object or `null`. The supplied Java implementation instead returns an `int` phone ID and uses `0` as a sentinel value.

This C# rewrite follows the written requirement and returns a `Phone` object or `null`. The main method prints the returned object's `PhoneId`.

There is also a wording difference in the no-brand message: the question specifies **`The given Brand is not available`**, while the Java implementation prints **`The brand is not available`**. This solution follows the exact message in the written question.

## 5. Step-by-step logic

### Reading phone details

1. Create a `Phone[]` of length four.
2. For each phone, read its ID, OS, brand and price in that order.
3. Construct a `Phone` object and store it in the array.
4. Read the requested brand and OS.

### Calculating the brand price

1. Initialize `totalPrice = 0`.
2. Traverse all phones.
3. Compare each brand using `StringComparison.OrdinalIgnoreCase`.
4. Add the price whenever the brand matches.
5. Return the accumulated total.

### Finding the phone by OS

1. Traverse all phones.
2. Compare the OS case-insensitively.
3. Also check whether the price is at least 50,000.
4. Return the matching `Phone` object.
5. If no phone satisfies both conditions, return `null`.

### Printing the results

- If the brand total is greater than zero, print the total; otherwise print `The given Brand is not available`.
- If an eligible phone object is returned, print its phone ID; otherwise print `No phones are available with specified os and price range`.

## 6. Dry run — original sample

Input:

| Phone ID | OS | Brand | Price |
|---:|---|---|---:|
| 111 | iOS | Apple | 30,000 |
| 222 | android | Samsung | 50,000 |
| 333 | Symbian | HTC | 12,000 |
| 444 | Paranoid | HTC | 89,000 |

Search brand: `Blackberry`  
Search OS: `aNdRoid`

**Brand search:** No phone has the Blackberry brand, so the total is zero.

**OS search:** `android` matches `aNdRoid` case-insensitively. Its price is exactly 50,000, which satisfies the inclusive threshold. The returned object has phone ID 222.

Expected output:

```text
The given Brand is not available
222
```

## 7. Boundary conditions

| Condition | Expected behaviour |
|---|---|
| Brand matches in different letter case | Include its price |
| Multiple phones have the same brand | Sum all matching prices |
| No phone has the requested brand | Return 0 and print the brand message |
| OS matches and price is 50,000 | Return the phone |
| OS matches and price is 50,001 | Return the phone |
| OS matches and price is 49,999 | Return null |
| OS does not match | Return null |
| OS matches but price is below 50,000 | Return null |

**Important:** The price comparison is `>= 50000`, not `> 50000`. A phone priced exactly at 50,000 is eligible.

## 8. Complexity analysis

Let (n) be the number of phones.

| Method | Time complexity | Extra space |
|---|---:|---:|
| `findPriceForGivenBrand()` | (O(n)) | (O(1)) |
| `getPhoneIdBasedOnOs()` | (O(n)) | (O(1)) |

Both methods use a single traversal and do not create another collection.

## 9. C# concepts used

- **Class and object:** Each phone is represented by a `Phone` object.
- **Auto-properties:** `get; set;` provides readable and writable properties.
- **Parameterized constructor:** Initializes ID, OS, brand and price in the required order.
- **Array of objects:** Stores the four phone objects.
- **foreach:** Traverses the array.
- **StringComparison.OrdinalIgnoreCase:** Compares brand and OS without case sensitivity.
- **Accumulator:** Adds prices of all phones with the requested brand.
- **Object return type:** Returns the complete matching phone rather than only its ID.
- **null:** Represents the absence of a qualifying phone.

## 10. Common mistakes to avoid

1. Returning the first matching brand price instead of summing all matching phones.
2. Comparing brand or OS with case-sensitive equality.
3. Using `>` instead of `>=` for the 50,000 threshold.
4. Checking OS but forgetting to check the price.
5. Returning phone ID as an integer when the written method contract requires a `Phone` object.
6. Returning a default phone object instead of `null` when no phone qualifies.
7. Printing the phone ID only after both OS and price conditions are satisfied.
8. Changing the exact output messages from the question.
