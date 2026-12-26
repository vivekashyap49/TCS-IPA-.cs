# IPA06 — Rapid Response Team

**Original question:** [IPA6/IPA6.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA6/IPA6.txt)  
**C# implementation:** [IPA6.cs](IPA6.cs)

## 1. What the program must do

Create an `RRT` (Rapid Response Team) class with five attributes:

- `ticketNo` — integer ticket number
- `raisedBy` — person who raised the ticket
- `assignedTo` — person assigned to the ticket
- `priority` — integer priority value
- `project` — project to which the ticket belongs

Read four ticket records and then a project name. Return the ticket with the **highest priority** among tickets belonging to that project.

Important: a smaller number means a higher priority. Therefore, priority `1` is higher than priority `2`, and priority `2` is higher than priority `5`.

Project matching is case-insensitive. If no ticket belongs to the requested project, return `null` and print:

```text
No such ticket.
```

The question's prose writes this message as `No such Ticket`, but its sample output and original Java implementation use `No such ticket.`; this solution follows the sample and source implementation.

## 2. Understand the selection condition

A ticket is eligible only if its project matches the requested project:

```csharp
string.Equals(
    ticket.Project,
    p,
    StringComparison.OrdinalIgnoreCase)
```

Among eligible tickets, select the one with the smallest priority value:

```csharp
ticket.Priority < highestPriorityTicket.Priority
```

Both checks matter. A ticket from another project must not win even if it has priority 1.

## 3. Step-by-step algorithm

1. Initialize `highestPriorityTicket = null`.
2. Traverse the ticket array once using `foreach`.
3. Skip a null ticket defensively.
4. Compare its project with the requested project, ignoring case.
5. If the project does not match, continue to the next ticket.
6. If it matches and no eligible ticket has been selected yet, select it.
7. Otherwise, replace the selected ticket only when the current ticket has a smaller priority number.
8. Return the selected ticket. If none matched, the value remains `null`.

When two matching tickets have the same priority, this implementation keeps the first one in the input array. The question does not specify a tie-breaking rule; retaining the first match makes the result deterministic.

## 4. Dry run — original sample

Requested project: `AIG`

| Ticket no. | Project | Priority | Eligible? | Current best |
|---:|---|---:|---|---|
| 123 | Xperience | 3 | No | — |
| 234 | AIG | 1 | Yes | 234 (priority 1) |
| 345 | AIG | 2 | Yes | 234 (priority 1 remains higher) |
| 456 | AIG | 5 | Yes | 234 (priority 1 remains higher) |

The returned object is ticket 234.

Expected output:

```text
234
Sathish
Akshaya
```

If the requested project is `Xplore`, no ticket matches, so the output is:

```text
No such ticket.
```

## 5. Complexity analysis

Let (n) be the number of tickets.

| Measure | Complexity | Reason |
|---|---:|---|
| Time | (O(n)) | Each ticket is inspected once. |
| Extra space | (O(1)) | Only one reference to the current best ticket is maintained. |

The original Java solution builds a second array of matching tickets and sorts it. Sorting is unnecessary: one pass can find the minimum priority directly.

## 6. C# concepts used

- **Class and constructor:** `RRT` represents a ticket and initializes all five attributes.
- **Private fields:** The five backing fields are private, as required by the question.
- **Properties:** Public `get` and `set` accessors provide the required getters and setters in idiomatic C#.
- **Array of objects:** `RRT[]` stores the four ticket records.
- **foreach:** Visits every ticket without managing an index manually.
- **StringComparison.OrdinalIgnoreCase:** Compares project names without case sensitivity.
- **Null reference:** `null` indicates that no ticket matches the requested project.
- **Running minimum:** Keep the best-so-far ticket and update it only when a smaller priority is found.
- **Invariant parsing:** Reads integer fields consistently regardless of regional number formatting.

## 7. Common mistakes to avoid

1. **Choosing the largest priority number:** This reverses the rule. Smaller priority values represent higher priority.
2. **Searching across all projects:** First filter by the requested project; only then compare priorities.
3. **Case-sensitive project comparison:** `AIG`, `aig` and `Aig` must match.
4. **Sorting unnecessarily:** A single pass is enough to find the minimum priority.
5. **Returning only the ticket number:** The method must return the complete `RRT` object; `Main` then prints its ticket number, raised-by name and assignee.
6. **Printing object details after no match:** Check for `null` before accessing the returned object's properties.

## 8. Additional edge cases

- Requested project has one matching ticket: return that ticket.
- Several tickets match: return the one with the smallest priority number.
- A different project has a smaller priority number: ignore that ticket.
- Project name differs only by letter case: treat it as a match.
- Two matching tickets have equal priority: retain the first matching ticket in input order.
- No ticket matches the requested project: return `null` and print the not-found message.
