# IPA11 — Player Points

**Original question:** [IPA11/IPA11.txt](https://github.com/Arijit-SE/Java-Solutions-TCS-IPA-Questions/blob/main/IPA11/IPA11.txt)  
**C# implementation:** [IPA11.cs](IPA11.cs)

## 1. Problem summary

Create a `Player` class with four private attributes:

| Attribute | Type | Meaning |
|---|---|---|
| `playerId` | `int` | Unique player identifier |
| `skill` | `string` | Player's skill, such as Cricket or Football |
| `level` | `string` | Skill level, such as Basic or Intermediate |
| `points` | `int` | Points earned by the player |

The class needs a parameterized constructor and public getters/setters. In C#, properties with `get` and `set` provide this functionality.

The program reads four players, followed by a skill and a level. It performs two operations:

1. Calculate the sum of points for every player with the requested skill.
2. Find the player with the requested skill and level whose points are at least 20.

**Both skill and level comparisons must be case-insensitive.**

## 2. Important implementation decisions

- The question describes the model class as `Player`; the original Java file names it `PlayerIPA`. The C# rewrite uses the class name `Player` from the question.
- The Java method is called with the skill first and level second: `getPlayerBasedOnLevel(players, skill, level)`. The C# method preserves this order to match the source implementation and the order in which the main method reads the values.
- The original Java method returns an integer player ID (or zero), but the question explicitly requires returning the matching Player object or null. The C# rewrite follows the written requirement and returns `Player`.
- The threshold is inclusive: a player with exactly 20 points is eligible.

## 3. Method 1 — find points for a given skill

Method signature:

```csharp
public static int findPointsForGivenSkill(Player[] players, string skill)
```

### Logic

1. Return zero if the array is null or the requested skill is null/empty.
2. Initialize `totalPoints = 0`.
3. Traverse every player.
4. Compare the player's skill with the requested skill using `StringComparison.OrdinalIgnoreCase`.
5. If the skills match, add the player's points to the total.
6. Return the total after checking the entire array.

### Dry run using the original sample

Requested skill: `Cricket`

| Player ID | Skill | Level | Points | Included? |
|---:|---|---|---:|---|
| 101 | Cricket | Basic | 20 | Yes |
| 102 | Cricket | Intermediate | 25 | Yes |
| 111 | Football | Intermediate | 50 | No |
| 113 | BaseBall | Advanced | 100 | No |

Calculation:

[
20 + 25 = 45
]

The method returns 45, and the main method prints:

```text
45
```

If no player has the requested skill, the method returns zero and the main method prints:

```text
The given Skill is not available
```

## 4. Method 2 — get player based on level and skill

Method signature:

```csharp
public static Player getPlayerBasedOnLevel(
    Player[] players,
    string skill,
    string level)
```

A player is returned only if all three conditions are true:

1. Player skill matches the requested skill (case-insensitive).
2. Player level matches the requested level (case-insensitive).
3. Player points are greater than or equal to 20.

### Logic

1. Check for a null array or missing search values. Return null if any is invalid.
2. Traverse the player array.
3. Compare both skill and level using `StringComparison.OrdinalIgnoreCase`.
4. Check the eligibility threshold using `player.Points >= 20`.
5. Return the matching Player object.
6. If no player satisfies all three conditions, return null.

The question guarantees that no two players have the same skill and level combination, so at most one player can match.

### Dry run using the original sample

Requested skill: `Cricket`  
Requested level: `Intermediate`

- Player 101 has Cricket, but level is Basic — not a match.
- Player 102 has Cricket and Intermediate, with 25 points — all conditions match.
- The method returns Player 102.

The main method prints only the player's ID:

```text
102
```

If no eligible player is found, it prints:

```text
No player is available with specified level, skill and eligibility points
```

## 5. Complete original sample

Input:

```text
101
Cricket
Basic
20
102
Cricket
Intermediate
25
111
Football
Intermediate
50
113
BaseBall
Advanced
100
Cricket
Intermediate
```

Output:

```text
45
102
```

## 6. Complexity analysis

Let (n) be the number of players.

| Method | Time complexity | Extra space |
|---|---:|---:|
| `findPointsForGivenSkill` | (O(n)) | (O(1)) |
| `getPlayerBasedOnLevel` | (O(n)) | (O(1)) |

Both methods use a single traversal. The second method stops as soon as it finds the matching player.

## 7. C# concepts used

- **Class and object:** `Player` represents one player record.
- **Encapsulation:** The four attributes are private.
- **Parameterized constructor:** Initializes all four fields.
- **Properties:** `get` and `set` expose the private fields.
- **Array of objects:** `Player[]` stores the four records.
- **foreach:** Traverses all player objects.
- **Accumulator:** `totalPoints` adds points from matching players.
- **StringComparison.OrdinalIgnoreCase:** Compares strings without considering letter case.
- **Boolean conditions:** Combines skill, level and points eligibility.
- **null:** Represents the absence of an eligible player object.

## 8. Edge cases covered

- Skill exists in different letter cases: all matching players are included in the sum.
- Skill does not exist: return zero and print the skill-not-available message.
- Skill and level match, with exactly 20 points: the player is eligible.
- Skill and level match, but points are 19: the player is not eligible.
- Skill matches but level does not: return null.
- Level matches but skill does not: return null.
- Null array or empty search values passed directly to either method: return zero or null, as appropriate.

## 9. Common mistakes to avoid

1. Stopping after the first player when calculating total points; all players with the skill must be included.
2. Using case-sensitive comparison when the question requires case-insensitive searches.
3. Checking only skill or only level in the second method.
4. Using `> 20` instead of `>= 20`.
5. Returning the player ID from the method when the question asks for a Player object.
6. Printing the player's name or points when the required output is only the player ID.
7. Printing zero instead of the exact no-match message.
