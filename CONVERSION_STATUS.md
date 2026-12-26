# Conversion status

## Inventory verified against source tree

- Java source files in source repository: **126**
- Corresponding C# source files in this repository: **126**
- IPA Java source files converted: **55** (including the alternate IPA17 solution)
- Standalone Java practice programs converted: **71**
- Original question text files found: **56**
- IPA folders available in source: **IPA01–IPA09, IPA10–IPA46 and IPA48–IPA55**; IPA47 is absent.

## Question references and licensing

The original source repository has no visible licence file. To avoid republishing its question statements verbatim without a stated reuse licence, the matching .txt files in this repository contain direct links to the original question files. The original Java repository has not been modified.

## Conversion

The Java files were translated into C# and grouped in matching IPA folders or the Practice folder. A per-file Scanner compatibility helper supports common Java input patterns. Common array, string, formatting, and collection APIs were translated to their C# equivalents.

Targeted fixes were also made for identified issues, including:
- IPA8: sum all rooms for the month and return the second-highest-bill Hotel object.
- IPA23: return the matching Institution object and assign its calculated grade before printing.
- IPA10, IPA11, IPA12, IPA13, IPA14 and IPA15: align method return types and object handling with the question requirements.
- IPA41: share the input reader across withdrawal/deposit operations and update balances.
- IPA50: replace Java timestamp/exception APIs with C# equivalents.
- IPA52: correct the second-highest-salary boundary logic and department output.
- Practice programs: fix Java-only collection, character, array-copy, and stream API usages identified during review.
- Practice/avg.cs: return `-1` for a missing search value and handle missing lower/upper bounds correctly.
- IPA18: correct the VSWR setter so it accepts and assigns a value, and sort all matching antennas correctly in ascending VSWR order.
- IPA02: select the second-highest price for the requested brand rather than the first match.
- IPA03: handle fewer than two non-day-scholars and restrict the second-highest selection to eligible students.
- IPA32: read all four agencies and compare package type case-insensitively.
- IPA33: align newspaper detail labels with the sample output.
- IPA35: remove the requested car, return null when the ID is absent, and renumber remaining cars continuously.
- IPA50: preserve Java-style one-decimal formatting for balances and transferred amounts.

## Validation status

