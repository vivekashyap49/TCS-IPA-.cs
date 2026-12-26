# IPA35 — Remove and Rearrange Cars

**Original question:** [RemoveCar.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA35/RemoveCar.txt)  
**Original Java implementation:** [RemoveCar.java](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA35/RemoveCar.java)  
**C# implementation:** [RemoveCar.cs](RemoveCar.cs)

## 1. Problem summary

Create a `Car` class with three private attributes:

| Attribute | Type | Meaning |
|---|---|---|
| `id` | `int` | Car ID |
| `name` | `string` | Car name |
| `type` | `string` | Fuel type |

Provide a parameterized constructor and getter/setter methods.

The main method reads five car records and an ID to remove. Implement:

```csharp
public static Car[] RemoveAndRearrange(Car[] cars, int id)
```

The method must:

1. Find and remove the car with the requested ID.
2. Preserve the relative order of all remaining cars.
3. Reassign continuous IDs to the remaining cars, beginning with the first car's original ID.
4. Return the updated array.
5. Return null if the requested ID is not present.

The main method prints each returned car's ID and name. If the method returns null, print:

```text
There are no car with given id
```

## 2. Important inconsistency in the supplied question sample

The question's sample input contains these records:

| ID | Car | Fuel |
|---:|---|---|
| 1001 | Maruti | Diesel |
| 1002 | Kia | Pertro |
| 1003 | Hyundai | Diesel |
| 1004 | Taxi | Petrol |
| 1005 | Truck | Diesel |

The requested ID at the end of that input is **1003**. Therefore, Hyundai must be removed. The remaining cars are Maruti, Kia, Taxi and Truck.

The printed output in the question instead retains Hyundai and removes Truck. That output would correspond to requesting ID **1005**, not 1003.

This solution follows the actual input and requested ID, rather than the inconsistent printed output. For removal of ID 1003, the correct output is:

```text
1001 : Maruti
1002 : Kia
1003 : Taxi
1004 : Truck
```

## 3. Problems in the original Java implementation

### A. It does not renumber the retained cars

The Java `RemoveAndRearrange()` method filters out the matching object but does not update the IDs of the remaining cars. The question explicitly requires continuous new IDs.

### B. It does not return null when the requested ID is absent

The Java method returns the filtered array even when no car was removed. The question requires null when the requested ID does not exist. The C# rewrite tracks this using the `removed` boolean.

### C. The main method uses the wrong array for IDs

The Java main prints `car[i].getId()` alongside `ans[i].getName()`. These values can refer to different cars after removal. The C# rewrite prints both values from the same returned object.

### D. It must preserve the requested output format

The question's sample uses spaces around the colon:

```text
1001 : Maruti
```

The C# solution follows that format.

## 4. Method — RemoveAndRearrange

Logic:

1. Return null if the input array is null or empty.
2. Find the first non-null car and store its ID as the starting ID for renumbering.
3. Create an empty `List<Car>`.
4. Traverse the original array:
   - If the car's ID equals the requested ID, mark it as removed and skip it.
   - Otherwise, add the car to the list.
5. If no matching ID was found, return null without changing any IDs.
6. Renumber the retained cars from the stored starting ID.
7. Convert the list into a new array and return it.

The method returns an empty array if a matching car was successfully removed and no cars remain. This is different from null: null means the requested ID was not found.

## 5. Original input — dry run

Requested ID = 1003.

| Original ID | Car | Action |
|---:|---|---|
| 1001 | Maruti | Keep |
| 1002 | Kia | Keep |
| 1003 | Hyundai | Remove |
| 1004 | Taxi | Keep |
| 1005 | Truck | Keep |

The retained cars preserve their original order:

```text
Maruti
Kia
Taxi
Truck
```

Starting ID = 1001. Assign consecutive IDs:

| New ID | Car |
|---:|---|
| 1001 | Maruti |
| 1002 | Kia |
| 1003 | Taxi |
| 1004 | Truck |

## 6. Additional edge cases

| Scenario | Expected behaviour |
|---|---|
| Remove a car from the middle | Keep the other cars and close the ID gap |
| Remove the first car | Start renumbering from the original first ID |
| Remove the last car | Keep the earlier cars with continuous IDs |
| Requested ID does not exist | Return null and print the required message |
| Original IDs are not consecutive | Renumber retained cars consecutively |
| Retained cars are in a particular order | Preserve that relative order |
| A successful removal leaves no cars | Return an empty array, not null |
| Null entries appear in the array | Skip them safely |

## 7. Complexity

For n cars:

- Filtering: O(n)
- Renumbering: O(n)
- Total time: O(n)
- Additional space: O(n) for the retained-car list and returned array.

## 8. Common mistakes

1. Removing the requested car without renumbering the remaining IDs.
2. Renumbering from the wrong starting ID.
3. Sorting cars by ID or name instead of preserving their original order.
4. Returning the original array when the requested ID is absent.
5. Returning null when a successful removal leaves an empty array.
6. Printing an ID from the original array and a name from the updated array.
7. Using the wrong output punctuation.
8. Ignoring the mismatch between the sample's requested ID and its printed output.

## 9. C# concepts used

- Classes, private fields and constructors.
- Getter/setter methods.
- Arrays of objects.
- `List<Car>` and `ToArray()`.
- `foreach` loops and conditional filtering.
- Boolean flags to track whether an item was removed.
- In-place ID updates through setters.
- Returning an array or null.
- Line-based input with `Console.ReadLine()`.

## 10. Verification

The regression suite checks the supplied removal scenario, missing IDs, removing the first or last car, and renumbering when original IDs are not consecutive. IPA35 must remain unverified until its .NET 8 build and regression tests complete successfully.
