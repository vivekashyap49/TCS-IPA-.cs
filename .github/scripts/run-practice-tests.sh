#!/usr/bin/env bash
set -euo pipefail

PASS_COUNT=0
FAIL_COUNT=0

run_case() {
    local name="$1"
    local source_file="$2"
    local expected="$3"
    local temp_dir input_file actual

    temp_dir="$(mktemp -d)"
    cat > "$temp_dir/PracticeTest.csproj" <<'EOF'
<Project Sdk="Microsoft.NET.Sdk">
  <PropertyGroup>
    <OutputType>Exe</OutputType>
    <TargetFramework>net8.0</TargetFramework>
    <ImplicitUsings>enable</ImplicitUsings>
    <Nullable>disable</Nullable>
  </PropertyGroup>
</Project>
EOF
    cp "$source_file" "$temp_dir/Program.cs"

    if grep -q "Practice_Common" "$source_file"; then
        cp Practice/PracticeInput.cs "$temp_dir/PracticeInput.cs"
    fi

    input_file="$temp_dir/input.txt"
    cat > "$input_file"

    if ! actual="$(dotnet run --project "$temp_dir/PracticeTest.csproj" --configuration Release --verbosity quiet < "$input_file" 2>&1)"; then
        echo "FAIL: $name (execution/compile error)"
        printf '%s\n' "$actual" | tail -20
        FAIL_COUNT=$((FAIL_COUNT + 1))
    elif [[ "$actual" != "$expected" ]]; then
        echo "FAIL: $name (output mismatch)"
        printf 'EXPECTED:\n%s\nACTUAL:\n%s\n' "$expected" "$actual"
        FAIL_COUNT=$((FAIL_COUNT + 1))
    else
        echo "PASS: $name"
        PASS_COUNT=$((PASS_COUNT + 1))
    fi

    rm -rf "$temp_dir"
}

run_case "Armstrong three-digit sample" "Practice/Armstrong.cs" "Yes, the number is an Armstrong number." <<'INPUT'
153
INPUT

run_case "Armstrong four-digit number" "Practice/Armstrong.cs" "Yes, the number is an Armstrong number." <<'INPUT'
9474
INPUT

run_case "Non-Armstrong number" "Practice/Armstrong.cs" "No, the number is not an Armstrong number." <<'INPUT'
123
INPUT

run_case "Calculator addition" "Practice/Calculator.cs" "Enter 1st number: Enter 2nd number: Enter operator: 4 + 5 = 9" <<'INPUT'
4
5
+
INPUT

run_case "Calculator division by zero" "Practice/Calculator.cs" "Enter 1st number: Enter 2nd number: Enter operator: Cannot divide by zero" <<'INPUT'
10
0
/
INPUT

run_case "Character run compression" "Practice/CharRepeat.cs" "a2b3c2" <<'INPUT'
aabbbcc
INPUT

run_case "Character run compression accepts empty input" "Practice/CharRepeat.cs" "" <<'INPUT'
INPUT

run_case "Uppercase count excludes ASCII bracket" "Practice/Count_UpperCase.cs" "2" <<'INPUT'
AZ[
INPUT

run_case "Vowel-starting words handle repeated whitespace" "Practice/Count_Word_Vowel.cs" "3" <<'INPUT'
I  am    here
INPUT

run_case "Initials handle repeated spaces and tabs" "Practice/FirstLetterOfEachWord.cs" "KGEC" <<'INPUT'
Kalyani   Govt.	Eng. College
INPUT

run_case "Set intersection removes duplicates" "Practice/IntersectionOfSet.cs" $'Set 1 :\n1 : 2 : 3 : 4 : Set 2 :\n1 : 2 : 3 : 4 : 5 : The intersection of the two sets : [1, 3]' <<'INPUT'
1
1
2
3
1
1
3
4
5
INPUT

run_case "Minimum and maximum include negative values" "Practice/Large_Small.cs" $'Enter the number of integers: Enter integer 1: Enter integer 2: Enter integer 3: Enter integer 4: Enter integer 5: Smallest integer: -5\nLargest integer: 20' <<'INPUT'
5
10
-5
20
0
15
INPUT

run_case "Empty integer list is handled" "Practice/Large_Small.cs" "Enter the number of integers: No integers entered" <<'INPUT'
0
INPUT

run_case "Merge comma-separated strings without brackets" "Practice/Marge.cs" "Arijit, Ghosh, Pop:Mom" <<'INPUT'
Arijit,Ghosh
Pop:Mom
INPUT

run_case "Maximum prime from both matrix diagonals" "Practice/MaxPrimeDiaMatrix.cs" $'Enter number of rows : \nEnter number of columns : \nMax Prime : 7' <<'INPUT'
3
3
7 8 9
4 5 6
1 2 3
INPUT

run_case "Diagonal matrix with no prime values" "Practice/MaxPrimeDiaMatrix.cs" $'Enter number of rows : \nEnter number of columns : \nMax Prime : 0' <<'INPUT'
2
2
1 4
6 8
INPUT

run_case "Second-lowest distinct salary returns every tie" "Practice/2nd_Lowest_Salary/Solution.cs" $'2#B\n3#C\n2' <<'INPUT'
4
1
A
25
M
100
2
B
30
F
200
3
C
35
M
200
4
D
30
F
300
30
INPUT

run_case "Second-lowest salary is null when all salaries tie" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\n2' <<'INPUT'
2
1
A
25
M
100
2
B
25
F
100
25
INPUT

echo "========================================"
echo "Practice regression summary: $PASS_COUNT passed, $FAIL_COUNT failed"
if [[ "$FAIL_COUNT" -gt 0 ]]; then
    exit 1
fi