- A .NET 8 library project is included: TCS-IPA-CSharp.csproj.
- A GitHub Actions build workflow is included: .github/workflows/build.yml.
- GitHub Actions run [#66](https://github.com/vivekashyap49/.cs/actions/runs/50595421358) completed successfully on 20 December 2026 using .NET 8: **0 warnings and 0 errors**.
- The CI workflow executed **76 regression scenarios with 76 passes and 0 failures**, covering all 54 available IPA folders, including the alternate IPA17 solution, plus targeted no-match and boundary cases.
- All 71 standalone Practice programs are covered by functional regression tests; the current test count and latest CI verification are tracked in REWRITE_PROGRESS.md.
- IPA35's original question has an inconsistent sample: its sample input requests removal of car ID 1003, but the printed sample output still includes that car. The C# solution and regression test follow the stated requirement (remove the requested ID and renumber the remaining cars).
- IPA50's timestamp is generated at runtime, so the regression test checks transaction details and balance changes rather than expecting the fixed historical timestamp printed in the question.
- The temporary CI-validation pull request #1 was closed after the workflow was moved to and verified on `main`.


## Quality rewrite — started 26 December 2026

The existing Java-to-C# translations are being reviewed and rewritten incrementally rather than accepted as line-by-line ports.

- **IPA01:** rewritten in idiomatic C#; detailed guide added at `IPA01/SOLUTION.md`.
- **IPA01 verification:** complete .NET 8 repository build passed with 0 warnings and 0 errors; its sample and edge-case checks passed.
- **IPA02:** rewritten in idiomatic C#; detailed guide added at `IPA02/SOLUTION.md`. The original Java method returned the first brand match; the C# implementation follows the question and finds the second-highest matching object in one pass.
- **IPA03:** rewritten in idiomatic C#; detailed guide added at `IPA03/SOLUTION.md`. The source question's null-condition sentence conflicts with its stated second-highest non-day-scholar requirement; the implementation follows the method objective and sample-consistent interpretation.
- **IPA04:** rewritten in idiomatic C#; detailed guide added at `IPA04/SOLUTION.md`. Maximum-pincode and address searches are separate, linear-time methods.
- **IPA05:** rewritten in idiomatic C#; detailed guide added at `IPA05/SOLUTION.md`. The method sums room counts for every motel with a case-insensitive cab-facility match and strictly more than five rooms.
- **IPA06:** rewritten in idiomatic C#; detailed guide added at `IPA06/SOLUTION.md`. The method finds the matching project's ticket with the smallest priority value in one pass; project matching is case-insensitive.
- **IPA07:** rewritten in idiomatic C#; detailed guide added at `IPA07/SOLUTION.md`. Implements the requested `Solution.transferCustomerCircle` method, updates matching SIM objects, and returns them sorted by rate per second in descending order. It also retains a compatibility wrapper for the source Java method name.
- **IPA08:** rewritten in idiomatic C#; detailed guide added at `IPA08/SOLUTION.md`. Fixes the monthly aggregation early return, compares the exact month token case-insensitively, and selects the second-highest matching Hotel by `totalBill` in one pass.
- **IPA09:** rewritten in idiomatic C#; detailed guide added at `IPA09/SOLUTION.md`. Enforces case-sensitive title search, returns every book tied at the maximum price to preserve the supplied sample, and prints the required no-match message.
- **IPA10:** rewritten in idiomatic C#; detailed guide added at `IPA10/SOLUTION.md`. Counts employees using company transport in an exact case-sensitive branch and finds the second-highest rating among non-transport users in one pass.
- **IPA11:** rewritten in idiomatic C#; detailed guide added at `IPA11/SOLUTION.md`. Sums all players with a case-insensitive skill match and returns the matching Player object only when both skill and level match and points are at least 20.
- **IPA12:** rewritten in idiomatic C#; detailed guide added at `IPA12/SOLUTION.md`. Collects all prices for a case-insensitive disease match, sorts them in ascending order, retains duplicate prices, and returns null when no medicine matches.
- **IPA13:** rewritten in idiomatic C#; detailed guide added at `IPA13/SOLUTION.md`. Sums passed tests for a case-insensitive environment match and assigns `A1`/`B2` to the first matching brand. The guide documents the discrepancy between the question's singular-object return type and the Java source's array return type.
- **IPA14:** rewritten in idiomatic C#; detailed guide added at `IPA14/SOLUTION.md`. Returns all movies matching the requested genre case-insensitively, preserves input order, and classifies each movie using the strict greater-than-80,000,000 budget threshold. The guide documents the discrepancy between the question's `Movie[]` return type and the Java source's `String[]` return type.
- **IPA15:** rewritten in idiomatic C#; detailed guide added at `IPA15/SOLUTION.md`. Sums every case-insensitive brand match and returns a `Phone` object only when the requested OS matches case-insensitively and price is at least 50,000. The guide documents both discrepancies in the Java implementation: returning an integer instead of the required object, and the differing no-brand message.
- **Current verification:** .NET 8 build passed with 0 warnings and 0 errors; 126 regression scenarios passed with 0 failures in GitHub Actions run [#51975919596](https://github.com/vivekashyap49/TCS-IPA-.cs/actions/runs/51975919596).
- **Standalone Practice programs:** all 71 have been individually reviewed against the source Java files and are covered by automated regression tests. See REWRITE_PROGRESS.md for the current test baseline. Remaining IPA solutions are still pending individual review and rewrite.
- Progress tracker: [REWRITE_PROGRESS.md](REWRITE_PROGRESS.md).

The source Java repository is used only as the question and behaviour reference. Its files are not modified.
