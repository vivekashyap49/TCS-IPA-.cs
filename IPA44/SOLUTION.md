# IPA44 — Rectangle Area and Perimeter

**Original question:** [IPA44.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA44/IPA44.txt)  
**Original Java implementation:** [IPA44.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA44/IPA44.java)  
**C# implementation:** [IPA44.cs](IPA44.cs)

## 1. Problem summary

Create a `Rectangle` class with two attributes:

| Attribute | Type |
|---|---|
| `length` | `double` |
| `breadth` | `double` |

The program reads two Rectangle objects and calculates:

[
\text{Area} = \text{length} \times \text{breadth}
]

[
\text{Perimeter} = 2 \times (\text{length} + \text{breadth})
]

For each rectangle, print its area followed by its perimeter.

## 2. Important discrepancy in the question

The written description says each method accepts one Rectangle object and returns one double. However, the supplied Java implementation and sample use an array of two Rectangle objects and return arrays of doubles:

```java
double[] calculateArea(Rectangle[] r)
double[] calculatePerimeter(Rectangle[] r)
```

The sample output also prints four values: area and perimeter for each of the two rectangles.

This C# solution follows the executable Java implementation and sample by accepting `Rectangle[]` and returning `double[]` for both methods. This is necessary to preserve the sample's two-rectangle behaviour.

## 3. Method — calculateArea

1. Return an empty array if the input array is null or empty.
2. Allocate a result array with the same length as the input.
3. Traverse the rectangles.
4. If an element is null, return an empty result.
5. Calculate `length * breadth` and store it at the same index.
6. Return the result array.

**Time complexity:** O(n)  
**Extra space:** O(n) for the returned results.

## 4. Method — calculatePerimeter

1. Return an empty array if the input array is null or empty.
2. Allocate a result array with the same length as the input.
3. Traverse the rectangles.
4. If an element is null, return an empty result.
5. Calculate `2 * (length + breadth)` and store it at the same index.
6. Return the result array.

**Time complexity:** O(n)  
**Extra space:** O(n) for the returned results.

Both methods preserve the original rectangle order and use preallocated result arrays. The Java code repeatedly resizes arrays using `Arrays.copyOf`, which is unnecessary.

## 5. Original sample — dry run

### Rectangle 1

Length = 5.5, breadth = 3.2.

- Area = 5.5 × 3.2 = 17.6
- Perimeter = 2 × (5.5 + 3.2) = 17.4

### Rectangle 2

Length = 7.0, breadth = 4.5.

- Area = 7.0 × 4.5 = 31.5
- Perimeter = 2 × (7.0 + 4.5) = 23.0

Expected output:

```text
17.6
17.4
31.5
23.0
```

## 6. Edge cases

| Scenario | Expected behaviour |
|---|---|
| Null or empty rectangle array | Return empty result array |
| Null rectangle entry | Return empty result array |
| Length or breadth is zero | Area is zero; perimeter is calculated normally |
| Decimal dimensions | Preserve decimal results |
| Multiple rectangles | Keep results in input order |
| Square rectangle | Area and perimeter use the same formulas |

## 7. Common mistakes

1. Using `length + breadth` for area instead of multiplication.
2. Forgetting to multiply the perimeter sum by two.
3. Returning only one result when the input contains two rectangles.
4. Changing the input order.
5. Repeatedly resizing result arrays inside the loop.
6. Printing area and perimeter in the wrong order.
7. Using integer types and losing fractional dimensions.
8. Printing a whole-number double without a decimal place.

## 8. C# concepts used

- Classes, private fields and parameterized constructors.
- Getter and setter methods.
- Arrays of objects.
- Arrays of calculated double values.
- Linear traversal.
- Null and empty-array handling.
- Invariant-culture double parsing and formatting.

## 9. Verification

Five dedicated regression scenarios cover the original sample, integer dimensions, zero dimensions, decimal dimensions and different rectangle sizes. The solution is marked verified only after the .NET 8 build and every dedicated IPA44 scenario pass.
