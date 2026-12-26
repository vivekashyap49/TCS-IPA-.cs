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
I  am    egg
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

run_case "Second-lowest salary matches the original sample" "Practice/2nd_Lowest_Salary/Solution.cs" $'103#Alex\n2' <<'INPUT'
4
101
John
30
M
10000.00
102
Samantha
25
F
15000.00
103
Alex
28
M
12000.00
104
Lisa
30
F
15000.00
30
INPUT

run_case "Second-lowest distinct salary returns all tied employees" "Practice/2nd_Lowest_Salary/Solution.cs" 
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

run_case "Second-lowest distinct salary skips duplicate minimum values and returns ties" "Practice/2nd_Lowest_Salary/Solution.cs" 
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
100
3
C
35
M
200
4
D
30
F
200
30
INPUT

run_case "Second-lowest salary returns null for one employee" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\n1' <<'INPUT'
1
1
A
25
M
100
25
INPUT

run_case "Second-lowest salary returns null for an empty employee list" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\nNo employee found for the given age' <<'INPUT'
0
25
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


run_case "Missing numbers are found even when input is unsorted" "Practice/Missing.cs" "3 5 6 7 10 13" <<'INPUT'
14 1 4 2 8 9 11 12
INPUT

repeat_input="Hello@123World456"
repeat_expected="The array conversion: [Hello, @, 123, World, 456]"
repeat_expected+=$'\n'
for ((i = 0; i < 8; i++)); do
    repeat_expected+="$repeat_input"
done
run_case "Repeat count uses one-based numeric-token positions" "Practice/RepeatString.cs" "$repeat_expected" <<'INPUT'
Hello@123World456
INPUT

run_case "RepeatString preserves whitespace as a punctuation token" "Practice/RepeatString.cs" $'The array conversion: [A,   , 12,  , B]\nA  12 BA  12 BA  12 B' <<'INPUT'
A  12 B
INPUT

run_case "Vehicle wheel calculation valid case" "Practice/practice1.cs" $'Value of V :Value of W :FW = 5\nTW = 5' <<'INPUT'
10
30
INPUT

run_case "Vehicle wheel calculation rejects impossible wheel count" "Practice/practice1.cs" "Value of V :Value of W :Invalid input" <<'INPUT'
1
100
INPUT

run_case "Cruise guest count calculates maximum occupancy" "Practice/practice3.cs" $'Enter number of time : Entry 1:Entry 2:Entry 3:Leave 1:Leave 2:Leave 3:7 4 9 \nMaximum number of guests on cruise at an instance : 9' <<'INPUT'
3
10
5
7
3
8
2
INPUT

run_case "Cruise guest count rejects zero time points" "Practice/practice3.cs" "Enter number of time : Invalid input" <<'INPUT'
0
INPUT

run_case "Company handles zero employees without indexing an empty array" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nAverage salary: 0.0\nMax salary: 0.0\nEmployees with designation: ' <<'INPUT'
Acme
0
Manager
INPUT

run_case "Company sample calculates averages and filters designation case-insensitively" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nEmployee 1:\nEnter id: Enter name: Enter designation: Enter salary: Employee 2:\nEnter id: Enter name: Enter designation: Enter salary: Employee 3:\nEnter id: Enter name: Enter designation: Enter salary: Average salary: 4500.0\nMax salary: 5000.0\nEmployees with designation: ID: 102, Name: Jane Doe, Designation: Engineer, Salary: 4000.0\nID: 103, Name: Bob Johnson, Designation: Engineer, Salary: 4500.0' <<'INPUT'
ABC Company
3
101
John Smith
Manager
5000
102
Jane Doe
Engineer
4000
103
Bob Johnson
Engineer
4500
eNgInEeR
INPUT

run_case "Uppercase word search handles repeated spaces" "Practice/Find_UpperCase.cs" $'The words starts with capital letter: \nThe\nBrown\nFox' <<'INPUT'
The  quick Brown   Fox jumps over the lazy dog
INPUT

run_case "First and last letter check handles repeated spaces" "Practice/Same_1st_2nd_Letter.cs" "2" <<'INPUT'
Anna  asked about  Ginseng recipe
INPUT

run_case "Last character extraction handles leading and trailing spaces" "Practice/LastChar.cs" "itge" <<'INPUT'
  Kalyani Government Engineering College  
INPUT

run_case "Palindrome word search ignores repeated whitespace" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nnitin\nI\nmalayalam\nThe number of palindrom words: 3' <<'INPUT'
My  name is nitin and I can speak malayalam
INPUT

run_case "Palindrome word search reports no-match message" "Practice/Palindrome_in_String.cs" $'Enter a string: \nNo such palindrom words' <<'INPUT'
This is not one
INPUT

run_case "Palindrome word search preserves case and punctuation" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nlevel\nThe number of palindrom words: 1' <<'INPUT'
Madam madam, level
INPUT

run_case "Player with zero runs is still a valid match" "Practice/PlayerIPA.cs" $'0\n4\n2' <<'INPUT'
1
A
0
Batsman
Test
2
B
10
Batsman
ODI
3
C
5
Bowler
Test
4
D
20
Batsman
ODI
Batsman
ODI
INPUT

run_case "Player search preserves original no-match message" "Practice/PlayerIPA.cs" $'No such player\nNo Player with given match Type' <<'INPUT'
1
A
10
Batsman
Test
2
B
20
Bowler
ODI
3
C
30
Batsman
Test
4
D
40
Bowler
ODI
Keeper
T20
INPUT

run_case "Maximum prime in diagonals excludes one and finds 13" "Practice/MaximumPrimeInDiagMatrix.cs" $'Enter number of row/column :[8, 7, 4]\n[12, 7, 13, 8, 7, 4]\n[7, 13, 7]\nThe maximum prime : 13' <<'INPUT'
3
12 4 8
5 7 6
4 8 13
INPUT


run_case "Perfect number six" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
6
INPUT

run_case "Zero is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
0
INPUT

run_case "Negative odd number reverses with its sign" "Practice/Odd_Reverse.cs" "The reverse of the number : -321" <<'INPUT'
-123
INPUT

run_case "Even number is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
234
INPUT

run_case "Repeated digit sum handles negative values" "Practice/RepeatedSum_Digit.cs" "6" <<'INPUT'
-195
INPUT

run_case "Number extraction reads the supplied input string" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Divisibility by three handles negative input" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Even digit sum ignores a leading minus sign" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 12" <<'INPUT'
-123456
INPUT

run_case "Prime digit count ignores a negative sign" "Practice/CountPrime.cs" "3" <<'INPUT'
-257
INPUT

run_case "Sum of first 100000 natural numbers uses wide arithmetic" "Practice/Sum_Upto_n.cs" "5000050000" <<'INPUT'
100000
INPUT

run_case "Sum of natural numbers for a non-positive limit is zero" "Practice/Sum_Upto_n.cs" "0" <<'INPUT'
-5
INPUT


run_case "Perfect number 28" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
28
INPUT

run_case "Non-perfect number 12" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
12
INPUT

run_case "One is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
1
INPUT

run_case "Reverse odd positive integer" "Practice/Odd_Reverse.cs" "The reverse of the number : 531" <<'INPUT'
135
INPUT

run_case "Even integer is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
246
INPUT

run_case "Repeated digit sum" "Practice/RepeatedSum_Digit.cs" "2" <<'INPUT'
9875
INPUT

run_case "Repeated digit sum supports long minimum value" "Practice/RepeatedSum_Digit.cs" "8" <<'INPUT'
-9223372036854775808
INPUT

run_case "Sum contiguous numbers in mixed text" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Sum of digits divisible by three for a negative integer" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Count prime digits" "Practice/CountPrime.cs" "4" <<'INPUT'
a235789
INPUT

run_case "Maximum ASCII character" "Practice/MaximumAscii.cs" "t" <<'INPUT'
Arijit
INPUT

run_case "Maximum ASCII handles empty input" "Practice/MaximumAscii.cs" "NA" <<'INPUT'
INPUT

run_case "Smallest character" "Practice/Smallest_Character.cs" "a" <<'INPUT'
arijit
INPUT

run_case "Smallest character handles empty input" "Practice/Smallest_Character.cs" "NA" <<'INPUT'
INPUT

run_case "Find first index of character" "Practice/IndexNumber_Calculate.cs" "1" <<'INPUT'
Carrot
a
INPUT

run_case "Missing character index returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot
z
INPUT

run_case "Empty character index input returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot

INPUT

run_case "Character occurrence count" "Practice/charCount.cs" "2" <<'INPUT'
Priyanka
a
INPUT

run_case "Missing character occurrence returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka
z
INPUT

run_case "Empty character count target returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka

INPUT

run_case "Sum even integers including negatives" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [10, 15, 20, 25]\nSum of even numbers in the array: 30' <<'INPUT'
4
10 15 20 25
INPUT

run_case "Negative even integer array sum" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [-4, -3, 2]\nSum of even numbers in the array: -2' <<'INPUT'
3
-4 -3 2
INPUT

run_case "Sum up to ten" "Practice/Sum_Upto_n.cs" "55" <<'INPUT'
10
INPUT

run_case "Sum with a large supported input uses a wide accumulator" "Practice/Sum_Upto_n.cs" "2000001000000" <<'INPUT'
2000000
INPUT

run_case "First non-repeated character" "Practice/First_NonRepeated_Char.cs" "n" <<'INPUT'
minimum
INPUT

run_case "No non-repeated character prints empty output" "Practice/First_NonRepeated_Char.cs" "" <<'INPUT'
aabb
INPUT

run_case "Prefix before first repeated character" "Practice/First_Longest_Nonrepeated_Substring.cs" "Arij" <<'INPUT'
Arijit
INPUT

run_case "Unique input remains unchanged" "Practice/First_Longest_Nonrepeated_Substring.cs" "abc" <<'INPUT'
abc
INPUT


run_case "Characters at zero-based odd indexes" "Practice/Character_odd_place.cs" "rjt" <<'INPUT'
Arijit
INPUT

run_case "Words with consecutive vowels" "Practice/Consecutive2vowels.cs" "2" <<'INPUT'
I enjoy eating spaghetti and meatballs for dinner
INPUT

run_case "Consonants at one-based odd positions" "Practice/Consonent_OddPosition.cs" "hs" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Count vowels consonants and digits" "Practice/CountVowel.cs" $'Vowel : 3\nConsonant : 7\nNumber : 3' <<'INPUT'
Hello World 123!
INPUT

run_case "Count lowercase letters" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt
INPUT

run_case "Lowercase count ignores uppercase and punctuation" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt-123!
INPUT

run_case "Count words with repeated spaces and tabs" "Practice/Count_Word.cs" "Number of word : 4" <<'INPUT'
Kalyani  Government	Engineering College
INPUT

run_case "Fibonacci numbers up to twenty" "Practice/Fibonacci.cs" "0 1 1 2 3 5 8 13" <<'INPUT'
20
INPUT

run_case "Fibonacci includes zero limit" "Practice/Fibonacci.cs" "0" <<'INPUT'
0
INPUT

run_case "Find word count ignores punctuation but remains case sensitive" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 2" <<'INPUT'
Home, Sweet Home! home.
Home
INPUT

run_case "Find word count does not match different casing" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 0" <<'INPUT'
Home, Sweet Home! home.
HOME
INPUT

run_case "Split sentence into non-empty words" "Practice/IPA_practice1.cs" $'Kalyani\nGovt\nEng\nCollege' <<'INPUT'
Kalyani   Govt Eng College
INPUT

run_case "Find largest word" "Practice/LargestWord.cs" "The largest string is: funny" <<'INPUT'
He is so funny boy
INPUT

run_case "Find majority element" "Practice/Majority.cs" "The element : 2" <<'INPUT'
7
1 2 3 2 2 2 5
INPUT

run_case "No majority element" "Practice/Majority.cs" "There are no elements" <<'INPUT'
4
1 2 3 4
INPUT

run_case "Character frequencies preserve first appearance order" "Practice/Occurance.cs" $'b: 1\na: 3\nn: 2' <<'INPUT'
banana
INPUT

run_case "Character frequencies ignore whitespace" "Practice/Occurance.cs" $'a: 2\nb: 1' <<'INPUT'
a  b a
INPUT

run_case "Palindrome string" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
pop
INPUT

run_case "Palindrome check is case sensitive" "Practice/Palindrome.cs" "None" <<'INPUT'
Papa
INPUT

run_case "Empty string is a palindrome" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
INPUT

run_case "Positive perfect square" "Practice/PerfectSquareOrNot.cs" "Perfect Square" <<'INPUT'
49
INPUT

run_case "Negative number is not a perfect square" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
-4
INPUT

run_case "Large non-square integer" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
2147483647
INPUT


run_case "Remove consecutive duplicate characters" "Practice/Remove2ConsecutiveLetter.cs" "abcdef" <<'INPUT'
abbcddeff
INPUT

run_case "Remove all occurrences of a character" "Practice/RemoveLetter.cs" "Arjt" <<'INPUT'
Arijit
i
INPUT

run_case "Remove letter with empty target leaves input unchanged" "Practice/RemoveLetter.cs" "Arijit" <<'INPUT'
Arijit

INPUT

run_case "Remove duplicate characters preserving first appearance" "Practice/Remove_Duplicate.cs" "New string removing Duplicates : Arijt Ghos" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Remove vowels from a sentence" "Practice/Remove_Vowel.cs" "rjt Ghsh" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Decode single digit repetition counts" "Practice/RepeatedNumber.cs" "aabbbc" <<'INPUT'
a2b3c1
INPUT

run_case "Decode multi-digit repetition counts" "Practice/RepeatedNumber.cs" "aaaaaaaaaaaab" <<'INPUT'
a12b1
INPUT

run_case "Reverse a string" "Practice/ReverseString.cs" "tijirA" <<'INPUT'
Arijit
INPUT

run_case "Group employees by city preserving city order" "Practice/Set_Employees_By_Location.cs" $'Number of Employee: 1> Enter name: Enter city: 2> Enter name: Enter city: 3> Enter name: Enter city: Kolkata: A,C\nBengaluru: B' <<'INPUT'
3
A
Kolkata
B
Bengaluru
C
Kolkata
INPUT

run_case "Sort books by ascending price and preserve equal-price order" "Practice/SortBookByPrice.cs" $'2 B AuthorB 10.0\n3 C AuthorC 20.0\n4 D AuthorD 20.0\n1 A AuthorA 30.0' <<'INPUT'
1
A
AuthorA
30
2
B
AuthorB
10
3
C
AuthorC
20
4
D
AuthorD
20
INPUT


run_case "Parse ISBN-13 groups using the supplied sample" "Practice/Split.cs" $'Enter ISBN: \nGSI Prefix: 978\nGroup Identifier: 0\nPublisher Code: 13\nItem Number: 110362\nCheck Digit: 8' <<'INPUT'
978-0-13-110362-8
INPUT

run_case "Reject malformed ISBN group layout" "Practice/Split.cs" $'Enter ISBN: \nInvalid ISBN' <<'INPUT'
978-0-13-110362-88
INPUT

run_case "Sum even values from five integers on separate lines" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10
5
20
8
13
INPUT

run_case "Sum even values accepts one-line input" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10 5 20 8 13
INPUT

run_case "Sum prime digits and ignore a leading minus sign" "Practice/Sum_Prime_Digits.cs" "Sum of the prime digits: 17" <<'INPUT'
-2345678910
INPUT

run_case "No prime digits returns message" "Practice/Sum_Prime_Digits.cs" "No prime digits found" <<'INPUT'
18049
INPUT

run_case "Unique characters preserve first appearance in lowercase" "Practice/UniqueCharacters.cs" "xperinc" <<'INPUT'
xperience
INPUT

run_case "Average values between two present limits" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
1
4
INPUT

run_case "Average limits work when supplied in reverse order" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
4
1
INPUT

run_case "Average with adjacent limits reports no interior elements" "Practice/avg.cs" "No elements between limits" <<'INPUT'
3
1 2 3
1
2
INPUT

run_case "Even digit count threshold is true" "Practice/evencheck.cs" "True" <<'INPUT'
2468
INPUT

run_case "Even digit count below threshold is false" "Practice/evencheck.cs" "False" <<'INPUT'
12345
INPUT

run_case "Even digit count handles negative numbers" "Practice/evencheck.cs" "True" <<'INPUT'
-246
INPUT

run_case "Even digit count rejects non-numeric characters" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
24a6
INPUT

run_case "Even digit count rejects a misplaced sign" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
1-2
INPUT

run_case "Even digit count rejects a sign without digits" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
+
INPUT

run_case "Count star and hash difference" "Practice/practice2.cs" "1" <<'INPUT'
***##
INPUT

run_case "Multiplication table through requested limit" "Practice/table.cs" $'3 x 1 = 3\n3 x 2 = 6\n3 x 3 = 9\n3 x 4 = 12\n3 x 5 = 15' <<'INPUT'
3 5
INPUT

run_case "Footwear count and second-highest brand price" "Practice/test.cs" $'4\n200' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Nike
INPUT

run_case "Footwear brand missing is handled" "Practice/test.cs" $'4\nBrand not available' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Puma
INPUT

run_case "Sort three names in dictionary order" "Practice/SortingName.cs" $'Arijit\nArnab\nMinaz' <<'INPUT'
Arijit
Minaz
Arnab
INPUT

run_case "Count spaces and non-space characters" "Practice/Space_Count.cs" $'Number of space : 3\nNumber of character : 14' <<'INPUT'
Arijit is bad boy
INPUT

run_case "Convert a string into a character array" "Practice/StringToArray.cs" "[A, r, i, j, i, t]" <<'INPUT'
Arijit
INPUT

run_case "Sum even digits in a number string" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 20" <<'INPUT'
1234567890
INPUT


# Additional edge cases for the remaining one-scenario Practice programs.
run_case "Uppercase counter recognises uppercase Unicode letters" "Practice/Count_UpperCase.cs" "3" <<'INPUT'
AZÉ
INPUT

run_case "Vowel-starting word counter reports no match" "Practice/Count_Word_Vowel.cs" "No such words" <<'INPUT'
rhythm !!! sky
INPUT

run_case "Initial extraction handles an empty sentence" "Practice/FirstLetterOfEachWord.cs" "" <<'INPUT'

INPUT

run_case "Set intersection returns an empty result when disjoint" "Practice/IntersectionOfSet.cs" 
echo "Practice regression summary: $PASS_COUNT passed, $FAIL_COUNT failed"
if [[ "$FAIL_COUNT" -gt 0 ]]; then
    exit 1
fi
2#B\n3#C\n2' <<'INPUT'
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

run_case "Second-lowest distinct salary skips duplicate minimum values" "Practice/2nd_Lowest_Salary/Solution.cs" $'3#C\n2' <<'INPUT'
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
100
3
C
35
M
200
4
D
30
F
200
30
INPUT

run_case "Second-lowest salary returns null for one employee" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\n1' <<'INPUT'
1
1
A
25
M
100
25
INPUT

run_case "Second-lowest salary returns null for an empty employee list" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\nNo employee found for the given age' <<'INPUT'
0
25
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


run_case "Missing numbers are found even when input is unsorted" "Practice/Missing.cs" "3 5 6 7 10 13" <<'INPUT'
14 1 4 2 8 9 11 12
INPUT

repeat_input="Hello@123World456"
repeat_expected="The array conversion: [Hello, @, 123, World, 456]"
repeat_expected+=$'\n'
for ((i = 0; i < 8; i++)); do
    repeat_expected+="$repeat_input"
done
run_case "Repeat count uses one-based numeric-token positions" "Practice/RepeatString.cs" "$repeat_expected" <<'INPUT'
Hello@123World456
INPUT

run_case "RepeatString preserves whitespace as a punctuation token" "Practice/RepeatString.cs" $'The array conversion: [A,   , 12,  , B]\nA  12 BA  12 BA  12 B' <<'INPUT'
A  12 B
INPUT

run_case "Vehicle wheel calculation valid case" "Practice/practice1.cs" $'Value of V :Value of W :FW = 5\nTW = 5' <<'INPUT'
10
30
INPUT

run_case "Vehicle wheel calculation rejects impossible wheel count" "Practice/practice1.cs" "Value of V :Value of W :Invalid input" <<'INPUT'
1
100
INPUT

run_case "Cruise guest count calculates maximum occupancy" "Practice/practice3.cs" $'Enter number of time : Entry 1:Entry 2:Entry 3:Leave 1:Leave 2:Leave 3:7 4 9 \nMaximum number of guests on cruise at an instance : 9' <<'INPUT'
3
10
5
7
3
8
2
INPUT

run_case "Cruise guest count rejects zero time points" "Practice/practice3.cs" "Enter number of time : Invalid input" <<'INPUT'
0
INPUT

run_case "Company handles zero employees without indexing an empty array" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nAverage salary: 0.0\nMax salary: 0.0\nEmployees with designation: ' <<'INPUT'
Acme
0
Manager
INPUT

run_case "Company sample calculates averages and filters designation case-insensitively" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nEmployee 1:\nEnter id: Enter name: Enter designation: Enter salary: Employee 2:\nEnter id: Enter name: Enter designation: Enter salary: Employee 3:\nEnter id: Enter name: Enter designation: Enter salary: Average salary: 4500.0\nMax salary: 5000.0\nEmployees with designation: ID: 102, Name: Jane Doe, Designation: Engineer, Salary: 4000.0\nID: 103, Name: Bob Johnson, Designation: Engineer, Salary: 4500.0' <<'INPUT'
ABC Company
3
101
John Smith
Manager
5000
102
Jane Doe
Engineer
4000
103
Bob Johnson
Engineer
4500
eNgInEeR
INPUT

run_case "Uppercase word search handles repeated spaces" "Practice/Find_UpperCase.cs" $'The words starts with capital letter: \nThe\nBrown\nFox' <<'INPUT'
The  quick Brown   Fox jumps over the lazy dog
INPUT

run_case "First and last letter check handles repeated spaces" "Practice/Same_1st_2nd_Letter.cs" "2" <<'INPUT'
Anna  asked about  Ginseng recipe
INPUT

run_case "Last character extraction handles leading and trailing spaces" "Practice/LastChar.cs" "itge" <<'INPUT'
  Kalyani Government Engineering College  
INPUT

run_case "Palindrome word search ignores repeated whitespace" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nnitin\nI\nmalayalam\nThe number of palindrom words: 3' <<'INPUT'
My  name is nitin and I can speak malayalam
INPUT

run_case "Palindrome word search reports no-match message" "Practice/Palindrome_in_String.cs" $'Enter a string: \nNo such palindrom words' <<'INPUT'
This is not one
INPUT

run_case "Palindrome word search preserves case and punctuation" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nlevel\nThe number of palindrom words: 1' <<'INPUT'
Madam madam, level
INPUT

run_case "Player with zero runs is still a valid match" "Practice/PlayerIPA.cs" $'0\n4\n2' <<'INPUT'
1
A
0
Batsman
Test
2
B
10
Batsman
ODI
3
C
5
Bowler
Test
4
D
20
Batsman
ODI
Batsman
ODI
INPUT

run_case "Player search preserves original no-match message" "Practice/PlayerIPA.cs" $'No such player\nNo Player with given match Type' <<'INPUT'
1
A
10
Batsman
Test
2
B
20
Bowler
ODI
3
C
30
Batsman
Test
4
D
40
Bowler
ODI
Keeper
T20
INPUT

run_case "Maximum prime in diagonals excludes one and finds 13" "Practice/MaximumPrimeInDiagMatrix.cs" $'Enter number of row/column :[8, 7, 4]\n[12, 7, 13, 8, 7, 4]\n[7, 13, 7]\nThe maximum prime : 13' <<'INPUT'
3
12 4 8
5 7 6
4 8 13
INPUT


run_case "Perfect number six" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
6
INPUT

run_case "Zero is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
0
INPUT

run_case "Negative odd number reverses with its sign" "Practice/Odd_Reverse.cs" "The reverse of the number : -321" <<'INPUT'
-123
INPUT

run_case "Even number is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
234
INPUT

run_case "Repeated digit sum handles negative values" "Practice/RepeatedSum_Digit.cs" "6" <<'INPUT'
-195
INPUT

run_case "Number extraction reads the supplied input string" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Divisibility by three handles negative input" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Even digit sum ignores a leading minus sign" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 12" <<'INPUT'
-123456
INPUT

run_case "Prime digit count ignores a negative sign" "Practice/CountPrime.cs" "3" <<'INPUT'
-257
INPUT

run_case "Sum of first 100000 natural numbers uses wide arithmetic" "Practice/Sum_Upto_n.cs" "5000050000" <<'INPUT'
100000
INPUT

run_case "Sum of natural numbers for a non-positive limit is zero" "Practice/Sum_Upto_n.cs" "0" <<'INPUT'
-5
INPUT


run_case "Perfect number 28" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
28
INPUT

run_case "Non-perfect number 12" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
12
INPUT

run_case "One is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
1
INPUT

run_case "Reverse odd positive integer" "Practice/Odd_Reverse.cs" "The reverse of the number : 531" <<'INPUT'
135
INPUT

run_case "Even integer is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
246
INPUT

run_case "Repeated digit sum" "Practice/RepeatedSum_Digit.cs" "2" <<'INPUT'
9875
INPUT

run_case "Repeated digit sum supports long minimum value" "Practice/RepeatedSum_Digit.cs" "8" <<'INPUT'
-9223372036854775808
INPUT

run_case "Sum contiguous numbers in mixed text" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Sum of digits divisible by three for a negative integer" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Count prime digits" "Practice/CountPrime.cs" "4" <<'INPUT'
a235789
INPUT

run_case "Maximum ASCII character" "Practice/MaximumAscii.cs" "t" <<'INPUT'
Arijit
INPUT

run_case "Maximum ASCII handles empty input" "Practice/MaximumAscii.cs" "NA" <<'INPUT'
INPUT

run_case "Smallest character" "Practice/Smallest_Character.cs" "a" <<'INPUT'
arijit
INPUT

run_case "Smallest character handles empty input" "Practice/Smallest_Character.cs" "NA" <<'INPUT'
INPUT

run_case "Find first index of character" "Practice/IndexNumber_Calculate.cs" "1" <<'INPUT'
Carrot
a
INPUT

run_case "Missing character index returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot
z
INPUT

run_case "Empty character index input returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot

INPUT

run_case "Character occurrence count" "Practice/charCount.cs" "2" <<'INPUT'
Priyanka
a
INPUT

run_case "Missing character occurrence returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka
z
INPUT

run_case "Empty character count target returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka

INPUT

run_case "Sum even integers including negatives" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [10, 15, 20, 25]\nSum of even numbers in the array: 30' <<'INPUT'
4
10 15 20 25
INPUT

run_case "Negative even integer array sum" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [-4, -3, 2]\nSum of even numbers in the array: -2' <<'INPUT'
3
-4 -3 2
INPUT

run_case "Sum up to ten" "Practice/Sum_Upto_n.cs" "55" <<'INPUT'
10
INPUT

run_case "Sum with a large supported input uses a wide accumulator" "Practice/Sum_Upto_n.cs" "2000001000000" <<'INPUT'
2000000
INPUT

run_case "First non-repeated character" "Practice/First_NonRepeated_Char.cs" "n" <<'INPUT'
minimum
INPUT

run_case "No non-repeated character prints empty output" "Practice/First_NonRepeated_Char.cs" "" <<'INPUT'
aabb
INPUT

run_case "Prefix before first repeated character" "Practice/First_Longest_Nonrepeated_Substring.cs" "Arij" <<'INPUT'
Arijit
INPUT

run_case "Unique input remains unchanged" "Practice/First_Longest_Nonrepeated_Substring.cs" "abc" <<'INPUT'
abc
INPUT


run_case "Characters at zero-based odd indexes" "Practice/Character_odd_place.cs" "rjt" <<'INPUT'
Arijit
INPUT

run_case "Words with consecutive vowels" "Practice/Consecutive2vowels.cs" "2" <<'INPUT'
I enjoy eating spaghetti and meatballs for dinner
INPUT

run_case "Consonants at one-based odd positions" "Practice/Consonent_OddPosition.cs" "hs" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Count vowels consonants and digits" "Practice/CountVowel.cs" $'Vowel : 3\nConsonant : 7\nNumber : 3' <<'INPUT'
Hello World 123!
INPUT

run_case "Count lowercase letters" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt
INPUT

run_case "Lowercase count ignores uppercase and punctuation" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt-123!
INPUT

run_case "Count words with repeated spaces and tabs" "Practice/Count_Word.cs" "Number of word : 4" <<'INPUT'
Kalyani  Government	Engineering College
INPUT

run_case "Fibonacci numbers up to twenty" "Practice/Fibonacci.cs" "0 1 1 2 3 5 8 13" <<'INPUT'
20
INPUT

run_case "Fibonacci includes zero limit" "Practice/Fibonacci.cs" "0" <<'INPUT'
0
INPUT

run_case "Find word count ignores punctuation but remains case sensitive" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 2" <<'INPUT'
Home, Sweet Home! home.
Home
INPUT

run_case "Find word count does not match different casing" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 0" <<'INPUT'
Home, Sweet Home! home.
HOME
INPUT

run_case "Split sentence into non-empty words" "Practice/IPA_practice1.cs" $'Kalyani\nGovt\nEng\nCollege' <<'INPUT'
Kalyani   Govt Eng College
INPUT

run_case "Find largest word" "Practice/LargestWord.cs" "The largest string is: funny" <<'INPUT'
He is so funny boy
INPUT

run_case "Find majority element" "Practice/Majority.cs" "The element : 2" <<'INPUT'
7
1 2 3 2 2 2 5
INPUT

run_case "No majority element" "Practice/Majority.cs" "There are no elements" <<'INPUT'
4
1 2 3 4
INPUT

run_case "Character frequencies preserve first appearance order" "Practice/Occurance.cs" $'b: 1\na: 3\nn: 2' <<'INPUT'
banana
INPUT

run_case "Character frequencies ignore whitespace" "Practice/Occurance.cs" $'a: 2\nb: 1' <<'INPUT'
a  b a
INPUT

run_case "Palindrome string" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
pop
INPUT

run_case "Palindrome check is case sensitive" "Practice/Palindrome.cs" "None" <<'INPUT'
Papa
INPUT

run_case "Empty string is a palindrome" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
INPUT

run_case "Positive perfect square" "Practice/PerfectSquareOrNot.cs" "Perfect Square" <<'INPUT'
49
INPUT

run_case "Negative number is not a perfect square" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
-4
INPUT

run_case "Large non-square integer" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
2147483647
INPUT


run_case "Remove consecutive duplicate characters" "Practice/Remove2ConsecutiveLetter.cs" "abcdef" <<'INPUT'
abbcddeff
INPUT

run_case "Remove all occurrences of a character" "Practice/RemoveLetter.cs" "Arjt" <<'INPUT'
Arijit
i
INPUT

run_case "Remove letter with empty target leaves input unchanged" "Practice/RemoveLetter.cs" "Arijit" <<'INPUT'
Arijit

INPUT

run_case "Remove duplicate characters preserving first appearance" "Practice/Remove_Duplicate.cs" "New string removing Duplicates : Arijt Ghos" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Remove vowels from a sentence" "Practice/Remove_Vowel.cs" "rjt Ghsh" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Decode single digit repetition counts" "Practice/RepeatedNumber.cs" "aabbbc" <<'INPUT'
a2b3c1
INPUT

run_case "Decode multi-digit repetition counts" "Practice/RepeatedNumber.cs" "aaaaaaaaaaaab" <<'INPUT'
a12b1
INPUT

run_case "Reverse a string" "Practice/ReverseString.cs" "tijirA" <<'INPUT'
Arijit
INPUT

run_case "Group employees by city preserving city order" "Practice/Set_Employees_By_Location.cs" $'Number of Employee: 1> Enter name: Enter city: 2> Enter name: Enter city: 3> Enter name: Enter city: Kolkata: A,C\nBengaluru: B' <<'INPUT'
3
A
Kolkata
B
Bengaluru
C
Kolkata
INPUT

run_case "Sort books by ascending price and preserve equal-price order" "Practice/SortBookByPrice.cs" $'2 B AuthorB 10.0\n3 C AuthorC 20.0\n4 D AuthorD 20.0\n1 A AuthorA 30.0' <<'INPUT'
1
A
AuthorA
30
2
B
AuthorB
10
3
C
AuthorC
20
4
D
AuthorD
20
INPUT


run_case "Parse ISBN-13 groups using the supplied sample" "Practice/Split.cs" $'Enter ISBN: \nGSI Prefix: 978\nGroup Identifier: 0\nPublisher Code: 13\nItem Number: 110362\nCheck Digit: 8' <<'INPUT'
978-0-13-110362-8
INPUT

run_case "Reject malformed ISBN group layout" "Practice/Split.cs" $'Enter ISBN: \nInvalid ISBN' <<'INPUT'
978-0-13-110362-88
INPUT

run_case "Sum even values from five integers on separate lines" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10
5
20
8
13
INPUT

run_case "Sum even values accepts one-line input" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10 5 20 8 13
INPUT

run_case "Sum prime digits and ignore a leading minus sign" "Practice/Sum_Prime_Digits.cs" "Sum of the prime digits: 17" <<'INPUT'
-2345678910
INPUT

run_case "No prime digits returns message" "Practice/Sum_Prime_Digits.cs" "No prime digits found" <<'INPUT'
18049
INPUT

run_case "Unique characters preserve first appearance in lowercase" "Practice/UniqueCharacters.cs" "xperinc" <<'INPUT'
xperience
INPUT

run_case "Average values between two present limits" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
1
4
INPUT

run_case "Average limits work when supplied in reverse order" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
4
1
INPUT

run_case "Average with adjacent limits reports no interior elements" "Practice/avg.cs" "No elements between limits" <<'INPUT'
3
1 2 3
1
2
INPUT

run_case "Even digit count threshold is true" "Practice/evencheck.cs" "True" <<'INPUT'
2468
INPUT

run_case "Even digit count below threshold is false" "Practice/evencheck.cs" "False" <<'INPUT'
12345
INPUT

run_case "Even digit count handles negative numbers" "Practice/evencheck.cs" "True" <<'INPUT'
-246
INPUT

run_case "Even digit count rejects non-numeric characters" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
24a6
INPUT

run_case "Even digit count rejects a misplaced sign" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
1-2
INPUT

run_case "Even digit count rejects a sign without digits" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
+
INPUT

run_case "Count star and hash difference" "Practice/practice2.cs" "1" <<'INPUT'
***##
INPUT

run_case "Multiplication table through requested limit" "Practice/table.cs" $'3 x 1 = 3\n3 x 2 = 6\n3 x 3 = 9\n3 x 4 = 12\n3 x 5 = 15' <<'INPUT'
3 5
INPUT

run_case "Footwear count and second-highest brand price" "Practice/test.cs" $'4\n200' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Nike
INPUT

run_case "Footwear brand missing is handled" "Practice/test.cs" $'4\nBrand not available' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Puma
INPUT

run_case "Sort three names in dictionary order" "Practice/SortingName.cs" $'Arijit\nArnab\nMinaz' <<'INPUT'
Arijit
Minaz
Arnab
INPUT

run_case "Count spaces and non-space characters" "Practice/Space_Count.cs" $'Number of space : 3\nNumber of character : 14' <<'INPUT'
Arijit is bad boy
INPUT

run_case "Convert a string into a character array" "Practice/StringToArray.cs" "[A, r, i, j, i, t]" <<'INPUT'
Arijit
INPUT

run_case "Sum even digits in a number string" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 20" <<'INPUT'
1234567890
INPUT

echo "========================================"
echo "Practice regression summary: $PASS_COUNT passed, $FAIL_COUNT failed"
if [[ "$FAIL_COUNT" -gt 0 ]]; then
    exit 1
fi
3#C\n4#D\n2' <<'INPUT'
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
100
3
C
35
M
200
4
D
30
F
200
30
INPUT

run_case "Second-lowest salary returns null for one employee" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\n1' <<'INPUT'
1
1
A
25
M
100
25
INPUT

run_case "Second-lowest salary returns null for an empty employee list" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\nNo employee found for the given age' <<'INPUT'
0
25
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


run_case "Missing numbers are found even when input is unsorted" "Practice/Missing.cs" "3 5 6 7 10 13" <<'INPUT'
14 1 4 2 8 9 11 12
INPUT

repeat_input="Hello@123World456"
repeat_expected="The array conversion: [Hello, @, 123, World, 456]"
repeat_expected+=$'\n'
for ((i = 0; i < 8; i++)); do
    repeat_expected+="$repeat_input"
done
run_case "Repeat count uses one-based numeric-token positions" "Practice/RepeatString.cs" "$repeat_expected" <<'INPUT'
Hello@123World456
INPUT

run_case "RepeatString preserves whitespace as a punctuation token" "Practice/RepeatString.cs" $'The array conversion: [A,   , 12,  , B]\nA  12 BA  12 BA  12 B' <<'INPUT'
A  12 B
INPUT

run_case "Vehicle wheel calculation valid case" "Practice/practice1.cs" $'Value of V :Value of W :FW = 5\nTW = 5' <<'INPUT'
10
30
INPUT

run_case "Vehicle wheel calculation rejects impossible wheel count" "Practice/practice1.cs" "Value of V :Value of W :Invalid input" <<'INPUT'
1
100
INPUT

run_case "Cruise guest count calculates maximum occupancy" "Practice/practice3.cs" $'Enter number of time : Entry 1:Entry 2:Entry 3:Leave 1:Leave 2:Leave 3:7 4 9 \nMaximum number of guests on cruise at an instance : 9' <<'INPUT'
3
10
5
7
3
8
2
INPUT

run_case "Cruise guest count rejects zero time points" "Practice/practice3.cs" "Enter number of time : Invalid input" <<'INPUT'
0
INPUT

run_case "Company handles zero employees without indexing an empty array" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nAverage salary: 0.0\nMax salary: 0.0\nEmployees with designation: ' <<'INPUT'
Acme
0
Manager
INPUT

run_case "Company sample calculates averages and filters designation case-insensitively" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nEmployee 1:\nEnter id: Enter name: Enter designation: Enter salary: Employee 2:\nEnter id: Enter name: Enter designation: Enter salary: Employee 3:\nEnter id: Enter name: Enter designation: Enter salary: Average salary: 4500.0\nMax salary: 5000.0\nEmployees with designation: ID: 102, Name: Jane Doe, Designation: Engineer, Salary: 4000.0\nID: 103, Name: Bob Johnson, Designation: Engineer, Salary: 4500.0' <<'INPUT'
ABC Company
3
101
John Smith
Manager
5000
102
Jane Doe
Engineer
4000
103
Bob Johnson
Engineer
4500
eNgInEeR
INPUT

run_case "Uppercase word search handles repeated spaces" "Practice/Find_UpperCase.cs" $'The words starts with capital letter: \nThe\nBrown\nFox' <<'INPUT'
The  quick Brown   Fox jumps over the lazy dog
INPUT

run_case "First and last letter check handles repeated spaces" "Practice/Same_1st_2nd_Letter.cs" "2" <<'INPUT'
Anna  asked about  Ginseng recipe
INPUT

run_case "Last character extraction handles leading and trailing spaces" "Practice/LastChar.cs" "itge" <<'INPUT'
  Kalyani Government Engineering College  
INPUT

run_case "Palindrome word search ignores repeated whitespace" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nnitin\nI\nmalayalam\nThe number of palindrom words: 3' <<'INPUT'
My  name is nitin and I can speak malayalam
INPUT

run_case "Palindrome word search reports no-match message" "Practice/Palindrome_in_String.cs" $'Enter a string: \nNo such palindrom words' <<'INPUT'
This is not one
INPUT

run_case "Palindrome word search preserves case and punctuation" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nlevel\nThe number of palindrom words: 1' <<'INPUT'
Madam madam, level
INPUT

run_case "Player with zero runs is still a valid match" "Practice/PlayerIPA.cs" $'0\n4\n2' <<'INPUT'
1
A
0
Batsman
Test
2
B
10
Batsman
ODI
3
C
5
Bowler
Test
4
D
20
Batsman
ODI
Batsman
ODI
INPUT

run_case "Player search preserves original no-match message" "Practice/PlayerIPA.cs" $'No such player\nNo Player with given match Type' <<'INPUT'
1
A
10
Batsman
Test
2
B
20
Bowler
ODI
3
C
30
Batsman
Test
4
D
40
Bowler
ODI
Keeper
T20
INPUT

run_case "Maximum prime in diagonals excludes one and finds 13" "Practice/MaximumPrimeInDiagMatrix.cs" $'Enter number of row/column :[8, 7, 4]\n[12, 7, 13, 8, 7, 4]\n[7, 13, 7]\nThe maximum prime : 13' <<'INPUT'
3
12 4 8
5 7 6
4 8 13
INPUT


run_case "Perfect number six" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
6
INPUT

run_case "Zero is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
0
INPUT

run_case "Negative odd number reverses with its sign" "Practice/Odd_Reverse.cs" "The reverse of the number : -321" <<'INPUT'
-123
INPUT

run_case "Even number is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
234
INPUT

run_case "Repeated digit sum handles negative values" "Practice/RepeatedSum_Digit.cs" "6" <<'INPUT'
-195
INPUT

run_case "Number extraction reads the supplied input string" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Divisibility by three handles negative input" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Even digit sum ignores a leading minus sign" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 12" <<'INPUT'
-123456
INPUT

run_case "Prime digit count ignores a negative sign" "Practice/CountPrime.cs" "3" <<'INPUT'
-257
INPUT

run_case "Sum of first 100000 natural numbers uses wide arithmetic" "Practice/Sum_Upto_n.cs" "5000050000" <<'INPUT'
100000
INPUT

run_case "Sum of natural numbers for a non-positive limit is zero" "Practice/Sum_Upto_n.cs" "0" <<'INPUT'
-5
INPUT


run_case "Perfect number 28" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
28
INPUT

run_case "Non-perfect number 12" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
12
INPUT

run_case "One is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
1
INPUT

run_case "Reverse odd positive integer" "Practice/Odd_Reverse.cs" "The reverse of the number : 531" <<'INPUT'
135
INPUT

run_case "Even integer is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
246
INPUT

run_case "Repeated digit sum" "Practice/RepeatedSum_Digit.cs" "2" <<'INPUT'
9875
INPUT

run_case "Repeated digit sum supports long minimum value" "Practice/RepeatedSum_Digit.cs" "8" <<'INPUT'
-9223372036854775808
INPUT

run_case "Sum contiguous numbers in mixed text" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Sum of digits divisible by three for a negative integer" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Count prime digits" "Practice/CountPrime.cs" "4" <<'INPUT'
a235789
INPUT

run_case "Maximum ASCII character" "Practice/MaximumAscii.cs" "t" <<'INPUT'
Arijit
INPUT

run_case "Maximum ASCII handles empty input" "Practice/MaximumAscii.cs" "NA" <<'INPUT'
INPUT

run_case "Smallest character" "Practice/Smallest_Character.cs" "a" <<'INPUT'
arijit
INPUT

run_case "Smallest character handles empty input" "Practice/Smallest_Character.cs" "NA" <<'INPUT'
INPUT

run_case "Find first index of character" "Practice/IndexNumber_Calculate.cs" "1" <<'INPUT'
Carrot
a
INPUT

run_case "Missing character index returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot
z
INPUT

run_case "Empty character index input returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot

INPUT

run_case "Character occurrence count" "Practice/charCount.cs" "2" <<'INPUT'
Priyanka
a
INPUT

run_case "Missing character occurrence returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka
z
INPUT

run_case "Empty character count target returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka

INPUT

run_case "Sum even integers including negatives" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [10, 15, 20, 25]\nSum of even numbers in the array: 30' <<'INPUT'
4
10 15 20 25
INPUT

run_case "Negative even integer array sum" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [-4, -3, 2]\nSum of even numbers in the array: -2' <<'INPUT'
3
-4 -3 2
INPUT

run_case "Sum up to ten" "Practice/Sum_Upto_n.cs" "55" <<'INPUT'
10
INPUT

run_case "Sum with a large supported input uses a wide accumulator" "Practice/Sum_Upto_n.cs" "2000001000000" <<'INPUT'
2000000
INPUT

run_case "First non-repeated character" "Practice/First_NonRepeated_Char.cs" "n" <<'INPUT'
minimum
INPUT

run_case "No non-repeated character prints empty output" "Practice/First_NonRepeated_Char.cs" "" <<'INPUT'
aabb
INPUT

run_case "Prefix before first repeated character" "Practice/First_Longest_Nonrepeated_Substring.cs" "Arij" <<'INPUT'
Arijit
INPUT

run_case "Unique input remains unchanged" "Practice/First_Longest_Nonrepeated_Substring.cs" "abc" <<'INPUT'
abc
INPUT


run_case "Characters at zero-based odd indexes" "Practice/Character_odd_place.cs" "rjt" <<'INPUT'
Arijit
INPUT

run_case "Words with consecutive vowels" "Practice/Consecutive2vowels.cs" "2" <<'INPUT'
I enjoy eating spaghetti and meatballs for dinner
INPUT

run_case "Consonants at one-based odd positions" "Practice/Consonent_OddPosition.cs" "hs" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Count vowels consonants and digits" "Practice/CountVowel.cs" $'Vowel : 3\nConsonant : 7\nNumber : 3' <<'INPUT'
Hello World 123!
INPUT

run_case "Count lowercase letters" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt
INPUT

run_case "Lowercase count ignores uppercase and punctuation" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt-123!
INPUT

run_case "Count words with repeated spaces and tabs" "Practice/Count_Word.cs" "Number of word : 4" <<'INPUT'
Kalyani  Government	Engineering College
INPUT

run_case "Fibonacci numbers up to twenty" "Practice/Fibonacci.cs" "0 1 1 2 3 5 8 13" <<'INPUT'
20
INPUT

run_case "Fibonacci includes zero limit" "Practice/Fibonacci.cs" "0" <<'INPUT'
0
INPUT

run_case "Find word count ignores punctuation but remains case sensitive" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 2" <<'INPUT'
Home, Sweet Home! home.
Home
INPUT

run_case "Find word count does not match different casing" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 0" <<'INPUT'
Home, Sweet Home! home.
HOME
INPUT

run_case "Split sentence into non-empty words" "Practice/IPA_practice1.cs" $'Kalyani\nGovt\nEng\nCollege' <<'INPUT'
Kalyani   Govt Eng College
INPUT

run_case "Find largest word" "Practice/LargestWord.cs" "The largest string is: funny" <<'INPUT'
He is so funny boy
INPUT

run_case "Find majority element" "Practice/Majority.cs" "The element : 2" <<'INPUT'
7
1 2 3 2 2 2 5
INPUT

run_case "No majority element" "Practice/Majority.cs" "There are no elements" <<'INPUT'
4
1 2 3 4
INPUT

run_case "Character frequencies preserve first appearance order" "Practice/Occurance.cs" $'b: 1\na: 3\nn: 2' <<'INPUT'
banana
INPUT

run_case "Character frequencies ignore whitespace" "Practice/Occurance.cs" $'a: 2\nb: 1' <<'INPUT'
a  b a
INPUT

run_case "Palindrome string" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
pop
INPUT

run_case "Palindrome check is case sensitive" "Practice/Palindrome.cs" "None" <<'INPUT'
Papa
INPUT

run_case "Empty string is a palindrome" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
INPUT

run_case "Positive perfect square" "Practice/PerfectSquareOrNot.cs" "Perfect Square" <<'INPUT'
49
INPUT

run_case "Negative number is not a perfect square" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
-4
INPUT

run_case "Large non-square integer" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
2147483647
INPUT


run_case "Remove consecutive duplicate characters" "Practice/Remove2ConsecutiveLetter.cs" "abcdef" <<'INPUT'
abbcddeff
INPUT

run_case "Remove all occurrences of a character" "Practice/RemoveLetter.cs" "Arjt" <<'INPUT'
Arijit
i
INPUT

run_case "Remove letter with empty target leaves input unchanged" "Practice/RemoveLetter.cs" "Arijit" <<'INPUT'
Arijit

INPUT

run_case "Remove duplicate characters preserving first appearance" "Practice/Remove_Duplicate.cs" "New string removing Duplicates : Arijt Ghos" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Remove vowels from a sentence" "Practice/Remove_Vowel.cs" "rjt Ghsh" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Decode single digit repetition counts" "Practice/RepeatedNumber.cs" "aabbbc" <<'INPUT'
a2b3c1
INPUT

run_case "Decode multi-digit repetition counts" "Practice/RepeatedNumber.cs" "aaaaaaaaaaaab" <<'INPUT'
a12b1
INPUT

run_case "Reverse a string" "Practice/ReverseString.cs" "tijirA" <<'INPUT'
Arijit
INPUT

run_case "Group employees by city preserving city order" "Practice/Set_Employees_By_Location.cs" $'Number of Employee: 1> Enter name: Enter city: 2> Enter name: Enter city: 3> Enter name: Enter city: Kolkata: A,C\nBengaluru: B' <<'INPUT'
3
A
Kolkata
B
Bengaluru
C
Kolkata
INPUT

run_case "Sort books by ascending price and preserve equal-price order" "Practice/SortBookByPrice.cs" $'2 B AuthorB 10.0\n3 C AuthorC 20.0\n4 D AuthorD 20.0\n1 A AuthorA 30.0' <<'INPUT'
1
A
AuthorA
30
2
B
AuthorB
10
3
C
AuthorC
20
4
D
AuthorD
20
INPUT


run_case "Parse ISBN-13 groups using the supplied sample" "Practice/Split.cs" $'Enter ISBN: \nGSI Prefix: 978\nGroup Identifier: 0\nPublisher Code: 13\nItem Number: 110362\nCheck Digit: 8' <<'INPUT'
978-0-13-110362-8
INPUT

run_case "Reject malformed ISBN group layout" "Practice/Split.cs" $'Enter ISBN: \nInvalid ISBN' <<'INPUT'
978-0-13-110362-88
INPUT

run_case "Sum even values from five integers on separate lines" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10
5
20
8
13
INPUT

run_case "Sum even values accepts one-line input" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10 5 20 8 13
INPUT

run_case "Sum prime digits and ignore a leading minus sign" "Practice/Sum_Prime_Digits.cs" "Sum of the prime digits: 17" <<'INPUT'
-2345678910
INPUT

run_case "No prime digits returns message" "Practice/Sum_Prime_Digits.cs" "No prime digits found" <<'INPUT'
18049
INPUT

run_case "Unique characters preserve first appearance in lowercase" "Practice/UniqueCharacters.cs" "xperinc" <<'INPUT'
xperience
INPUT

run_case "Average values between two present limits" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
1
4
INPUT

run_case "Average limits work when supplied in reverse order" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
4
1
INPUT

run_case "Average with adjacent limits reports no interior elements" "Practice/avg.cs" "No elements between limits" <<'INPUT'
3
1 2 3
1
2
INPUT

run_case "Even digit count threshold is true" "Practice/evencheck.cs" "True" <<'INPUT'
2468
INPUT

run_case "Even digit count below threshold is false" "Practice/evencheck.cs" "False" <<'INPUT'
12345
INPUT

run_case "Even digit count handles negative numbers" "Practice/evencheck.cs" "True" <<'INPUT'
-246
INPUT

run_case "Even digit count rejects non-numeric characters" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
24a6
INPUT

run_case "Even digit count rejects a misplaced sign" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
1-2
INPUT

run_case "Even digit count rejects a sign without digits" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
+
INPUT

run_case "Count star and hash difference" "Practice/practice2.cs" "1" <<'INPUT'
***##
INPUT

run_case "Multiplication table through requested limit" "Practice/table.cs" $'3 x 1 = 3\n3 x 2 = 6\n3 x 3 = 9\n3 x 4 = 12\n3 x 5 = 15' <<'INPUT'
3 5
INPUT

run_case "Footwear count and second-highest brand price" "Practice/test.cs" $'4\n200' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Nike
INPUT

run_case "Footwear brand missing is handled" "Practice/test.cs" $'4\nBrand not available' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Puma
INPUT

run_case "Sort three names in dictionary order" "Practice/SortingName.cs" $'Arijit\nArnab\nMinaz' <<'INPUT'
Arijit
Minaz
Arnab
INPUT

run_case "Count spaces and non-space characters" "Practice/Space_Count.cs" $'Number of space : 3\nNumber of character : 14' <<'INPUT'
Arijit is bad boy
INPUT

run_case "Convert a string into a character array" "Practice/StringToArray.cs" "[A, r, i, j, i, t]" <<'INPUT'
Arijit
INPUT

run_case "Sum even digits in a number string" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 20" <<'INPUT'
1234567890
INPUT

echo "========================================"
echo "Practice regression summary: $PASS_COUNT passed, $FAIL_COUNT failed"
if [[ "$FAIL_COUNT" -gt 0 ]]; then
    exit 1
fi
2#B\n3#C\n2' <<'INPUT'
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

run_case "Second-lowest distinct salary skips duplicate minimum values" "Practice/2nd_Lowest_Salary/Solution.cs" $'3#C\n2' <<'INPUT'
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
100
3
C
35
M
200
4
D
30
F
200
30
INPUT

run_case "Second-lowest salary returns null for one employee" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\n1' <<'INPUT'
1
1
A
25
M
100
25
INPUT

run_case "Second-lowest salary returns null for an empty employee list" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\nNo employee found for the given age' <<'INPUT'
0
25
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


run_case "Missing numbers are found even when input is unsorted" "Practice/Missing.cs" "3 5 6 7 10 13" <<'INPUT'
14 1 4 2 8 9 11 12
INPUT

repeat_input="Hello@123World456"
repeat_expected="The array conversion: [Hello, @, 123, World, 456]"
repeat_expected+=$'\n'
for ((i = 0; i < 8; i++)); do
    repeat_expected+="$repeat_input"
done
run_case "Repeat count uses one-based numeric-token positions" "Practice/RepeatString.cs" "$repeat_expected" <<'INPUT'
Hello@123World456
INPUT

run_case "RepeatString preserves whitespace as a punctuation token" "Practice/RepeatString.cs" $'The array conversion: [A,   , 12,  , B]\nA  12 BA  12 BA  12 B' <<'INPUT'
A  12 B
INPUT

run_case "Vehicle wheel calculation valid case" "Practice/practice1.cs" $'Value of V :Value of W :FW = 5\nTW = 5' <<'INPUT'
10
30
INPUT

run_case "Vehicle wheel calculation rejects impossible wheel count" "Practice/practice1.cs" "Value of V :Value of W :Invalid input" <<'INPUT'
1
100
INPUT

run_case "Cruise guest count calculates maximum occupancy" "Practice/practice3.cs" $'Enter number of time : Entry 1:Entry 2:Entry 3:Leave 1:Leave 2:Leave 3:7 4 9 \nMaximum number of guests on cruise at an instance : 9' <<'INPUT'
3
10
5
7
3
8
2
INPUT

run_case "Cruise guest count rejects zero time points" "Practice/practice3.cs" "Enter number of time : Invalid input" <<'INPUT'
0
INPUT

run_case "Company handles zero employees without indexing an empty array" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nAverage salary: 0.0\nMax salary: 0.0\nEmployees with designation: ' <<'INPUT'
Acme
0
Manager
INPUT

run_case "Company sample calculates averages and filters designation case-insensitively" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nEmployee 1:\nEnter id: Enter name: Enter designation: Enter salary: Employee 2:\nEnter id: Enter name: Enter designation: Enter salary: Employee 3:\nEnter id: Enter name: Enter designation: Enter salary: Average salary: 4500.0\nMax salary: 5000.0\nEmployees with designation: ID: 102, Name: Jane Doe, Designation: Engineer, Salary: 4000.0\nID: 103, Name: Bob Johnson, Designation: Engineer, Salary: 4500.0' <<'INPUT'
ABC Company
3
101
John Smith
Manager
5000
102
Jane Doe
Engineer
4000
103
Bob Johnson
Engineer
4500
eNgInEeR
INPUT

run_case "Uppercase word search handles repeated spaces" "Practice/Find_UpperCase.cs" $'The words starts with capital letter: \nThe\nBrown\nFox' <<'INPUT'
The  quick Brown   Fox jumps over the lazy dog
INPUT

run_case "First and last letter check handles repeated spaces" "Practice/Same_1st_2nd_Letter.cs" "2" <<'INPUT'
Anna  asked about  Ginseng recipe
INPUT

run_case "Last character extraction handles leading and trailing spaces" "Practice/LastChar.cs" "itge" <<'INPUT'
  Kalyani Government Engineering College  
INPUT

run_case "Palindrome word search ignores repeated whitespace" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nnitin\nI\nmalayalam\nThe number of palindrom words: 3' <<'INPUT'
My  name is nitin and I can speak malayalam
INPUT

run_case "Palindrome word search reports no-match message" "Practice/Palindrome_in_String.cs" $'Enter a string: \nNo such palindrom words' <<'INPUT'
This is not one
INPUT

run_case "Palindrome word search preserves case and punctuation" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nlevel\nThe number of palindrom words: 1' <<'INPUT'
Madam madam, level
INPUT

run_case "Player with zero runs is still a valid match" "Practice/PlayerIPA.cs" $'0\n4\n2' <<'INPUT'
1
A
0
Batsman
Test
2
B
10
Batsman
ODI
3
C
5
Bowler
Test
4
D
20
Batsman
ODI
Batsman
ODI
INPUT

run_case "Player search preserves original no-match message" "Practice/PlayerIPA.cs" $'No such player\nNo Player with given match Type' <<'INPUT'
1
A
10
Batsman
Test
2
B
20
Bowler
ODI
3
C
30
Batsman
Test
4
D
40
Bowler
ODI
Keeper
T20
INPUT

run_case "Maximum prime in diagonals excludes one and finds 13" "Practice/MaximumPrimeInDiagMatrix.cs" $'Enter number of row/column :[8, 7, 4]\n[12, 7, 13, 8, 7, 4]\n[7, 13, 7]\nThe maximum prime : 13' <<'INPUT'
3
12 4 8
5 7 6
4 8 13
INPUT


run_case "Perfect number six" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
6
INPUT

run_case "Zero is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
0
INPUT

run_case "Negative odd number reverses with its sign" "Practice/Odd_Reverse.cs" "The reverse of the number : -321" <<'INPUT'
-123
INPUT

run_case "Even number is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
234
INPUT

run_case "Repeated digit sum handles negative values" "Practice/RepeatedSum_Digit.cs" "6" <<'INPUT'
-195
INPUT

run_case "Number extraction reads the supplied input string" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Divisibility by three handles negative input" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Even digit sum ignores a leading minus sign" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 12" <<'INPUT'
-123456
INPUT

run_case "Prime digit count ignores a negative sign" "Practice/CountPrime.cs" "3" <<'INPUT'
-257
INPUT

run_case "Sum of first 100000 natural numbers uses wide arithmetic" "Practice/Sum_Upto_n.cs" "5000050000" <<'INPUT'
100000
INPUT

run_case "Sum of natural numbers for a non-positive limit is zero" "Practice/Sum_Upto_n.cs" "0" <<'INPUT'
-5
INPUT


run_case "Perfect number 28" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
28
INPUT

run_case "Non-perfect number 12" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
12
INPUT

run_case "One is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
1
INPUT

run_case "Reverse odd positive integer" "Practice/Odd_Reverse.cs" "The reverse of the number : 531" <<'INPUT'
135
INPUT

run_case "Even integer is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
246
INPUT

run_case "Repeated digit sum" "Practice/RepeatedSum_Digit.cs" "2" <<'INPUT'
9875
INPUT

run_case "Repeated digit sum supports long minimum value" "Practice/RepeatedSum_Digit.cs" "8" <<'INPUT'
-9223372036854775808
INPUT

run_case "Sum contiguous numbers in mixed text" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Sum of digits divisible by three for a negative integer" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Count prime digits" "Practice/CountPrime.cs" "4" <<'INPUT'
a235789
INPUT

run_case "Maximum ASCII character" "Practice/MaximumAscii.cs" "t" <<'INPUT'
Arijit
INPUT

run_case "Maximum ASCII handles empty input" "Practice/MaximumAscii.cs" "NA" <<'INPUT'
INPUT

run_case "Smallest character" "Practice/Smallest_Character.cs" "a" <<'INPUT'
arijit
INPUT

run_case "Smallest character handles empty input" "Practice/Smallest_Character.cs" "NA" <<'INPUT'
INPUT

run_case "Find first index of character" "Practice/IndexNumber_Calculate.cs" "1" <<'INPUT'
Carrot
a
INPUT

run_case "Missing character index returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot
z
INPUT

run_case "Empty character index input returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot

INPUT

run_case "Character occurrence count" "Practice/charCount.cs" "2" <<'INPUT'
Priyanka
a
INPUT

run_case "Missing character occurrence returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka
z
INPUT

run_case "Empty character count target returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka

INPUT

run_case "Sum even integers including negatives" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [10, 15, 20, 25]\nSum of even numbers in the array: 30' <<'INPUT'
4
10 15 20 25
INPUT

run_case "Negative even integer array sum" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [-4, -3, 2]\nSum of even numbers in the array: -2' <<'INPUT'
3
-4 -3 2
INPUT

run_case "Sum up to ten" "Practice/Sum_Upto_n.cs" "55" <<'INPUT'
10
INPUT

run_case "Sum with a large supported input uses a wide accumulator" "Practice/Sum_Upto_n.cs" "2000001000000" <<'INPUT'
2000000
INPUT

run_case "First non-repeated character" "Practice/First_NonRepeated_Char.cs" "n" <<'INPUT'
minimum
INPUT

run_case "No non-repeated character prints empty output" "Practice/First_NonRepeated_Char.cs" "" <<'INPUT'
aabb
INPUT

run_case "Prefix before first repeated character" "Practice/First_Longest_Nonrepeated_Substring.cs" "Arij" <<'INPUT'
Arijit
INPUT

run_case "Unique input remains unchanged" "Practice/First_Longest_Nonrepeated_Substring.cs" "abc" <<'INPUT'
abc
INPUT


run_case "Characters at zero-based odd indexes" "Practice/Character_odd_place.cs" "rjt" <<'INPUT'
Arijit
INPUT

run_case "Words with consecutive vowels" "Practice/Consecutive2vowels.cs" "2" <<'INPUT'
I enjoy eating spaghetti and meatballs for dinner
INPUT

run_case "Consonants at one-based odd positions" "Practice/Consonent_OddPosition.cs" "hs" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Count vowels consonants and digits" "Practice/CountVowel.cs" $'Vowel : 3\nConsonant : 7\nNumber : 3' <<'INPUT'
Hello World 123!
INPUT

run_case "Count lowercase letters" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt
INPUT

run_case "Lowercase count ignores uppercase and punctuation" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt-123!
INPUT

run_case "Count words with repeated spaces and tabs" "Practice/Count_Word.cs" "Number of word : 4" <<'INPUT'
Kalyani  Government	Engineering College
INPUT

run_case "Fibonacci numbers up to twenty" "Practice/Fibonacci.cs" "0 1 1 2 3 5 8 13" <<'INPUT'
20
INPUT

run_case "Fibonacci includes zero limit" "Practice/Fibonacci.cs" "0" <<'INPUT'
0
INPUT

run_case "Find word count ignores punctuation but remains case sensitive" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 2" <<'INPUT'
Home, Sweet Home! home.
Home
INPUT

run_case "Find word count does not match different casing" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 0" <<'INPUT'
Home, Sweet Home! home.
HOME
INPUT

run_case "Split sentence into non-empty words" "Practice/IPA_practice1.cs" $'Kalyani\nGovt\nEng\nCollege' <<'INPUT'
Kalyani   Govt Eng College
INPUT

run_case "Find largest word" "Practice/LargestWord.cs" "The largest string is: funny" <<'INPUT'
He is so funny boy
INPUT

run_case "Find majority element" "Practice/Majority.cs" "The element : 2" <<'INPUT'
7
1 2 3 2 2 2 5
INPUT

run_case "No majority element" "Practice/Majority.cs" "There are no elements" <<'INPUT'
4
1 2 3 4
INPUT

run_case "Character frequencies preserve first appearance order" "Practice/Occurance.cs" $'b: 1\na: 3\nn: 2' <<'INPUT'
banana
INPUT

run_case "Character frequencies ignore whitespace" "Practice/Occurance.cs" $'a: 2\nb: 1' <<'INPUT'
a  b a
INPUT

run_case "Palindrome string" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
pop
INPUT

run_case "Palindrome check is case sensitive" "Practice/Palindrome.cs" "None" <<'INPUT'
Papa
INPUT

run_case "Empty string is a palindrome" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
INPUT

run_case "Positive perfect square" "Practice/PerfectSquareOrNot.cs" "Perfect Square" <<'INPUT'
49
INPUT

run_case "Negative number is not a perfect square" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
-4
INPUT

run_case "Large non-square integer" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
2147483647
INPUT


run_case "Remove consecutive duplicate characters" "Practice/Remove2ConsecutiveLetter.cs" "abcdef" <<'INPUT'
abbcddeff
INPUT

run_case "Remove all occurrences of a character" "Practice/RemoveLetter.cs" "Arjt" <<'INPUT'
Arijit
i
INPUT

run_case "Remove letter with empty target leaves input unchanged" "Practice/RemoveLetter.cs" "Arijit" <<'INPUT'
Arijit

INPUT

run_case "Remove duplicate characters preserving first appearance" "Practice/Remove_Duplicate.cs" "New string removing Duplicates : Arijt Ghos" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Remove vowels from a sentence" "Practice/Remove_Vowel.cs" "rjt Ghsh" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Decode single digit repetition counts" "Practice/RepeatedNumber.cs" "aabbbc" <<'INPUT'
a2b3c1
INPUT

run_case "Decode multi-digit repetition counts" "Practice/RepeatedNumber.cs" "aaaaaaaaaaaab" <<'INPUT'
a12b1
INPUT

run_case "Reverse a string" "Practice/ReverseString.cs" "tijirA" <<'INPUT'
Arijit
INPUT

run_case "Group employees by city preserving city order" "Practice/Set_Employees_By_Location.cs" $'Number of Employee: 1> Enter name: Enter city: 2> Enter name: Enter city: 3> Enter name: Enter city: Kolkata: A,C\nBengaluru: B' <<'INPUT'
3
A
Kolkata
B
Bengaluru
C
Kolkata
INPUT

run_case "Sort books by ascending price and preserve equal-price order" "Practice/SortBookByPrice.cs" $'2 B AuthorB 10.0\n3 C AuthorC 20.0\n4 D AuthorD 20.0\n1 A AuthorA 30.0' <<'INPUT'
1
A
AuthorA
30
2
B
AuthorB
10
3
C
AuthorC
20
4
D
AuthorD
20
INPUT


run_case "Parse ISBN-13 groups using the supplied sample" "Practice/Split.cs" $'Enter ISBN: \nGSI Prefix: 978\nGroup Identifier: 0\nPublisher Code: 13\nItem Number: 110362\nCheck Digit: 8' <<'INPUT'
978-0-13-110362-8
INPUT

run_case "Reject malformed ISBN group layout" "Practice/Split.cs" $'Enter ISBN: \nInvalid ISBN' <<'INPUT'
978-0-13-110362-88
INPUT

run_case "Sum even values from five integers on separate lines" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10
5
20
8
13
INPUT

run_case "Sum even values accepts one-line input" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10 5 20 8 13
INPUT

run_case "Sum prime digits and ignore a leading minus sign" "Practice/Sum_Prime_Digits.cs" "Sum of the prime digits: 17" <<'INPUT'
-2345678910
INPUT

run_case "No prime digits returns message" "Practice/Sum_Prime_Digits.cs" "No prime digits found" <<'INPUT'
18049
INPUT

run_case "Unique characters preserve first appearance in lowercase" "Practice/UniqueCharacters.cs" "xperinc" <<'INPUT'
xperience
INPUT

run_case "Average values between two present limits" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
1
4
INPUT

run_case "Average limits work when supplied in reverse order" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
4
1
INPUT

run_case "Average with adjacent limits reports no interior elements" "Practice/avg.cs" "No elements between limits" <<'INPUT'
3
1 2 3
1
2
INPUT

run_case "Even digit count threshold is true" "Practice/evencheck.cs" "True" <<'INPUT'
2468
INPUT

run_case "Even digit count below threshold is false" "Practice/evencheck.cs" "False" <<'INPUT'
12345
INPUT

run_case "Even digit count handles negative numbers" "Practice/evencheck.cs" "True" <<'INPUT'
-246
INPUT

run_case "Even digit count rejects non-numeric characters" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
24a6
INPUT

run_case "Even digit count rejects a misplaced sign" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
1-2
INPUT

run_case "Even digit count rejects a sign without digits" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
+
INPUT

run_case "Count star and hash difference" "Practice/practice2.cs" "1" <<'INPUT'
***##
INPUT

run_case "Multiplication table through requested limit" "Practice/table.cs" $'3 x 1 = 3\n3 x 2 = 6\n3 x 3 = 9\n3 x 4 = 12\n3 x 5 = 15' <<'INPUT'
3 5
INPUT

run_case "Footwear count and second-highest brand price" "Practice/test.cs" $'4\n200' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Nike
INPUT

run_case "Footwear brand missing is handled" "Practice/test.cs" $'4\nBrand not available' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Puma
INPUT

run_case "Sort three names in dictionary order" "Practice/SortingName.cs" $'Arijit\nArnab\nMinaz' <<'INPUT'
Arijit
Minaz
Arnab
INPUT

run_case "Count spaces and non-space characters" "Practice/Space_Count.cs" $'Number of space : 3\nNumber of character : 14' <<'INPUT'
Arijit is bad boy
INPUT

run_case "Convert a string into a character array" "Practice/StringToArray.cs" "[A, r, i, j, i, t]" <<'INPUT'
Arijit
INPUT

run_case "Sum even digits in a number string" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 20" <<'INPUT'
1234567890
INPUT

echo "========================================"
echo "Practice regression summary: $PASS_COUNT passed, $FAIL_COUNT failed"
if [[ "$FAIL_COUNT" -gt 0 ]]; then
    exit 1
fi
Set 1 :\n1 : 2 : 3 : 4 : Set 2 :\n1 : 2 : 3 : 4 : 5 : The intersection of the two sets : []' <<'INPUT'
1 2 3 4
5 6 7 8 9
INPUT

run_case "Merge comma-separated strings trims and skips empty items" "Practice/Marge.cs" "A, B, C, D" <<'INPUT'
, A , B,,
,C,, D,
INPUT

run_case "Missing-number finder handles an already consecutive sequence" "Practice/Missing.cs" "" <<'INPUT'
1 2 3 4 5 6 7 8
INPUT

run_case "Uppercase word search handles no capitalized words" "Practice/Find_UpperCase.cs" "The words starts with capital letter: " <<'INPUT'
lower words only
INPUT

run_case "First-and-last-letter counter handles no matches" "Practice/Same_1st_2nd_Letter.cs" "No word found" <<'INPUT'
apple banana orange
INPUT

run_case "Last-letter extraction ignores trailing punctuation" "Practice/LastChar.cs" "od" <<'INPUT'
Hello, world!
INPUT

run_case "Diagonal prime search excludes one in a single-cell matrix" "Practice/MaximumPrimeInDiagMatrix.cs" 
echo "Practice regression summary: $PASS_COUNT passed, $FAIL_COUNT failed"
if [[ "$FAIL_COUNT" -gt 0 ]]; then
    exit 1
fi
2#B\n3#C\n2' <<'INPUT'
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

run_case "Second-lowest distinct salary skips duplicate minimum values" "Practice/2nd_Lowest_Salary/Solution.cs" $'3#C\n2' <<'INPUT'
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
100
3
C
35
M
200
4
D
30
F
200
30
INPUT

run_case "Second-lowest salary returns null for one employee" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\n1' <<'INPUT'
1
1
A
25
M
100
25
INPUT

run_case "Second-lowest salary returns null for an empty employee list" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\nNo employee found for the given age' <<'INPUT'
0
25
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


run_case "Missing numbers are found even when input is unsorted" "Practice/Missing.cs" "3 5 6 7 10 13" <<'INPUT'
14 1 4 2 8 9 11 12
INPUT

repeat_input="Hello@123World456"
repeat_expected="The array conversion: [Hello, @, 123, World, 456]"
repeat_expected+=$'\n'
for ((i = 0; i < 8; i++)); do
    repeat_expected+="$repeat_input"
done
run_case "Repeat count uses one-based numeric-token positions" "Practice/RepeatString.cs" "$repeat_expected" <<'INPUT'
Hello@123World456
INPUT

run_case "RepeatString preserves whitespace as a punctuation token" "Practice/RepeatString.cs" $'The array conversion: [A,   , 12,  , B]\nA  12 BA  12 BA  12 B' <<'INPUT'
A  12 B
INPUT

run_case "Vehicle wheel calculation valid case" "Practice/practice1.cs" $'Value of V :Value of W :FW = 5\nTW = 5' <<'INPUT'
10
30
INPUT

run_case "Vehicle wheel calculation rejects impossible wheel count" "Practice/practice1.cs" "Value of V :Value of W :Invalid input" <<'INPUT'
1
100
INPUT

run_case "Cruise guest count calculates maximum occupancy" "Practice/practice3.cs" $'Enter number of time : Entry 1:Entry 2:Entry 3:Leave 1:Leave 2:Leave 3:7 4 9 \nMaximum number of guests on cruise at an instance : 9' <<'INPUT'
3
10
5
7
3
8
2
INPUT

run_case "Cruise guest count rejects zero time points" "Practice/practice3.cs" "Enter number of time : Invalid input" <<'INPUT'
0
INPUT

run_case "Company handles zero employees without indexing an empty array" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nAverage salary: 0.0\nMax salary: 0.0\nEmployees with designation: ' <<'INPUT'
Acme
0
Manager
INPUT

run_case "Company sample calculates averages and filters designation case-insensitively" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nEmployee 1:\nEnter id: Enter name: Enter designation: Enter salary: Employee 2:\nEnter id: Enter name: Enter designation: Enter salary: Employee 3:\nEnter id: Enter name: Enter designation: Enter salary: Average salary: 4500.0\nMax salary: 5000.0\nEmployees with designation: ID: 102, Name: Jane Doe, Designation: Engineer, Salary: 4000.0\nID: 103, Name: Bob Johnson, Designation: Engineer, Salary: 4500.0' <<'INPUT'
ABC Company
3
101
John Smith
Manager
5000
102
Jane Doe
Engineer
4000
103
Bob Johnson
Engineer
4500
eNgInEeR
INPUT

run_case "Uppercase word search handles repeated spaces" "Practice/Find_UpperCase.cs" $'The words starts with capital letter: \nThe\nBrown\nFox' <<'INPUT'
The  quick Brown   Fox jumps over the lazy dog
INPUT

run_case "First and last letter check handles repeated spaces" "Practice/Same_1st_2nd_Letter.cs" "2" <<'INPUT'
Anna  asked about  Ginseng recipe
INPUT

run_case "Last character extraction handles leading and trailing spaces" "Practice/LastChar.cs" "itge" <<'INPUT'
  Kalyani Government Engineering College  
INPUT

run_case "Palindrome word search ignores repeated whitespace" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nnitin\nI\nmalayalam\nThe number of palindrom words: 3' <<'INPUT'
My  name is nitin and I can speak malayalam
INPUT

run_case "Palindrome word search reports no-match message" "Practice/Palindrome_in_String.cs" $'Enter a string: \nNo such palindrom words' <<'INPUT'
This is not one
INPUT

run_case "Palindrome word search preserves case and punctuation" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nlevel\nThe number of palindrom words: 1' <<'INPUT'
Madam madam, level
INPUT

run_case "Player with zero runs is still a valid match" "Practice/PlayerIPA.cs" $'0\n4\n2' <<'INPUT'
1
A
0
Batsman
Test
2
B
10
Batsman
ODI
3
C
5
Bowler
Test
4
D
20
Batsman
ODI
Batsman
ODI
INPUT

run_case "Player search preserves original no-match message" "Practice/PlayerIPA.cs" $'No such player\nNo Player with given match Type' <<'INPUT'
1
A
10
Batsman
Test
2
B
20
Bowler
ODI
3
C
30
Batsman
Test
4
D
40
Bowler
ODI
Keeper
T20
INPUT

run_case "Maximum prime in diagonals excludes one and finds 13" "Practice/MaximumPrimeInDiagMatrix.cs" $'Enter number of row/column :[8, 7, 4]\n[12, 7, 13, 8, 7, 4]\n[7, 13, 7]\nThe maximum prime : 13' <<'INPUT'
3
12 4 8
5 7 6
4 8 13
INPUT


run_case "Perfect number six" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
6
INPUT

run_case "Zero is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
0
INPUT

run_case "Negative odd number reverses with its sign" "Practice/Odd_Reverse.cs" "The reverse of the number : -321" <<'INPUT'
-123
INPUT

run_case "Even number is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
234
INPUT

run_case "Repeated digit sum handles negative values" "Practice/RepeatedSum_Digit.cs" "6" <<'INPUT'
-195
INPUT

run_case "Number extraction reads the supplied input string" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Divisibility by three handles negative input" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Even digit sum ignores a leading minus sign" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 12" <<'INPUT'
-123456
INPUT

run_case "Prime digit count ignores a negative sign" "Practice/CountPrime.cs" "3" <<'INPUT'
-257
INPUT

run_case "Sum of first 100000 natural numbers uses wide arithmetic" "Practice/Sum_Upto_n.cs" "5000050000" <<'INPUT'
100000
INPUT

run_case "Sum of natural numbers for a non-positive limit is zero" "Practice/Sum_Upto_n.cs" "0" <<'INPUT'
-5
INPUT


run_case "Perfect number 28" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
28
INPUT

run_case "Non-perfect number 12" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
12
INPUT

run_case "One is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
1
INPUT

run_case "Reverse odd positive integer" "Practice/Odd_Reverse.cs" "The reverse of the number : 531" <<'INPUT'
135
INPUT

run_case "Even integer is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
246
INPUT

run_case "Repeated digit sum" "Practice/RepeatedSum_Digit.cs" "2" <<'INPUT'
9875
INPUT

run_case "Repeated digit sum supports long minimum value" "Practice/RepeatedSum_Digit.cs" "8" <<'INPUT'
-9223372036854775808
INPUT

run_case "Sum contiguous numbers in mixed text" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Sum of digits divisible by three for a negative integer" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Count prime digits" "Practice/CountPrime.cs" "4" <<'INPUT'
a235789
INPUT

run_case "Maximum ASCII character" "Practice/MaximumAscii.cs" "t" <<'INPUT'
Arijit
INPUT

run_case "Maximum ASCII handles empty input" "Practice/MaximumAscii.cs" "NA" <<'INPUT'
INPUT

run_case "Smallest character" "Practice/Smallest_Character.cs" "a" <<'INPUT'
arijit
INPUT

run_case "Smallest character handles empty input" "Practice/Smallest_Character.cs" "NA" <<'INPUT'
INPUT

run_case "Find first index of character" "Practice/IndexNumber_Calculate.cs" "1" <<'INPUT'
Carrot
a
INPUT

run_case "Missing character index returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot
z
INPUT

run_case "Empty character index input returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot

INPUT

run_case "Character occurrence count" "Practice/charCount.cs" "2" <<'INPUT'
Priyanka
a
INPUT

run_case "Missing character occurrence returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka
z
INPUT

run_case "Empty character count target returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka

INPUT

run_case "Sum even integers including negatives" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [10, 15, 20, 25]\nSum of even numbers in the array: 30' <<'INPUT'
4
10 15 20 25
INPUT

run_case "Negative even integer array sum" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [-4, -3, 2]\nSum of even numbers in the array: -2' <<'INPUT'
3
-4 -3 2
INPUT

run_case "Sum up to ten" "Practice/Sum_Upto_n.cs" "55" <<'INPUT'
10
INPUT

run_case "Sum with a large supported input uses a wide accumulator" "Practice/Sum_Upto_n.cs" "2000001000000" <<'INPUT'
2000000
INPUT

run_case "First non-repeated character" "Practice/First_NonRepeated_Char.cs" "n" <<'INPUT'
minimum
INPUT

run_case "No non-repeated character prints empty output" "Practice/First_NonRepeated_Char.cs" "" <<'INPUT'
aabb
INPUT

run_case "Prefix before first repeated character" "Practice/First_Longest_Nonrepeated_Substring.cs" "Arij" <<'INPUT'
Arijit
INPUT

run_case "Unique input remains unchanged" "Practice/First_Longest_Nonrepeated_Substring.cs" "abc" <<'INPUT'
abc
INPUT


run_case "Characters at zero-based odd indexes" "Practice/Character_odd_place.cs" "rjt" <<'INPUT'
Arijit
INPUT

run_case "Words with consecutive vowels" "Practice/Consecutive2vowels.cs" "2" <<'INPUT'
I enjoy eating spaghetti and meatballs for dinner
INPUT

run_case "Consonants at one-based odd positions" "Practice/Consonent_OddPosition.cs" "hs" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Count vowels consonants and digits" "Practice/CountVowel.cs" $'Vowel : 3\nConsonant : 7\nNumber : 3' <<'INPUT'
Hello World 123!
INPUT

run_case "Count lowercase letters" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt
INPUT

run_case "Lowercase count ignores uppercase and punctuation" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt-123!
INPUT

run_case "Count words with repeated spaces and tabs" "Practice/Count_Word.cs" "Number of word : 4" <<'INPUT'
Kalyani  Government	Engineering College
INPUT

run_case "Fibonacci numbers up to twenty" "Practice/Fibonacci.cs" "0 1 1 2 3 5 8 13" <<'INPUT'
20
INPUT

run_case "Fibonacci includes zero limit" "Practice/Fibonacci.cs" "0" <<'INPUT'
0
INPUT

run_case "Find word count ignores punctuation but remains case sensitive" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 2" <<'INPUT'
Home, Sweet Home! home.
Home
INPUT

run_case "Find word count does not match different casing" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 0" <<'INPUT'
Home, Sweet Home! home.
HOME
INPUT

run_case "Split sentence into non-empty words" "Practice/IPA_practice1.cs" $'Kalyani\nGovt\nEng\nCollege' <<'INPUT'
Kalyani   Govt Eng College
INPUT

run_case "Find largest word" "Practice/LargestWord.cs" "The largest string is: funny" <<'INPUT'
He is so funny boy
INPUT

run_case "Find majority element" "Practice/Majority.cs" "The element : 2" <<'INPUT'
7
1 2 3 2 2 2 5
INPUT

run_case "No majority element" "Practice/Majority.cs" "There are no elements" <<'INPUT'
4
1 2 3 4
INPUT

run_case "Character frequencies preserve first appearance order" "Practice/Occurance.cs" $'b: 1\na: 3\nn: 2' <<'INPUT'
banana
INPUT

run_case "Character frequencies ignore whitespace" "Practice/Occurance.cs" $'a: 2\nb: 1' <<'INPUT'
a  b a
INPUT

run_case "Palindrome string" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
pop
INPUT

run_case "Palindrome check is case sensitive" "Practice/Palindrome.cs" "None" <<'INPUT'
Papa
INPUT

run_case "Empty string is a palindrome" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
INPUT

run_case "Positive perfect square" "Practice/PerfectSquareOrNot.cs" "Perfect Square" <<'INPUT'
49
INPUT

run_case "Negative number is not a perfect square" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
-4
INPUT

run_case "Large non-square integer" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
2147483647
INPUT


run_case "Remove consecutive duplicate characters" "Practice/Remove2ConsecutiveLetter.cs" "abcdef" <<'INPUT'
abbcddeff
INPUT

run_case "Remove all occurrences of a character" "Practice/RemoveLetter.cs" "Arjt" <<'INPUT'
Arijit
i
INPUT

run_case "Remove letter with empty target leaves input unchanged" "Practice/RemoveLetter.cs" "Arijit" <<'INPUT'
Arijit

INPUT

run_case "Remove duplicate characters preserving first appearance" "Practice/Remove_Duplicate.cs" "New string removing Duplicates : Arijt Ghos" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Remove vowels from a sentence" "Practice/Remove_Vowel.cs" "rjt Ghsh" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Decode single digit repetition counts" "Practice/RepeatedNumber.cs" "aabbbc" <<'INPUT'
a2b3c1
INPUT

run_case "Decode multi-digit repetition counts" "Practice/RepeatedNumber.cs" "aaaaaaaaaaaab" <<'INPUT'
a12b1
INPUT

run_case "Reverse a string" "Practice/ReverseString.cs" "tijirA" <<'INPUT'
Arijit
INPUT

run_case "Group employees by city preserving city order" "Practice/Set_Employees_By_Location.cs" $'Number of Employee: 1> Enter name: Enter city: 2> Enter name: Enter city: 3> Enter name: Enter city: Kolkata: A,C\nBengaluru: B' <<'INPUT'
3
A
Kolkata
B
Bengaluru
C
Kolkata
INPUT

run_case "Sort books by ascending price and preserve equal-price order" "Practice/SortBookByPrice.cs" $'2 B AuthorB 10.0\n3 C AuthorC 20.0\n4 D AuthorD 20.0\n1 A AuthorA 30.0' <<'INPUT'
1
A
AuthorA
30
2
B
AuthorB
10
3
C
AuthorC
20
4
D
AuthorD
20
INPUT


run_case "Parse ISBN-13 groups using the supplied sample" "Practice/Split.cs" $'Enter ISBN: \nGSI Prefix: 978\nGroup Identifier: 0\nPublisher Code: 13\nItem Number: 110362\nCheck Digit: 8' <<'INPUT'
978-0-13-110362-8
INPUT

run_case "Reject malformed ISBN group layout" "Practice/Split.cs" $'Enter ISBN: \nInvalid ISBN' <<'INPUT'
978-0-13-110362-88
INPUT

run_case "Sum even values from five integers on separate lines" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10
5
20
8
13
INPUT

run_case "Sum even values accepts one-line input" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10 5 20 8 13
INPUT

run_case "Sum prime digits and ignore a leading minus sign" "Practice/Sum_Prime_Digits.cs" "Sum of the prime digits: 17" <<'INPUT'
-2345678910
INPUT

run_case "No prime digits returns message" "Practice/Sum_Prime_Digits.cs" "No prime digits found" <<'INPUT'
18049
INPUT

run_case "Unique characters preserve first appearance in lowercase" "Practice/UniqueCharacters.cs" "xperinc" <<'INPUT'
xperience
INPUT

run_case "Average values between two present limits" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
1
4
INPUT

run_case "Average limits work when supplied in reverse order" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
4
1
INPUT

run_case "Average with adjacent limits reports no interior elements" "Practice/avg.cs" "No elements between limits" <<'INPUT'
3
1 2 3
1
2
INPUT

run_case "Even digit count threshold is true" "Practice/evencheck.cs" "True" <<'INPUT'
2468
INPUT

run_case "Even digit count below threshold is false" "Practice/evencheck.cs" "False" <<'INPUT'
12345
INPUT

run_case "Even digit count handles negative numbers" "Practice/evencheck.cs" "True" <<'INPUT'
-246
INPUT

run_case "Even digit count rejects non-numeric characters" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
24a6
INPUT

run_case "Even digit count rejects a misplaced sign" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
1-2
INPUT

run_case "Even digit count rejects a sign without digits" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
+
INPUT

run_case "Count star and hash difference" "Practice/practice2.cs" "1" <<'INPUT'
***##
INPUT

run_case "Multiplication table through requested limit" "Practice/table.cs" $'3 x 1 = 3\n3 x 2 = 6\n3 x 3 = 9\n3 x 4 = 12\n3 x 5 = 15' <<'INPUT'
3 5
INPUT

run_case "Footwear count and second-highest brand price" "Practice/test.cs" $'4\n200' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Nike
INPUT

run_case "Footwear brand missing is handled" "Practice/test.cs" $'4\nBrand not available' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Puma
INPUT

run_case "Sort three names in dictionary order" "Practice/SortingName.cs" $'Arijit\nArnab\nMinaz' <<'INPUT'
Arijit
Minaz
Arnab
INPUT

run_case "Count spaces and non-space characters" "Practice/Space_Count.cs" $'Number of space : 3\nNumber of character : 14' <<'INPUT'
Arijit is bad boy
INPUT

run_case "Convert a string into a character array" "Practice/StringToArray.cs" "[A, r, i, j, i, t]" <<'INPUT'
Arijit
INPUT

run_case "Sum even digits in a number string" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 20" <<'INPUT'
1234567890
INPUT

echo "========================================"
echo "Practice regression summary: $PASS_COUNT passed, $FAIL_COUNT failed"
if [[ "$FAIL_COUNT" -gt 0 ]]; then
    exit 1
fi
3#C\n4#D\n2' <<'INPUT'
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
100
3
C
35
M
200
4
D
30
F
200
30
INPUT

run_case "Second-lowest salary returns null for one employee" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\n1' <<'INPUT'
1
1
A
25
M
100
25
INPUT

run_case "Second-lowest salary returns null for an empty employee list" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\nNo employee found for the given age' <<'INPUT'
0
25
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


run_case "Missing numbers are found even when input is unsorted" "Practice/Missing.cs" "3 5 6 7 10 13" <<'INPUT'
14 1 4 2 8 9 11 12
INPUT

repeat_input="Hello@123World456"
repeat_expected="The array conversion: [Hello, @, 123, World, 456]"
repeat_expected+=$'\n'
for ((i = 0; i < 8; i++)); do
    repeat_expected+="$repeat_input"
done
run_case "Repeat count uses one-based numeric-token positions" "Practice/RepeatString.cs" "$repeat_expected" <<'INPUT'
Hello@123World456
INPUT

run_case "RepeatString preserves whitespace as a punctuation token" "Practice/RepeatString.cs" $'The array conversion: [A,   , 12,  , B]\nA  12 BA  12 BA  12 B' <<'INPUT'
A  12 B
INPUT

run_case "Vehicle wheel calculation valid case" "Practice/practice1.cs" $'Value of V :Value of W :FW = 5\nTW = 5' <<'INPUT'
10
30
INPUT

run_case "Vehicle wheel calculation rejects impossible wheel count" "Practice/practice1.cs" "Value of V :Value of W :Invalid input" <<'INPUT'
1
100
INPUT

run_case "Cruise guest count calculates maximum occupancy" "Practice/practice3.cs" $'Enter number of time : Entry 1:Entry 2:Entry 3:Leave 1:Leave 2:Leave 3:7 4 9 \nMaximum number of guests on cruise at an instance : 9' <<'INPUT'
3
10
5
7
3
8
2
INPUT

run_case "Cruise guest count rejects zero time points" "Practice/practice3.cs" "Enter number of time : Invalid input" <<'INPUT'
0
INPUT

run_case "Company handles zero employees without indexing an empty array" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nAverage salary: 0.0\nMax salary: 0.0\nEmployees with designation: ' <<'INPUT'
Acme
0
Manager
INPUT

run_case "Company sample calculates averages and filters designation case-insensitively" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nEmployee 1:\nEnter id: Enter name: Enter designation: Enter salary: Employee 2:\nEnter id: Enter name: Enter designation: Enter salary: Employee 3:\nEnter id: Enter name: Enter designation: Enter salary: Average salary: 4500.0\nMax salary: 5000.0\nEmployees with designation: ID: 102, Name: Jane Doe, Designation: Engineer, Salary: 4000.0\nID: 103, Name: Bob Johnson, Designation: Engineer, Salary: 4500.0' <<'INPUT'
ABC Company
3
101
John Smith
Manager
5000
102
Jane Doe
Engineer
4000
103
Bob Johnson
Engineer
4500
eNgInEeR
INPUT

run_case "Uppercase word search handles repeated spaces" "Practice/Find_UpperCase.cs" $'The words starts with capital letter: \nThe\nBrown\nFox' <<'INPUT'
The  quick Brown   Fox jumps over the lazy dog
INPUT

run_case "First and last letter check handles repeated spaces" "Practice/Same_1st_2nd_Letter.cs" "2" <<'INPUT'
Anna  asked about  Ginseng recipe
INPUT

run_case "Last character extraction handles leading and trailing spaces" "Practice/LastChar.cs" "itge" <<'INPUT'
  Kalyani Government Engineering College  
INPUT

run_case "Palindrome word search ignores repeated whitespace" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nnitin\nI\nmalayalam\nThe number of palindrom words: 3' <<'INPUT'
My  name is nitin and I can speak malayalam
INPUT

run_case "Palindrome word search reports no-match message" "Practice/Palindrome_in_String.cs" $'Enter a string: \nNo such palindrom words' <<'INPUT'
This is not one
INPUT

run_case "Palindrome word search preserves case and punctuation" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nlevel\nThe number of palindrom words: 1' <<'INPUT'
Madam madam, level
INPUT

run_case "Player with zero runs is still a valid match" "Practice/PlayerIPA.cs" $'0\n4\n2' <<'INPUT'
1
A
0
Batsman
Test
2
B
10
Batsman
ODI
3
C
5
Bowler
Test
4
D
20
Batsman
ODI
Batsman
ODI
INPUT

run_case "Player search preserves original no-match message" "Practice/PlayerIPA.cs" $'No such player\nNo Player with given match Type' <<'INPUT'
1
A
10
Batsman
Test
2
B
20
Bowler
ODI
3
C
30
Batsman
Test
4
D
40
Bowler
ODI
Keeper
T20
INPUT

run_case "Maximum prime in diagonals excludes one and finds 13" "Practice/MaximumPrimeInDiagMatrix.cs" $'Enter number of row/column :[8, 7, 4]\n[12, 7, 13, 8, 7, 4]\n[7, 13, 7]\nThe maximum prime : 13' <<'INPUT'
3
12 4 8
5 7 6
4 8 13
INPUT


run_case "Perfect number six" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
6
INPUT

run_case "Zero is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
0
INPUT

run_case "Negative odd number reverses with its sign" "Practice/Odd_Reverse.cs" "The reverse of the number : -321" <<'INPUT'
-123
INPUT

run_case "Even number is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
234
INPUT

run_case "Repeated digit sum handles negative values" "Practice/RepeatedSum_Digit.cs" "6" <<'INPUT'
-195
INPUT

run_case "Number extraction reads the supplied input string" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Divisibility by three handles negative input" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Even digit sum ignores a leading minus sign" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 12" <<'INPUT'
-123456
INPUT

run_case "Prime digit count ignores a negative sign" "Practice/CountPrime.cs" "3" <<'INPUT'
-257
INPUT

run_case "Sum of first 100000 natural numbers uses wide arithmetic" "Practice/Sum_Upto_n.cs" "5000050000" <<'INPUT'
100000
INPUT

run_case "Sum of natural numbers for a non-positive limit is zero" "Practice/Sum_Upto_n.cs" "0" <<'INPUT'
-5
INPUT


run_case "Perfect number 28" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
28
INPUT

run_case "Non-perfect number 12" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
12
INPUT

run_case "One is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
1
INPUT

run_case "Reverse odd positive integer" "Practice/Odd_Reverse.cs" "The reverse of the number : 531" <<'INPUT'
135
INPUT

run_case "Even integer is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
246
INPUT

run_case "Repeated digit sum" "Practice/RepeatedSum_Digit.cs" "2" <<'INPUT'
9875
INPUT

run_case "Repeated digit sum supports long minimum value" "Practice/RepeatedSum_Digit.cs" "8" <<'INPUT'
-9223372036854775808
INPUT

run_case "Sum contiguous numbers in mixed text" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Sum of digits divisible by three for a negative integer" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Count prime digits" "Practice/CountPrime.cs" "4" <<'INPUT'
a235789
INPUT

run_case "Maximum ASCII character" "Practice/MaximumAscii.cs" "t" <<'INPUT'
Arijit
INPUT

run_case "Maximum ASCII handles empty input" "Practice/MaximumAscii.cs" "NA" <<'INPUT'
INPUT

run_case "Smallest character" "Practice/Smallest_Character.cs" "a" <<'INPUT'
arijit
INPUT

run_case "Smallest character handles empty input" "Practice/Smallest_Character.cs" "NA" <<'INPUT'
INPUT

run_case "Find first index of character" "Practice/IndexNumber_Calculate.cs" "1" <<'INPUT'
Carrot
a
INPUT

run_case "Missing character index returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot
z
INPUT

run_case "Empty character index input returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot

INPUT

run_case "Character occurrence count" "Practice/charCount.cs" "2" <<'INPUT'
Priyanka
a
INPUT

run_case "Missing character occurrence returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka
z
INPUT

run_case "Empty character count target returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka

INPUT

run_case "Sum even integers including negatives" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [10, 15, 20, 25]\nSum of even numbers in the array: 30' <<'INPUT'
4
10 15 20 25
INPUT

run_case "Negative even integer array sum" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [-4, -3, 2]\nSum of even numbers in the array: -2' <<'INPUT'
3
-4 -3 2
INPUT

run_case "Sum up to ten" "Practice/Sum_Upto_n.cs" "55" <<'INPUT'
10
INPUT

run_case "Sum with a large supported input uses a wide accumulator" "Practice/Sum_Upto_n.cs" "2000001000000" <<'INPUT'
2000000
INPUT

run_case "First non-repeated character" "Practice/First_NonRepeated_Char.cs" "n" <<'INPUT'
minimum
INPUT

run_case "No non-repeated character prints empty output" "Practice/First_NonRepeated_Char.cs" "" <<'INPUT'
aabb
INPUT

run_case "Prefix before first repeated character" "Practice/First_Longest_Nonrepeated_Substring.cs" "Arij" <<'INPUT'
Arijit
INPUT

run_case "Unique input remains unchanged" "Practice/First_Longest_Nonrepeated_Substring.cs" "abc" <<'INPUT'
abc
INPUT


run_case "Characters at zero-based odd indexes" "Practice/Character_odd_place.cs" "rjt" <<'INPUT'
Arijit
INPUT

run_case "Words with consecutive vowels" "Practice/Consecutive2vowels.cs" "2" <<'INPUT'
I enjoy eating spaghetti and meatballs for dinner
INPUT

run_case "Consonants at one-based odd positions" "Practice/Consonent_OddPosition.cs" "hs" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Count vowels consonants and digits" "Practice/CountVowel.cs" $'Vowel : 3\nConsonant : 7\nNumber : 3' <<'INPUT'
Hello World 123!
INPUT

run_case "Count lowercase letters" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt
INPUT

run_case "Lowercase count ignores uppercase and punctuation" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt-123!
INPUT

run_case "Count words with repeated spaces and tabs" "Practice/Count_Word.cs" "Number of word : 4" <<'INPUT'
Kalyani  Government	Engineering College
INPUT

run_case "Fibonacci numbers up to twenty" "Practice/Fibonacci.cs" "0 1 1 2 3 5 8 13" <<'INPUT'
20
INPUT

run_case "Fibonacci includes zero limit" "Practice/Fibonacci.cs" "0" <<'INPUT'
0
INPUT

run_case "Find word count ignores punctuation but remains case sensitive" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 2" <<'INPUT'
Home, Sweet Home! home.
Home
INPUT

run_case "Find word count does not match different casing" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 0" <<'INPUT'
Home, Sweet Home! home.
HOME
INPUT

run_case "Split sentence into non-empty words" "Practice/IPA_practice1.cs" $'Kalyani\nGovt\nEng\nCollege' <<'INPUT'
Kalyani   Govt Eng College
INPUT

run_case "Find largest word" "Practice/LargestWord.cs" "The largest string is: funny" <<'INPUT'
He is so funny boy
INPUT

run_case "Find majority element" "Practice/Majority.cs" "The element : 2" <<'INPUT'
7
1 2 3 2 2 2 5
INPUT

run_case "No majority element" "Practice/Majority.cs" "There are no elements" <<'INPUT'
4
1 2 3 4
INPUT

run_case "Character frequencies preserve first appearance order" "Practice/Occurance.cs" $'b: 1\na: 3\nn: 2' <<'INPUT'
banana
INPUT

run_case "Character frequencies ignore whitespace" "Practice/Occurance.cs" $'a: 2\nb: 1' <<'INPUT'
a  b a
INPUT

run_case "Palindrome string" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
pop
INPUT

run_case "Palindrome check is case sensitive" "Practice/Palindrome.cs" "None" <<'INPUT'
Papa
INPUT

run_case "Empty string is a palindrome" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
INPUT

run_case "Positive perfect square" "Practice/PerfectSquareOrNot.cs" "Perfect Square" <<'INPUT'
49
INPUT

run_case "Negative number is not a perfect square" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
-4
INPUT

run_case "Large non-square integer" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
2147483647
INPUT


run_case "Remove consecutive duplicate characters" "Practice/Remove2ConsecutiveLetter.cs" "abcdef" <<'INPUT'
abbcddeff
INPUT

run_case "Remove all occurrences of a character" "Practice/RemoveLetter.cs" "Arjt" <<'INPUT'
Arijit
i
INPUT

run_case "Remove letter with empty target leaves input unchanged" "Practice/RemoveLetter.cs" "Arijit" <<'INPUT'
Arijit

INPUT

run_case "Remove duplicate characters preserving first appearance" "Practice/Remove_Duplicate.cs" "New string removing Duplicates : Arijt Ghos" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Remove vowels from a sentence" "Practice/Remove_Vowel.cs" "rjt Ghsh" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Decode single digit repetition counts" "Practice/RepeatedNumber.cs" "aabbbc" <<'INPUT'
a2b3c1
INPUT

run_case "Decode multi-digit repetition counts" "Practice/RepeatedNumber.cs" "aaaaaaaaaaaab" <<'INPUT'
a12b1
INPUT

run_case "Reverse a string" "Practice/ReverseString.cs" "tijirA" <<'INPUT'
Arijit
INPUT

run_case "Group employees by city preserving city order" "Practice/Set_Employees_By_Location.cs" $'Number of Employee: 1> Enter name: Enter city: 2> Enter name: Enter city: 3> Enter name: Enter city: Kolkata: A,C\nBengaluru: B' <<'INPUT'
3
A
Kolkata
B
Bengaluru
C
Kolkata
INPUT

run_case "Sort books by ascending price and preserve equal-price order" "Practice/SortBookByPrice.cs" $'2 B AuthorB 10.0\n3 C AuthorC 20.0\n4 D AuthorD 20.0\n1 A AuthorA 30.0' <<'INPUT'
1
A
AuthorA
30
2
B
AuthorB
10
3
C
AuthorC
20
4
D
AuthorD
20
INPUT


run_case "Parse ISBN-13 groups using the supplied sample" "Practice/Split.cs" $'Enter ISBN: \nGSI Prefix: 978\nGroup Identifier: 0\nPublisher Code: 13\nItem Number: 110362\nCheck Digit: 8' <<'INPUT'
978-0-13-110362-8
INPUT

run_case "Reject malformed ISBN group layout" "Practice/Split.cs" $'Enter ISBN: \nInvalid ISBN' <<'INPUT'
978-0-13-110362-88
INPUT

run_case "Sum even values from five integers on separate lines" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10
5
20
8
13
INPUT

run_case "Sum even values accepts one-line input" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10 5 20 8 13
INPUT

run_case "Sum prime digits and ignore a leading minus sign" "Practice/Sum_Prime_Digits.cs" "Sum of the prime digits: 17" <<'INPUT'
-2345678910
INPUT

run_case "No prime digits returns message" "Practice/Sum_Prime_Digits.cs" "No prime digits found" <<'INPUT'
18049
INPUT

run_case "Unique characters preserve first appearance in lowercase" "Practice/UniqueCharacters.cs" "xperinc" <<'INPUT'
xperience
INPUT

run_case "Average values between two present limits" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
1
4
INPUT

run_case "Average limits work when supplied in reverse order" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
4
1
INPUT

run_case "Average with adjacent limits reports no interior elements" "Practice/avg.cs" "No elements between limits" <<'INPUT'
3
1 2 3
1
2
INPUT

run_case "Even digit count threshold is true" "Practice/evencheck.cs" "True" <<'INPUT'
2468
INPUT

run_case "Even digit count below threshold is false" "Practice/evencheck.cs" "False" <<'INPUT'
12345
INPUT

run_case "Even digit count handles negative numbers" "Practice/evencheck.cs" "True" <<'INPUT'
-246
INPUT

run_case "Even digit count rejects non-numeric characters" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
24a6
INPUT

run_case "Even digit count rejects a misplaced sign" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
1-2
INPUT

run_case "Even digit count rejects a sign without digits" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
+
INPUT

run_case "Count star and hash difference" "Practice/practice2.cs" "1" <<'INPUT'
***##
INPUT

run_case "Multiplication table through requested limit" "Practice/table.cs" $'3 x 1 = 3\n3 x 2 = 6\n3 x 3 = 9\n3 x 4 = 12\n3 x 5 = 15' <<'INPUT'
3 5
INPUT

run_case "Footwear count and second-highest brand price" "Practice/test.cs" $'4\n200' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Nike
INPUT

run_case "Footwear brand missing is handled" "Practice/test.cs" $'4\nBrand not available' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Puma
INPUT

run_case "Sort three names in dictionary order" "Practice/SortingName.cs" $'Arijit\nArnab\nMinaz' <<'INPUT'
Arijit
Minaz
Arnab
INPUT

run_case "Count spaces and non-space characters" "Practice/Space_Count.cs" $'Number of space : 3\nNumber of character : 14' <<'INPUT'
Arijit is bad boy
INPUT

run_case "Convert a string into a character array" "Practice/StringToArray.cs" "[A, r, i, j, i, t]" <<'INPUT'
Arijit
INPUT

run_case "Sum even digits in a number string" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 20" <<'INPUT'
1234567890
INPUT

echo "========================================"
echo "Practice regression summary: $PASS_COUNT passed, $FAIL_COUNT failed"
if [[ "$FAIL_COUNT" -gt 0 ]]; then
    exit 1
fi
2#B\n3#C\n2' <<'INPUT'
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

run_case "Second-lowest distinct salary skips duplicate minimum values" "Practice/2nd_Lowest_Salary/Solution.cs" $'3#C\n2' <<'INPUT'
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
100
3
C
35
M
200
4
D
30
F
200
30
INPUT

run_case "Second-lowest salary returns null for one employee" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\n1' <<'INPUT'
1
1
A
25
M
100
25
INPUT

run_case "Second-lowest salary returns null for an empty employee list" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\nNo employee found for the given age' <<'INPUT'
0
25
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


run_case "Missing numbers are found even when input is unsorted" "Practice/Missing.cs" "3 5 6 7 10 13" <<'INPUT'
14 1 4 2 8 9 11 12
INPUT

repeat_input="Hello@123World456"
repeat_expected="The array conversion: [Hello, @, 123, World, 456]"
repeat_expected+=$'\n'
for ((i = 0; i < 8; i++)); do
    repeat_expected+="$repeat_input"
done
run_case "Repeat count uses one-based numeric-token positions" "Practice/RepeatString.cs" "$repeat_expected" <<'INPUT'
Hello@123World456
INPUT

run_case "RepeatString preserves whitespace as a punctuation token" "Practice/RepeatString.cs" $'The array conversion: [A,   , 12,  , B]\nA  12 BA  12 BA  12 B' <<'INPUT'
A  12 B
INPUT

run_case "Vehicle wheel calculation valid case" "Practice/practice1.cs" $'Value of V :Value of W :FW = 5\nTW = 5' <<'INPUT'
10
30
INPUT

run_case "Vehicle wheel calculation rejects impossible wheel count" "Practice/practice1.cs" "Value of V :Value of W :Invalid input" <<'INPUT'
1
100
INPUT

run_case "Cruise guest count calculates maximum occupancy" "Practice/practice3.cs" $'Enter number of time : Entry 1:Entry 2:Entry 3:Leave 1:Leave 2:Leave 3:7 4 9 \nMaximum number of guests on cruise at an instance : 9' <<'INPUT'
3
10
5
7
3
8
2
INPUT

run_case "Cruise guest count rejects zero time points" "Practice/practice3.cs" "Enter number of time : Invalid input" <<'INPUT'
0
INPUT

run_case "Company handles zero employees without indexing an empty array" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nAverage salary: 0.0\nMax salary: 0.0\nEmployees with designation: ' <<'INPUT'
Acme
0
Manager
INPUT

run_case "Company sample calculates averages and filters designation case-insensitively" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nEmployee 1:\nEnter id: Enter name: Enter designation: Enter salary: Employee 2:\nEnter id: Enter name: Enter designation: Enter salary: Employee 3:\nEnter id: Enter name: Enter designation: Enter salary: Average salary: 4500.0\nMax salary: 5000.0\nEmployees with designation: ID: 102, Name: Jane Doe, Designation: Engineer, Salary: 4000.0\nID: 103, Name: Bob Johnson, Designation: Engineer, Salary: 4500.0' <<'INPUT'
ABC Company
3
101
John Smith
Manager
5000
102
Jane Doe
Engineer
4000
103
Bob Johnson
Engineer
4500
eNgInEeR
INPUT

run_case "Uppercase word search handles repeated spaces" "Practice/Find_UpperCase.cs" $'The words starts with capital letter: \nThe\nBrown\nFox' <<'INPUT'
The  quick Brown   Fox jumps over the lazy dog
INPUT

run_case "First and last letter check handles repeated spaces" "Practice/Same_1st_2nd_Letter.cs" "2" <<'INPUT'
Anna  asked about  Ginseng recipe
INPUT

run_case "Last character extraction handles leading and trailing spaces" "Practice/LastChar.cs" "itge" <<'INPUT'
  Kalyani Government Engineering College  
INPUT

run_case "Palindrome word search ignores repeated whitespace" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nnitin\nI\nmalayalam\nThe number of palindrom words: 3' <<'INPUT'
My  name is nitin and I can speak malayalam
INPUT

run_case "Palindrome word search reports no-match message" "Practice/Palindrome_in_String.cs" $'Enter a string: \nNo such palindrom words' <<'INPUT'
This is not one
INPUT

run_case "Palindrome word search preserves case and punctuation" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nlevel\nThe number of palindrom words: 1' <<'INPUT'
Madam madam, level
INPUT

run_case "Player with zero runs is still a valid match" "Practice/PlayerIPA.cs" $'0\n4\n2' <<'INPUT'
1
A
0
Batsman
Test
2
B
10
Batsman
ODI
3
C
5
Bowler
Test
4
D
20
Batsman
ODI
Batsman
ODI
INPUT

run_case "Player search preserves original no-match message" "Practice/PlayerIPA.cs" $'No such player\nNo Player with given match Type' <<'INPUT'
1
A
10
Batsman
Test
2
B
20
Bowler
ODI
3
C
30
Batsman
Test
4
D
40
Bowler
ODI
Keeper
T20
INPUT

run_case "Maximum prime in diagonals excludes one and finds 13" "Practice/MaximumPrimeInDiagMatrix.cs" $'Enter number of row/column :[8, 7, 4]\n[12, 7, 13, 8, 7, 4]\n[7, 13, 7]\nThe maximum prime : 13' <<'INPUT'
3
12 4 8
5 7 6
4 8 13
INPUT


run_case "Perfect number six" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
6
INPUT

run_case "Zero is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
0
INPUT

run_case "Negative odd number reverses with its sign" "Practice/Odd_Reverse.cs" "The reverse of the number : -321" <<'INPUT'
-123
INPUT

run_case "Even number is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
234
INPUT

run_case "Repeated digit sum handles negative values" "Practice/RepeatedSum_Digit.cs" "6" <<'INPUT'
-195
INPUT

run_case "Number extraction reads the supplied input string" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Divisibility by three handles negative input" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Even digit sum ignores a leading minus sign" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 12" <<'INPUT'
-123456
INPUT

run_case "Prime digit count ignores a negative sign" "Practice/CountPrime.cs" "3" <<'INPUT'
-257
INPUT

run_case "Sum of first 100000 natural numbers uses wide arithmetic" "Practice/Sum_Upto_n.cs" "5000050000" <<'INPUT'
100000
INPUT

run_case "Sum of natural numbers for a non-positive limit is zero" "Practice/Sum_Upto_n.cs" "0" <<'INPUT'
-5
INPUT


run_case "Perfect number 28" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
28
INPUT

run_case "Non-perfect number 12" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
12
INPUT

run_case "One is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
1
INPUT

run_case "Reverse odd positive integer" "Practice/Odd_Reverse.cs" "The reverse of the number : 531" <<'INPUT'
135
INPUT

run_case "Even integer is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
246
INPUT

run_case "Repeated digit sum" "Practice/RepeatedSum_Digit.cs" "2" <<'INPUT'
9875
INPUT

run_case "Repeated digit sum supports long minimum value" "Practice/RepeatedSum_Digit.cs" "8" <<'INPUT'
-9223372036854775808
INPUT

run_case "Sum contiguous numbers in mixed text" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Sum of digits divisible by three for a negative integer" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Count prime digits" "Practice/CountPrime.cs" "4" <<'INPUT'
a235789
INPUT

run_case "Maximum ASCII character" "Practice/MaximumAscii.cs" "t" <<'INPUT'
Arijit
INPUT

run_case "Maximum ASCII handles empty input" "Practice/MaximumAscii.cs" "NA" <<'INPUT'
INPUT

run_case "Smallest character" "Practice/Smallest_Character.cs" "a" <<'INPUT'
arijit
INPUT

run_case "Smallest character handles empty input" "Practice/Smallest_Character.cs" "NA" <<'INPUT'
INPUT

run_case "Find first index of character" "Practice/IndexNumber_Calculate.cs" "1" <<'INPUT'
Carrot
a
INPUT

run_case "Missing character index returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot
z
INPUT

run_case "Empty character index input returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot

INPUT

run_case "Character occurrence count" "Practice/charCount.cs" "2" <<'INPUT'
Priyanka
a
INPUT

run_case "Missing character occurrence returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka
z
INPUT

run_case "Empty character count target returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka

INPUT

run_case "Sum even integers including negatives" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [10, 15, 20, 25]\nSum of even numbers in the array: 30' <<'INPUT'
4
10 15 20 25
INPUT

run_case "Negative even integer array sum" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [-4, -3, 2]\nSum of even numbers in the array: -2' <<'INPUT'
3
-4 -3 2
INPUT

run_case "Sum up to ten" "Practice/Sum_Upto_n.cs" "55" <<'INPUT'
10
INPUT

run_case "Sum with a large supported input uses a wide accumulator" "Practice/Sum_Upto_n.cs" "2000001000000" <<'INPUT'
2000000
INPUT

run_case "First non-repeated character" "Practice/First_NonRepeated_Char.cs" "n" <<'INPUT'
minimum
INPUT

run_case "No non-repeated character prints empty output" "Practice/First_NonRepeated_Char.cs" "" <<'INPUT'
aabb
INPUT

run_case "Prefix before first repeated character" "Practice/First_Longest_Nonrepeated_Substring.cs" "Arij" <<'INPUT'
Arijit
INPUT

run_case "Unique input remains unchanged" "Practice/First_Longest_Nonrepeated_Substring.cs" "abc" <<'INPUT'
abc
INPUT


run_case "Characters at zero-based odd indexes" "Practice/Character_odd_place.cs" "rjt" <<'INPUT'
Arijit
INPUT

run_case "Words with consecutive vowels" "Practice/Consecutive2vowels.cs" "2" <<'INPUT'
I enjoy eating spaghetti and meatballs for dinner
INPUT

run_case "Consonants at one-based odd positions" "Practice/Consonent_OddPosition.cs" "hs" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Count vowels consonants and digits" "Practice/CountVowel.cs" $'Vowel : 3\nConsonant : 7\nNumber : 3' <<'INPUT'
Hello World 123!
INPUT

run_case "Count lowercase letters" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt
INPUT

run_case "Lowercase count ignores uppercase and punctuation" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt-123!
INPUT

run_case "Count words with repeated spaces and tabs" "Practice/Count_Word.cs" "Number of word : 4" <<'INPUT'
Kalyani  Government	Engineering College
INPUT

run_case "Fibonacci numbers up to twenty" "Practice/Fibonacci.cs" "0 1 1 2 3 5 8 13" <<'INPUT'
20
INPUT

run_case "Fibonacci includes zero limit" "Practice/Fibonacci.cs" "0" <<'INPUT'
0
INPUT

run_case "Find word count ignores punctuation but remains case sensitive" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 2" <<'INPUT'
Home, Sweet Home! home.
Home
INPUT

run_case "Find word count does not match different casing" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 0" <<'INPUT'
Home, Sweet Home! home.
HOME
INPUT

run_case "Split sentence into non-empty words" "Practice/IPA_practice1.cs" $'Kalyani\nGovt\nEng\nCollege' <<'INPUT'
Kalyani   Govt Eng College
INPUT

run_case "Find largest word" "Practice/LargestWord.cs" "The largest string is: funny" <<'INPUT'
He is so funny boy
INPUT

run_case "Find majority element" "Practice/Majority.cs" "The element : 2" <<'INPUT'
7
1 2 3 2 2 2 5
INPUT

run_case "No majority element" "Practice/Majority.cs" "There are no elements" <<'INPUT'
4
1 2 3 4
INPUT

run_case "Character frequencies preserve first appearance order" "Practice/Occurance.cs" $'b: 1\na: 3\nn: 2' <<'INPUT'
banana
INPUT

run_case "Character frequencies ignore whitespace" "Practice/Occurance.cs" $'a: 2\nb: 1' <<'INPUT'
a  b a
INPUT

run_case "Palindrome string" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
pop
INPUT

run_case "Palindrome check is case sensitive" "Practice/Palindrome.cs" "None" <<'INPUT'
Papa
INPUT

run_case "Empty string is a palindrome" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
INPUT

run_case "Positive perfect square" "Practice/PerfectSquareOrNot.cs" "Perfect Square" <<'INPUT'
49
INPUT

run_case "Negative number is not a perfect square" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
-4
INPUT

run_case "Large non-square integer" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
2147483647
INPUT


run_case "Remove consecutive duplicate characters" "Practice/Remove2ConsecutiveLetter.cs" "abcdef" <<'INPUT'
abbcddeff
INPUT

run_case "Remove all occurrences of a character" "Practice/RemoveLetter.cs" "Arjt" <<'INPUT'
Arijit
i
INPUT

run_case "Remove letter with empty target leaves input unchanged" "Practice/RemoveLetter.cs" "Arijit" <<'INPUT'
Arijit

INPUT

run_case "Remove duplicate characters preserving first appearance" "Practice/Remove_Duplicate.cs" "New string removing Duplicates : Arijt Ghos" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Remove vowels from a sentence" "Practice/Remove_Vowel.cs" "rjt Ghsh" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Decode single digit repetition counts" "Practice/RepeatedNumber.cs" "aabbbc" <<'INPUT'
a2b3c1
INPUT

run_case "Decode multi-digit repetition counts" "Practice/RepeatedNumber.cs" "aaaaaaaaaaaab" <<'INPUT'
a12b1
INPUT

run_case "Reverse a string" "Practice/ReverseString.cs" "tijirA" <<'INPUT'
Arijit
INPUT

run_case "Group employees by city preserving city order" "Practice/Set_Employees_By_Location.cs" $'Number of Employee: 1> Enter name: Enter city: 2> Enter name: Enter city: 3> Enter name: Enter city: Kolkata: A,C\nBengaluru: B' <<'INPUT'
3
A
Kolkata
B
Bengaluru
C
Kolkata
INPUT

run_case "Sort books by ascending price and preserve equal-price order" "Practice/SortBookByPrice.cs" $'2 B AuthorB 10.0\n3 C AuthorC 20.0\n4 D AuthorD 20.0\n1 A AuthorA 30.0' <<'INPUT'
1
A
AuthorA
30
2
B
AuthorB
10
3
C
AuthorC
20
4
D
AuthorD
20
INPUT


run_case "Parse ISBN-13 groups using the supplied sample" "Practice/Split.cs" $'Enter ISBN: \nGSI Prefix: 978\nGroup Identifier: 0\nPublisher Code: 13\nItem Number: 110362\nCheck Digit: 8' <<'INPUT'
978-0-13-110362-8
INPUT

run_case "Reject malformed ISBN group layout" "Practice/Split.cs" $'Enter ISBN: \nInvalid ISBN' <<'INPUT'
978-0-13-110362-88
INPUT

run_case "Sum even values from five integers on separate lines" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10
5
20
8
13
INPUT

run_case "Sum even values accepts one-line input" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10 5 20 8 13
INPUT

run_case "Sum prime digits and ignore a leading minus sign" "Practice/Sum_Prime_Digits.cs" "Sum of the prime digits: 17" <<'INPUT'
-2345678910
INPUT

run_case "No prime digits returns message" "Practice/Sum_Prime_Digits.cs" "No prime digits found" <<'INPUT'
18049
INPUT

run_case "Unique characters preserve first appearance in lowercase" "Practice/UniqueCharacters.cs" "xperinc" <<'INPUT'
xperience
INPUT

run_case "Average values between two present limits" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
1
4
INPUT

run_case "Average limits work when supplied in reverse order" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
4
1
INPUT

run_case "Average with adjacent limits reports no interior elements" "Practice/avg.cs" "No elements between limits" <<'INPUT'
3
1 2 3
1
2
INPUT

run_case "Even digit count threshold is true" "Practice/evencheck.cs" "True" <<'INPUT'
2468
INPUT

run_case "Even digit count below threshold is false" "Practice/evencheck.cs" "False" <<'INPUT'
12345
INPUT

run_case "Even digit count handles negative numbers" "Practice/evencheck.cs" "True" <<'INPUT'
-246
INPUT

run_case "Even digit count rejects non-numeric characters" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
24a6
INPUT

run_case "Even digit count rejects a misplaced sign" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
1-2
INPUT

run_case "Even digit count rejects a sign without digits" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
+
INPUT

run_case "Count star and hash difference" "Practice/practice2.cs" "1" <<'INPUT'
***##
INPUT

run_case "Multiplication table through requested limit" "Practice/table.cs" $'3 x 1 = 3\n3 x 2 = 6\n3 x 3 = 9\n3 x 4 = 12\n3 x 5 = 15' <<'INPUT'
3 5
INPUT

run_case "Footwear count and second-highest brand price" "Practice/test.cs" $'4\n200' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Nike
INPUT

run_case "Footwear brand missing is handled" "Practice/test.cs" $'4\nBrand not available' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Puma
INPUT

run_case "Sort three names in dictionary order" "Practice/SortingName.cs" $'Arijit\nArnab\nMinaz' <<'INPUT'
Arijit
Minaz
Arnab
INPUT

run_case "Count spaces and non-space characters" "Practice/Space_Count.cs" $'Number of space : 3\nNumber of character : 14' <<'INPUT'
Arijit is bad boy
INPUT

run_case "Convert a string into a character array" "Practice/StringToArray.cs" "[A, r, i, j, i, t]" <<'INPUT'
Arijit
INPUT

run_case "Sum even digits in a number string" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 20" <<'INPUT'
1234567890
INPUT

echo "========================================"
echo "Practice regression summary: $PASS_COUNT passed, $FAIL_COUNT failed"
if [[ "$FAIL_COUNT" -gt 0 ]]; then
    exit 1
fi
Enter number of row/column :[1]\n[1, 1]\n[]\nThe maximum prime : 0' <<'INPUT'
1
1
INPUT

run_case "Odd-index character extraction handles a one-character string" "Practice/Character_odd_place.cs" "" <<'INPUT'
A
INPUT

run_case "Consecutive-vowel counter handles no matching words" "Practice/Consecutive2vowels.cs" "0" <<'INPUT'
sky rhythm why
INPUT

run_case "Odd-position consonant extraction ignores vowels and digits" "Practice/Consonent_OddPosition.cs" "" <<'INPUT'
aeiou123
INPUT

run_case "Vowel consonant and digit counters handle empty input" "Practice/CountVowel.cs" 
echo "Practice regression summary: $PASS_COUNT passed, $FAIL_COUNT failed"
if [[ "$FAIL_COUNT" -gt 0 ]]; then
    exit 1
fi
2#B\n3#C\n2' <<'INPUT'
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

run_case "Second-lowest distinct salary skips duplicate minimum values" "Practice/2nd_Lowest_Salary/Solution.cs" $'3#C\n2' <<'INPUT'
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
100
3
C
35
M
200
4
D
30
F
200
30
INPUT

run_case "Second-lowest salary returns null for one employee" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\n1' <<'INPUT'
1
1
A
25
M
100
25
INPUT

run_case "Second-lowest salary returns null for an empty employee list" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\nNo employee found for the given age' <<'INPUT'
0
25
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


run_case "Missing numbers are found even when input is unsorted" "Practice/Missing.cs" "3 5 6 7 10 13" <<'INPUT'
14 1 4 2 8 9 11 12
INPUT

repeat_input="Hello@123World456"
repeat_expected="The array conversion: [Hello, @, 123, World, 456]"
repeat_expected+=$'\n'
for ((i = 0; i < 8; i++)); do
    repeat_expected+="$repeat_input"
done
run_case "Repeat count uses one-based numeric-token positions" "Practice/RepeatString.cs" "$repeat_expected" <<'INPUT'
Hello@123World456
INPUT

run_case "RepeatString preserves whitespace as a punctuation token" "Practice/RepeatString.cs" $'The array conversion: [A,   , 12,  , B]\nA  12 BA  12 BA  12 B' <<'INPUT'
A  12 B
INPUT

run_case "Vehicle wheel calculation valid case" "Practice/practice1.cs" $'Value of V :Value of W :FW = 5\nTW = 5' <<'INPUT'
10
30
INPUT

run_case "Vehicle wheel calculation rejects impossible wheel count" "Practice/practice1.cs" "Value of V :Value of W :Invalid input" <<'INPUT'
1
100
INPUT

run_case "Cruise guest count calculates maximum occupancy" "Practice/practice3.cs" $'Enter number of time : Entry 1:Entry 2:Entry 3:Leave 1:Leave 2:Leave 3:7 4 9 \nMaximum number of guests on cruise at an instance : 9' <<'INPUT'
3
10
5
7
3
8
2
INPUT

run_case "Cruise guest count rejects zero time points" "Practice/practice3.cs" "Enter number of time : Invalid input" <<'INPUT'
0
INPUT

run_case "Company handles zero employees without indexing an empty array" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nAverage salary: 0.0\nMax salary: 0.0\nEmployees with designation: ' <<'INPUT'
Acme
0
Manager
INPUT

run_case "Company sample calculates averages and filters designation case-insensitively" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nEmployee 1:\nEnter id: Enter name: Enter designation: Enter salary: Employee 2:\nEnter id: Enter name: Enter designation: Enter salary: Employee 3:\nEnter id: Enter name: Enter designation: Enter salary: Average salary: 4500.0\nMax salary: 5000.0\nEmployees with designation: ID: 102, Name: Jane Doe, Designation: Engineer, Salary: 4000.0\nID: 103, Name: Bob Johnson, Designation: Engineer, Salary: 4500.0' <<'INPUT'
ABC Company
3
101
John Smith
Manager
5000
102
Jane Doe
Engineer
4000
103
Bob Johnson
Engineer
4500
eNgInEeR
INPUT

run_case "Uppercase word search handles repeated spaces" "Practice/Find_UpperCase.cs" $'The words starts with capital letter: \nThe\nBrown\nFox' <<'INPUT'
The  quick Brown   Fox jumps over the lazy dog
INPUT

run_case "First and last letter check handles repeated spaces" "Practice/Same_1st_2nd_Letter.cs" "2" <<'INPUT'
Anna  asked about  Ginseng recipe
INPUT

run_case "Last character extraction handles leading and trailing spaces" "Practice/LastChar.cs" "itge" <<'INPUT'
  Kalyani Government Engineering College  
INPUT

run_case "Palindrome word search ignores repeated whitespace" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nnitin\nI\nmalayalam\nThe number of palindrom words: 3' <<'INPUT'
My  name is nitin and I can speak malayalam
INPUT

run_case "Palindrome word search reports no-match message" "Practice/Palindrome_in_String.cs" $'Enter a string: \nNo such palindrom words' <<'INPUT'
This is not one
INPUT

run_case "Palindrome word search preserves case and punctuation" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nlevel\nThe number of palindrom words: 1' <<'INPUT'
Madam madam, level
INPUT

run_case "Player with zero runs is still a valid match" "Practice/PlayerIPA.cs" $'0\n4\n2' <<'INPUT'
1
A
0
Batsman
Test
2
B
10
Batsman
ODI
3
C
5
Bowler
Test
4
D
20
Batsman
ODI
Batsman
ODI
INPUT

run_case "Player search preserves original no-match message" "Practice/PlayerIPA.cs" $'No such player\nNo Player with given match Type' <<'INPUT'
1
A
10
Batsman
Test
2
B
20
Bowler
ODI
3
C
30
Batsman
Test
4
D
40
Bowler
ODI
Keeper
T20
INPUT

run_case "Maximum prime in diagonals excludes one and finds 13" "Practice/MaximumPrimeInDiagMatrix.cs" $'Enter number of row/column :[8, 7, 4]\n[12, 7, 13, 8, 7, 4]\n[7, 13, 7]\nThe maximum prime : 13' <<'INPUT'
3
12 4 8
5 7 6
4 8 13
INPUT


run_case "Perfect number six" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
6
INPUT

run_case "Zero is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
0
INPUT

run_case "Negative odd number reverses with its sign" "Practice/Odd_Reverse.cs" "The reverse of the number : -321" <<'INPUT'
-123
INPUT

run_case "Even number is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
234
INPUT

run_case "Repeated digit sum handles negative values" "Practice/RepeatedSum_Digit.cs" "6" <<'INPUT'
-195
INPUT

run_case "Number extraction reads the supplied input string" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Divisibility by three handles negative input" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Even digit sum ignores a leading minus sign" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 12" <<'INPUT'
-123456
INPUT

run_case "Prime digit count ignores a negative sign" "Practice/CountPrime.cs" "3" <<'INPUT'
-257
INPUT

run_case "Sum of first 100000 natural numbers uses wide arithmetic" "Practice/Sum_Upto_n.cs" "5000050000" <<'INPUT'
100000
INPUT

run_case "Sum of natural numbers for a non-positive limit is zero" "Practice/Sum_Upto_n.cs" "0" <<'INPUT'
-5
INPUT


run_case "Perfect number 28" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
28
INPUT

run_case "Non-perfect number 12" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
12
INPUT

run_case "One is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
1
INPUT

run_case "Reverse odd positive integer" "Practice/Odd_Reverse.cs" "The reverse of the number : 531" <<'INPUT'
135
INPUT

run_case "Even integer is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
246
INPUT

run_case "Repeated digit sum" "Practice/RepeatedSum_Digit.cs" "2" <<'INPUT'
9875
INPUT

run_case "Repeated digit sum supports long minimum value" "Practice/RepeatedSum_Digit.cs" "8" <<'INPUT'
-9223372036854775808
INPUT

run_case "Sum contiguous numbers in mixed text" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Sum of digits divisible by three for a negative integer" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Count prime digits" "Practice/CountPrime.cs" "4" <<'INPUT'
a235789
INPUT

run_case "Maximum ASCII character" "Practice/MaximumAscii.cs" "t" <<'INPUT'
Arijit
INPUT

run_case "Maximum ASCII handles empty input" "Practice/MaximumAscii.cs" "NA" <<'INPUT'
INPUT

run_case "Smallest character" "Practice/Smallest_Character.cs" "a" <<'INPUT'
arijit
INPUT

run_case "Smallest character handles empty input" "Practice/Smallest_Character.cs" "NA" <<'INPUT'
INPUT

run_case "Find first index of character" "Practice/IndexNumber_Calculate.cs" "1" <<'INPUT'
Carrot
a
INPUT

run_case "Missing character index returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot
z
INPUT

run_case "Empty character index input returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot

INPUT

run_case "Character occurrence count" "Practice/charCount.cs" "2" <<'INPUT'
Priyanka
a
INPUT

run_case "Missing character occurrence returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka
z
INPUT

run_case "Empty character count target returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka

INPUT

run_case "Sum even integers including negatives" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [10, 15, 20, 25]\nSum of even numbers in the array: 30' <<'INPUT'
4
10 15 20 25
INPUT

run_case "Negative even integer array sum" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [-4, -3, 2]\nSum of even numbers in the array: -2' <<'INPUT'
3
-4 -3 2
INPUT

run_case "Sum up to ten" "Practice/Sum_Upto_n.cs" "55" <<'INPUT'
10
INPUT

run_case "Sum with a large supported input uses a wide accumulator" "Practice/Sum_Upto_n.cs" "2000001000000" <<'INPUT'
2000000
INPUT

run_case "First non-repeated character" "Practice/First_NonRepeated_Char.cs" "n" <<'INPUT'
minimum
INPUT

run_case "No non-repeated character prints empty output" "Practice/First_NonRepeated_Char.cs" "" <<'INPUT'
aabb
INPUT

run_case "Prefix before first repeated character" "Practice/First_Longest_Nonrepeated_Substring.cs" "Arij" <<'INPUT'
Arijit
INPUT

run_case "Unique input remains unchanged" "Practice/First_Longest_Nonrepeated_Substring.cs" "abc" <<'INPUT'
abc
INPUT


run_case "Characters at zero-based odd indexes" "Practice/Character_odd_place.cs" "rjt" <<'INPUT'
Arijit
INPUT

run_case "Words with consecutive vowels" "Practice/Consecutive2vowels.cs" "2" <<'INPUT'
I enjoy eating spaghetti and meatballs for dinner
INPUT

run_case "Consonants at one-based odd positions" "Practice/Consonent_OddPosition.cs" "hs" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Count vowels consonants and digits" "Practice/CountVowel.cs" $'Vowel : 3\nConsonant : 7\nNumber : 3' <<'INPUT'
Hello World 123!
INPUT

run_case "Count lowercase letters" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt
INPUT

run_case "Lowercase count ignores uppercase and punctuation" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt-123!
INPUT

run_case "Count words with repeated spaces and tabs" "Practice/Count_Word.cs" "Number of word : 4" <<'INPUT'
Kalyani  Government	Engineering College
INPUT

run_case "Fibonacci numbers up to twenty" "Practice/Fibonacci.cs" "0 1 1 2 3 5 8 13" <<'INPUT'
20
INPUT

run_case "Fibonacci includes zero limit" "Practice/Fibonacci.cs" "0" <<'INPUT'
0
INPUT

run_case "Find word count ignores punctuation but remains case sensitive" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 2" <<'INPUT'
Home, Sweet Home! home.
Home
INPUT

run_case "Find word count does not match different casing" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 0" <<'INPUT'
Home, Sweet Home! home.
HOME
INPUT

run_case "Split sentence into non-empty words" "Practice/IPA_practice1.cs" $'Kalyani\nGovt\nEng\nCollege' <<'INPUT'
Kalyani   Govt Eng College
INPUT

run_case "Find largest word" "Practice/LargestWord.cs" "The largest string is: funny" <<'INPUT'
He is so funny boy
INPUT

run_case "Find majority element" "Practice/Majority.cs" "The element : 2" <<'INPUT'
7
1 2 3 2 2 2 5
INPUT

run_case "No majority element" "Practice/Majority.cs" "There are no elements" <<'INPUT'
4
1 2 3 4
INPUT

run_case "Character frequencies preserve first appearance order" "Practice/Occurance.cs" $'b: 1\na: 3\nn: 2' <<'INPUT'
banana
INPUT

run_case "Character frequencies ignore whitespace" "Practice/Occurance.cs" $'a: 2\nb: 1' <<'INPUT'
a  b a
INPUT

run_case "Palindrome string" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
pop
INPUT

run_case "Palindrome check is case sensitive" "Practice/Palindrome.cs" "None" <<'INPUT'
Papa
INPUT

run_case "Empty string is a palindrome" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
INPUT

run_case "Positive perfect square" "Practice/PerfectSquareOrNot.cs" "Perfect Square" <<'INPUT'
49
INPUT

run_case "Negative number is not a perfect square" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
-4
INPUT

run_case "Large non-square integer" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
2147483647
INPUT


run_case "Remove consecutive duplicate characters" "Practice/Remove2ConsecutiveLetter.cs" "abcdef" <<'INPUT'
abbcddeff
INPUT

run_case "Remove all occurrences of a character" "Practice/RemoveLetter.cs" "Arjt" <<'INPUT'
Arijit
i
INPUT

run_case "Remove letter with empty target leaves input unchanged" "Practice/RemoveLetter.cs" "Arijit" <<'INPUT'
Arijit

INPUT

run_case "Remove duplicate characters preserving first appearance" "Practice/Remove_Duplicate.cs" "New string removing Duplicates : Arijt Ghos" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Remove vowels from a sentence" "Practice/Remove_Vowel.cs" "rjt Ghsh" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Decode single digit repetition counts" "Practice/RepeatedNumber.cs" "aabbbc" <<'INPUT'
a2b3c1
INPUT

run_case "Decode multi-digit repetition counts" "Practice/RepeatedNumber.cs" "aaaaaaaaaaaab" <<'INPUT'
a12b1
INPUT

run_case "Reverse a string" "Practice/ReverseString.cs" "tijirA" <<'INPUT'
Arijit
INPUT

run_case "Group employees by city preserving city order" "Practice/Set_Employees_By_Location.cs" $'Number of Employee: 1> Enter name: Enter city: 2> Enter name: Enter city: 3> Enter name: Enter city: Kolkata: A,C\nBengaluru: B' <<'INPUT'
3
A
Kolkata
B
Bengaluru
C
Kolkata
INPUT

run_case "Sort books by ascending price and preserve equal-price order" "Practice/SortBookByPrice.cs" $'2 B AuthorB 10.0\n3 C AuthorC 20.0\n4 D AuthorD 20.0\n1 A AuthorA 30.0' <<'INPUT'
1
A
AuthorA
30
2
B
AuthorB
10
3
C
AuthorC
20
4
D
AuthorD
20
INPUT


run_case "Parse ISBN-13 groups using the supplied sample" "Practice/Split.cs" $'Enter ISBN: \nGSI Prefix: 978\nGroup Identifier: 0\nPublisher Code: 13\nItem Number: 110362\nCheck Digit: 8' <<'INPUT'
978-0-13-110362-8
INPUT

run_case "Reject malformed ISBN group layout" "Practice/Split.cs" $'Enter ISBN: \nInvalid ISBN' <<'INPUT'
978-0-13-110362-88
INPUT

run_case "Sum even values from five integers on separate lines" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10
5
20
8
13
INPUT

run_case "Sum even values accepts one-line input" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10 5 20 8 13
INPUT

run_case "Sum prime digits and ignore a leading minus sign" "Practice/Sum_Prime_Digits.cs" "Sum of the prime digits: 17" <<'INPUT'
-2345678910
INPUT

run_case "No prime digits returns message" "Practice/Sum_Prime_Digits.cs" "No prime digits found" <<'INPUT'
18049
INPUT

run_case "Unique characters preserve first appearance in lowercase" "Practice/UniqueCharacters.cs" "xperinc" <<'INPUT'
xperience
INPUT

run_case "Average values between two present limits" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
1
4
INPUT

run_case "Average limits work when supplied in reverse order" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
4
1
INPUT

run_case "Average with adjacent limits reports no interior elements" "Practice/avg.cs" "No elements between limits" <<'INPUT'
3
1 2 3
1
2
INPUT

run_case "Even digit count threshold is true" "Practice/evencheck.cs" "True" <<'INPUT'
2468
INPUT

run_case "Even digit count below threshold is false" "Practice/evencheck.cs" "False" <<'INPUT'
12345
INPUT

run_case "Even digit count handles negative numbers" "Practice/evencheck.cs" "True" <<'INPUT'
-246
INPUT

run_case "Even digit count rejects non-numeric characters" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
24a6
INPUT

run_case "Even digit count rejects a misplaced sign" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
1-2
INPUT

run_case "Even digit count rejects a sign without digits" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
+
INPUT

run_case "Count star and hash difference" "Practice/practice2.cs" "1" <<'INPUT'
***##
INPUT

run_case "Multiplication table through requested limit" "Practice/table.cs" $'3 x 1 = 3\n3 x 2 = 6\n3 x 3 = 9\n3 x 4 = 12\n3 x 5 = 15' <<'INPUT'
3 5
INPUT

run_case "Footwear count and second-highest brand price" "Practice/test.cs" $'4\n200' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Nike
INPUT

run_case "Footwear brand missing is handled" "Practice/test.cs" $'4\nBrand not available' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Puma
INPUT

run_case "Sort three names in dictionary order" "Practice/SortingName.cs" $'Arijit\nArnab\nMinaz' <<'INPUT'
Arijit
Minaz
Arnab
INPUT

run_case "Count spaces and non-space characters" "Practice/Space_Count.cs" $'Number of space : 3\nNumber of character : 14' <<'INPUT'
Arijit is bad boy
INPUT

run_case "Convert a string into a character array" "Practice/StringToArray.cs" "[A, r, i, j, i, t]" <<'INPUT'
Arijit
INPUT

run_case "Sum even digits in a number string" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 20" <<'INPUT'
1234567890
INPUT

echo "========================================"
echo "Practice regression summary: $PASS_COUNT passed, $FAIL_COUNT failed"
if [[ "$FAIL_COUNT" -gt 0 ]]; then
    exit 1
fi
3#C\n4#D\n2' <<'INPUT'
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
100
3
C
35
M
200
4
D
30
F
200
30
INPUT

run_case "Second-lowest salary returns null for one employee" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\n1' <<'INPUT'
1
1
A
25
M
100
25
INPUT

run_case "Second-lowest salary returns null for an empty employee list" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\nNo employee found for the given age' <<'INPUT'
0
25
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


run_case "Missing numbers are found even when input is unsorted" "Practice/Missing.cs" "3 5 6 7 10 13" <<'INPUT'
14 1 4 2 8 9 11 12
INPUT

repeat_input="Hello@123World456"
repeat_expected="The array conversion: [Hello, @, 123, World, 456]"
repeat_expected+=$'\n'
for ((i = 0; i < 8; i++)); do
    repeat_expected+="$repeat_input"
done
run_case "Repeat count uses one-based numeric-token positions" "Practice/RepeatString.cs" "$repeat_expected" <<'INPUT'
Hello@123World456
INPUT

run_case "RepeatString preserves whitespace as a punctuation token" "Practice/RepeatString.cs" $'The array conversion: [A,   , 12,  , B]\nA  12 BA  12 BA  12 B' <<'INPUT'
A  12 B
INPUT

run_case "Vehicle wheel calculation valid case" "Practice/practice1.cs" $'Value of V :Value of W :FW = 5\nTW = 5' <<'INPUT'
10
30
INPUT

run_case "Vehicle wheel calculation rejects impossible wheel count" "Practice/practice1.cs" "Value of V :Value of W :Invalid input" <<'INPUT'
1
100
INPUT

run_case "Cruise guest count calculates maximum occupancy" "Practice/practice3.cs" $'Enter number of time : Entry 1:Entry 2:Entry 3:Leave 1:Leave 2:Leave 3:7 4 9 \nMaximum number of guests on cruise at an instance : 9' <<'INPUT'
3
10
5
7
3
8
2
INPUT

run_case "Cruise guest count rejects zero time points" "Practice/practice3.cs" "Enter number of time : Invalid input" <<'INPUT'
0
INPUT

run_case "Company handles zero employees without indexing an empty array" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nAverage salary: 0.0\nMax salary: 0.0\nEmployees with designation: ' <<'INPUT'
Acme
0
Manager
INPUT

run_case "Company sample calculates averages and filters designation case-insensitively" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nEmployee 1:\nEnter id: Enter name: Enter designation: Enter salary: Employee 2:\nEnter id: Enter name: Enter designation: Enter salary: Employee 3:\nEnter id: Enter name: Enter designation: Enter salary: Average salary: 4500.0\nMax salary: 5000.0\nEmployees with designation: ID: 102, Name: Jane Doe, Designation: Engineer, Salary: 4000.0\nID: 103, Name: Bob Johnson, Designation: Engineer, Salary: 4500.0' <<'INPUT'
ABC Company
3
101
John Smith
Manager
5000
102
Jane Doe
Engineer
4000
103
Bob Johnson
Engineer
4500
eNgInEeR
INPUT

run_case "Uppercase word search handles repeated spaces" "Practice/Find_UpperCase.cs" $'The words starts with capital letter: \nThe\nBrown\nFox' <<'INPUT'
The  quick Brown   Fox jumps over the lazy dog
INPUT

run_case "First and last letter check handles repeated spaces" "Practice/Same_1st_2nd_Letter.cs" "2" <<'INPUT'
Anna  asked about  Ginseng recipe
INPUT

run_case "Last character extraction handles leading and trailing spaces" "Practice/LastChar.cs" "itge" <<'INPUT'
  Kalyani Government Engineering College  
INPUT

run_case "Palindrome word search ignores repeated whitespace" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nnitin\nI\nmalayalam\nThe number of palindrom words: 3' <<'INPUT'
My  name is nitin and I can speak malayalam
INPUT

run_case "Palindrome word search reports no-match message" "Practice/Palindrome_in_String.cs" $'Enter a string: \nNo such palindrom words' <<'INPUT'
This is not one
INPUT

run_case "Palindrome word search preserves case and punctuation" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nlevel\nThe number of palindrom words: 1' <<'INPUT'
Madam madam, level
INPUT

run_case "Player with zero runs is still a valid match" "Practice/PlayerIPA.cs" $'0\n4\n2' <<'INPUT'
1
A
0
Batsman
Test
2
B
10
Batsman
ODI
3
C
5
Bowler
Test
4
D
20
Batsman
ODI
Batsman
ODI
INPUT

run_case "Player search preserves original no-match message" "Practice/PlayerIPA.cs" $'No such player\nNo Player with given match Type' <<'INPUT'
1
A
10
Batsman
Test
2
B
20
Bowler
ODI
3
C
30
Batsman
Test
4
D
40
Bowler
ODI
Keeper
T20
INPUT

run_case "Maximum prime in diagonals excludes one and finds 13" "Practice/MaximumPrimeInDiagMatrix.cs" $'Enter number of row/column :[8, 7, 4]\n[12, 7, 13, 8, 7, 4]\n[7, 13, 7]\nThe maximum prime : 13' <<'INPUT'
3
12 4 8
5 7 6
4 8 13
INPUT


run_case "Perfect number six" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
6
INPUT

run_case "Zero is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
0
INPUT

run_case "Negative odd number reverses with its sign" "Practice/Odd_Reverse.cs" "The reverse of the number : -321" <<'INPUT'
-123
INPUT

run_case "Even number is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
234
INPUT

run_case "Repeated digit sum handles negative values" "Practice/RepeatedSum_Digit.cs" "6" <<'INPUT'
-195
INPUT

run_case "Number extraction reads the supplied input string" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Divisibility by three handles negative input" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Even digit sum ignores a leading minus sign" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 12" <<'INPUT'
-123456
INPUT

run_case "Prime digit count ignores a negative sign" "Practice/CountPrime.cs" "3" <<'INPUT'
-257
INPUT

run_case "Sum of first 100000 natural numbers uses wide arithmetic" "Practice/Sum_Upto_n.cs" "5000050000" <<'INPUT'
100000
INPUT

run_case "Sum of natural numbers for a non-positive limit is zero" "Practice/Sum_Upto_n.cs" "0" <<'INPUT'
-5
INPUT


run_case "Perfect number 28" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
28
INPUT

run_case "Non-perfect number 12" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
12
INPUT

run_case "One is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
1
INPUT

run_case "Reverse odd positive integer" "Practice/Odd_Reverse.cs" "The reverse of the number : 531" <<'INPUT'
135
INPUT

run_case "Even integer is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
246
INPUT

run_case "Repeated digit sum" "Practice/RepeatedSum_Digit.cs" "2" <<'INPUT'
9875
INPUT

run_case "Repeated digit sum supports long minimum value" "Practice/RepeatedSum_Digit.cs" "8" <<'INPUT'
-9223372036854775808
INPUT

run_case "Sum contiguous numbers in mixed text" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Sum of digits divisible by three for a negative integer" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Count prime digits" "Practice/CountPrime.cs" "4" <<'INPUT'
a235789
INPUT

run_case "Maximum ASCII character" "Practice/MaximumAscii.cs" "t" <<'INPUT'
Arijit
INPUT

run_case "Maximum ASCII handles empty input" "Practice/MaximumAscii.cs" "NA" <<'INPUT'
INPUT

run_case "Smallest character" "Practice/Smallest_Character.cs" "a" <<'INPUT'
arijit
INPUT

run_case "Smallest character handles empty input" "Practice/Smallest_Character.cs" "NA" <<'INPUT'
INPUT

run_case "Find first index of character" "Practice/IndexNumber_Calculate.cs" "1" <<'INPUT'
Carrot
a
INPUT

run_case "Missing character index returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot
z
INPUT

run_case "Empty character index input returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot

INPUT

run_case "Character occurrence count" "Practice/charCount.cs" "2" <<'INPUT'
Priyanka
a
INPUT

run_case "Missing character occurrence returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka
z
INPUT

run_case "Empty character count target returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka

INPUT

run_case "Sum even integers including negatives" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [10, 15, 20, 25]\nSum of even numbers in the array: 30' <<'INPUT'
4
10 15 20 25
INPUT

run_case "Negative even integer array sum" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [-4, -3, 2]\nSum of even numbers in the array: -2' <<'INPUT'
3
-4 -3 2
INPUT

run_case "Sum up to ten" "Practice/Sum_Upto_n.cs" "55" <<'INPUT'
10
INPUT

run_case "Sum with a large supported input uses a wide accumulator" "Practice/Sum_Upto_n.cs" "2000001000000" <<'INPUT'
2000000
INPUT

run_case "First non-repeated character" "Practice/First_NonRepeated_Char.cs" "n" <<'INPUT'
minimum
INPUT

run_case "No non-repeated character prints empty output" "Practice/First_NonRepeated_Char.cs" "" <<'INPUT'
aabb
INPUT

run_case "Prefix before first repeated character" "Practice/First_Longest_Nonrepeated_Substring.cs" "Arij" <<'INPUT'
Arijit
INPUT

run_case "Unique input remains unchanged" "Practice/First_Longest_Nonrepeated_Substring.cs" "abc" <<'INPUT'
abc
INPUT


run_case "Characters at zero-based odd indexes" "Practice/Character_odd_place.cs" "rjt" <<'INPUT'
Arijit
INPUT

run_case "Words with consecutive vowels" "Practice/Consecutive2vowels.cs" "2" <<'INPUT'
I enjoy eating spaghetti and meatballs for dinner
INPUT

run_case "Consonants at one-based odd positions" "Practice/Consonent_OddPosition.cs" "hs" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Count vowels consonants and digits" "Practice/CountVowel.cs" $'Vowel : 3\nConsonant : 7\nNumber : 3' <<'INPUT'
Hello World 123!
INPUT

run_case "Count lowercase letters" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt
INPUT

run_case "Lowercase count ignores uppercase and punctuation" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt-123!
INPUT

run_case "Count words with repeated spaces and tabs" "Practice/Count_Word.cs" "Number of word : 4" <<'INPUT'
Kalyani  Government	Engineering College
INPUT

run_case "Fibonacci numbers up to twenty" "Practice/Fibonacci.cs" "0 1 1 2 3 5 8 13" <<'INPUT'
20
INPUT

run_case "Fibonacci includes zero limit" "Practice/Fibonacci.cs" "0" <<'INPUT'
0
INPUT

run_case "Find word count ignores punctuation but remains case sensitive" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 2" <<'INPUT'
Home, Sweet Home! home.
Home
INPUT

run_case "Find word count does not match different casing" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 0" <<'INPUT'
Home, Sweet Home! home.
HOME
INPUT

run_case "Split sentence into non-empty words" "Practice/IPA_practice1.cs" $'Kalyani\nGovt\nEng\nCollege' <<'INPUT'
Kalyani   Govt Eng College
INPUT

run_case "Find largest word" "Practice/LargestWord.cs" "The largest string is: funny" <<'INPUT'
He is so funny boy
INPUT

run_case "Find majority element" "Practice/Majority.cs" "The element : 2" <<'INPUT'
7
1 2 3 2 2 2 5
INPUT

run_case "No majority element" "Practice/Majority.cs" "There are no elements" <<'INPUT'
4
1 2 3 4
INPUT

run_case "Character frequencies preserve first appearance order" "Practice/Occurance.cs" $'b: 1\na: 3\nn: 2' <<'INPUT'
banana
INPUT

run_case "Character frequencies ignore whitespace" "Practice/Occurance.cs" $'a: 2\nb: 1' <<'INPUT'
a  b a
INPUT

run_case "Palindrome string" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
pop
INPUT

run_case "Palindrome check is case sensitive" "Practice/Palindrome.cs" "None" <<'INPUT'
Papa
INPUT

run_case "Empty string is a palindrome" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
INPUT

run_case "Positive perfect square" "Practice/PerfectSquareOrNot.cs" "Perfect Square" <<'INPUT'
49
INPUT

run_case "Negative number is not a perfect square" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
-4
INPUT

run_case "Large non-square integer" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
2147483647
INPUT


run_case "Remove consecutive duplicate characters" "Practice/Remove2ConsecutiveLetter.cs" "abcdef" <<'INPUT'
abbcddeff
INPUT

run_case "Remove all occurrences of a character" "Practice/RemoveLetter.cs" "Arjt" <<'INPUT'
Arijit
i
INPUT

run_case "Remove letter with empty target leaves input unchanged" "Practice/RemoveLetter.cs" "Arijit" <<'INPUT'
Arijit

INPUT

run_case "Remove duplicate characters preserving first appearance" "Practice/Remove_Duplicate.cs" "New string removing Duplicates : Arijt Ghos" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Remove vowels from a sentence" "Practice/Remove_Vowel.cs" "rjt Ghsh" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Decode single digit repetition counts" "Practice/RepeatedNumber.cs" "aabbbc" <<'INPUT'
a2b3c1
INPUT

run_case "Decode multi-digit repetition counts" "Practice/RepeatedNumber.cs" "aaaaaaaaaaaab" <<'INPUT'
a12b1
INPUT

run_case "Reverse a string" "Practice/ReverseString.cs" "tijirA" <<'INPUT'
Arijit
INPUT

run_case "Group employees by city preserving city order" "Practice/Set_Employees_By_Location.cs" $'Number of Employee: 1> Enter name: Enter city: 2> Enter name: Enter city: 3> Enter name: Enter city: Kolkata: A,C\nBengaluru: B' <<'INPUT'
3
A
Kolkata
B
Bengaluru
C
Kolkata
INPUT

run_case "Sort books by ascending price and preserve equal-price order" "Practice/SortBookByPrice.cs" $'2 B AuthorB 10.0\n3 C AuthorC 20.0\n4 D AuthorD 20.0\n1 A AuthorA 30.0' <<'INPUT'
1
A
AuthorA
30
2
B
AuthorB
10
3
C
AuthorC
20
4
D
AuthorD
20
INPUT


run_case "Parse ISBN-13 groups using the supplied sample" "Practice/Split.cs" $'Enter ISBN: \nGSI Prefix: 978\nGroup Identifier: 0\nPublisher Code: 13\nItem Number: 110362\nCheck Digit: 8' <<'INPUT'
978-0-13-110362-8
INPUT

run_case "Reject malformed ISBN group layout" "Practice/Split.cs" $'Enter ISBN: \nInvalid ISBN' <<'INPUT'
978-0-13-110362-88
INPUT

run_case "Sum even values from five integers on separate lines" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10
5
20
8
13
INPUT

run_case "Sum even values accepts one-line input" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10 5 20 8 13
INPUT

run_case "Sum prime digits and ignore a leading minus sign" "Practice/Sum_Prime_Digits.cs" "Sum of the prime digits: 17" <<'INPUT'
-2345678910
INPUT

run_case "No prime digits returns message" "Practice/Sum_Prime_Digits.cs" "No prime digits found" <<'INPUT'
18049
INPUT

run_case "Unique characters preserve first appearance in lowercase" "Practice/UniqueCharacters.cs" "xperinc" <<'INPUT'
xperience
INPUT

run_case "Average values between two present limits" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
1
4
INPUT

run_case "Average limits work when supplied in reverse order" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
4
1
INPUT

run_case "Average with adjacent limits reports no interior elements" "Practice/avg.cs" "No elements between limits" <<'INPUT'
3
1 2 3
1
2
INPUT

run_case "Even digit count threshold is true" "Practice/evencheck.cs" "True" <<'INPUT'
2468
INPUT

run_case "Even digit count below threshold is false" "Practice/evencheck.cs" "False" <<'INPUT'
12345
INPUT

run_case "Even digit count handles negative numbers" "Practice/evencheck.cs" "True" <<'INPUT'
-246
INPUT

run_case "Even digit count rejects non-numeric characters" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
24a6
INPUT

run_case "Even digit count rejects a misplaced sign" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
1-2
INPUT

run_case "Even digit count rejects a sign without digits" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
+
INPUT

run_case "Count star and hash difference" "Practice/practice2.cs" "1" <<'INPUT'
***##
INPUT

run_case "Multiplication table through requested limit" "Practice/table.cs" $'3 x 1 = 3\n3 x 2 = 6\n3 x 3 = 9\n3 x 4 = 12\n3 x 5 = 15' <<'INPUT'
3 5
INPUT

run_case "Footwear count and second-highest brand price" "Practice/test.cs" $'4\n200' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Nike
INPUT

run_case "Footwear brand missing is handled" "Practice/test.cs" $'4\nBrand not available' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Puma
INPUT

run_case "Sort three names in dictionary order" "Practice/SortingName.cs" $'Arijit\nArnab\nMinaz' <<'INPUT'
Arijit
Minaz
Arnab
INPUT

run_case "Count spaces and non-space characters" "Practice/Space_Count.cs" $'Number of space : 3\nNumber of character : 14' <<'INPUT'
Arijit is bad boy
INPUT

run_case "Convert a string into a character array" "Practice/StringToArray.cs" "[A, r, i, j, i, t]" <<'INPUT'
Arijit
INPUT

run_case "Sum even digits in a number string" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 20" <<'INPUT'
1234567890
INPUT

echo "========================================"
echo "Practice regression summary: $PASS_COUNT passed, $FAIL_COUNT failed"
if [[ "$FAIL_COUNT" -gt 0 ]]; then
    exit 1
fi
2#B\n3#C\n2' <<'INPUT'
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

run_case "Second-lowest distinct salary skips duplicate minimum values" "Practice/2nd_Lowest_Salary/Solution.cs" $'3#C\n2' <<'INPUT'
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
100
3
C
35
M
200
4
D
30
F
200
30
INPUT

run_case "Second-lowest salary returns null for one employee" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\n1' <<'INPUT'
1
1
A
25
M
100
25
INPUT

run_case "Second-lowest salary returns null for an empty employee list" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\nNo employee found for the given age' <<'INPUT'
0
25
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


run_case "Missing numbers are found even when input is unsorted" "Practice/Missing.cs" "3 5 6 7 10 13" <<'INPUT'
14 1 4 2 8 9 11 12
INPUT

repeat_input="Hello@123World456"
repeat_expected="The array conversion: [Hello, @, 123, World, 456]"
repeat_expected+=$'\n'
for ((i = 0; i < 8; i++)); do
    repeat_expected+="$repeat_input"
done
run_case "Repeat count uses one-based numeric-token positions" "Practice/RepeatString.cs" "$repeat_expected" <<'INPUT'
Hello@123World456
INPUT

run_case "RepeatString preserves whitespace as a punctuation token" "Practice/RepeatString.cs" $'The array conversion: [A,   , 12,  , B]\nA  12 BA  12 BA  12 B' <<'INPUT'
A  12 B
INPUT

run_case "Vehicle wheel calculation valid case" "Practice/practice1.cs" $'Value of V :Value of W :FW = 5\nTW = 5' <<'INPUT'
10
30
INPUT

run_case "Vehicle wheel calculation rejects impossible wheel count" "Practice/practice1.cs" "Value of V :Value of W :Invalid input" <<'INPUT'
1
100
INPUT

run_case "Cruise guest count calculates maximum occupancy" "Practice/practice3.cs" $'Enter number of time : Entry 1:Entry 2:Entry 3:Leave 1:Leave 2:Leave 3:7 4 9 \nMaximum number of guests on cruise at an instance : 9' <<'INPUT'
3
10
5
7
3
8
2
INPUT

run_case "Cruise guest count rejects zero time points" "Practice/practice3.cs" "Enter number of time : Invalid input" <<'INPUT'
0
INPUT

run_case "Company handles zero employees without indexing an empty array" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nAverage salary: 0.0\nMax salary: 0.0\nEmployees with designation: ' <<'INPUT'
Acme
0
Manager
INPUT

run_case "Company sample calculates averages and filters designation case-insensitively" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nEmployee 1:\nEnter id: Enter name: Enter designation: Enter salary: Employee 2:\nEnter id: Enter name: Enter designation: Enter salary: Employee 3:\nEnter id: Enter name: Enter designation: Enter salary: Average salary: 4500.0\nMax salary: 5000.0\nEmployees with designation: ID: 102, Name: Jane Doe, Designation: Engineer, Salary: 4000.0\nID: 103, Name: Bob Johnson, Designation: Engineer, Salary: 4500.0' <<'INPUT'
ABC Company
3
101
John Smith
Manager
5000
102
Jane Doe
Engineer
4000
103
Bob Johnson
Engineer
4500
eNgInEeR
INPUT

run_case "Uppercase word search handles repeated spaces" "Practice/Find_UpperCase.cs" $'The words starts with capital letter: \nThe\nBrown\nFox' <<'INPUT'
The  quick Brown   Fox jumps over the lazy dog
INPUT

run_case "First and last letter check handles repeated spaces" "Practice/Same_1st_2nd_Letter.cs" "2" <<'INPUT'
Anna  asked about  Ginseng recipe
INPUT

run_case "Last character extraction handles leading and trailing spaces" "Practice/LastChar.cs" "itge" <<'INPUT'
  Kalyani Government Engineering College  
INPUT

run_case "Palindrome word search ignores repeated whitespace" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nnitin\nI\nmalayalam\nThe number of palindrom words: 3' <<'INPUT'
My  name is nitin and I can speak malayalam
INPUT

run_case "Palindrome word search reports no-match message" "Practice/Palindrome_in_String.cs" $'Enter a string: \nNo such palindrom words' <<'INPUT'
This is not one
INPUT

run_case "Palindrome word search preserves case and punctuation" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nlevel\nThe number of palindrom words: 1' <<'INPUT'
Madam madam, level
INPUT

run_case "Player with zero runs is still a valid match" "Practice/PlayerIPA.cs" $'0\n4\n2' <<'INPUT'
1
A
0
Batsman
Test
2
B
10
Batsman
ODI
3
C
5
Bowler
Test
4
D
20
Batsman
ODI
Batsman
ODI
INPUT

run_case "Player search preserves original no-match message" "Practice/PlayerIPA.cs" $'No such player\nNo Player with given match Type' <<'INPUT'
1
A
10
Batsman
Test
2
B
20
Bowler
ODI
3
C
30
Batsman
Test
4
D
40
Bowler
ODI
Keeper
T20
INPUT

run_case "Maximum prime in diagonals excludes one and finds 13" "Practice/MaximumPrimeInDiagMatrix.cs" $'Enter number of row/column :[8, 7, 4]\n[12, 7, 13, 8, 7, 4]\n[7, 13, 7]\nThe maximum prime : 13' <<'INPUT'
3
12 4 8
5 7 6
4 8 13
INPUT


run_case "Perfect number six" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
6
INPUT

run_case "Zero is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
0
INPUT

run_case "Negative odd number reverses with its sign" "Practice/Odd_Reverse.cs" "The reverse of the number : -321" <<'INPUT'
-123
INPUT

run_case "Even number is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
234
INPUT

run_case "Repeated digit sum handles negative values" "Practice/RepeatedSum_Digit.cs" "6" <<'INPUT'
-195
INPUT

run_case "Number extraction reads the supplied input string" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Divisibility by three handles negative input" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Even digit sum ignores a leading minus sign" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 12" <<'INPUT'
-123456
INPUT

run_case "Prime digit count ignores a negative sign" "Practice/CountPrime.cs" "3" <<'INPUT'
-257
INPUT

run_case "Sum of first 100000 natural numbers uses wide arithmetic" "Practice/Sum_Upto_n.cs" "5000050000" <<'INPUT'
100000
INPUT

run_case "Sum of natural numbers for a non-positive limit is zero" "Practice/Sum_Upto_n.cs" "0" <<'INPUT'
-5
INPUT


run_case "Perfect number 28" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
28
INPUT

run_case "Non-perfect number 12" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
12
INPUT

run_case "One is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
1
INPUT

run_case "Reverse odd positive integer" "Practice/Odd_Reverse.cs" "The reverse of the number : 531" <<'INPUT'
135
INPUT

run_case "Even integer is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
246
INPUT

run_case "Repeated digit sum" "Practice/RepeatedSum_Digit.cs" "2" <<'INPUT'
9875
INPUT

run_case "Repeated digit sum supports long minimum value" "Practice/RepeatedSum_Digit.cs" "8" <<'INPUT'
-9223372036854775808
INPUT

run_case "Sum contiguous numbers in mixed text" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Sum of digits divisible by three for a negative integer" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Count prime digits" "Practice/CountPrime.cs" "4" <<'INPUT'
a235789
INPUT

run_case "Maximum ASCII character" "Practice/MaximumAscii.cs" "t" <<'INPUT'
Arijit
INPUT

run_case "Maximum ASCII handles empty input" "Practice/MaximumAscii.cs" "NA" <<'INPUT'
INPUT

run_case "Smallest character" "Practice/Smallest_Character.cs" "a" <<'INPUT'
arijit
INPUT

run_case "Smallest character handles empty input" "Practice/Smallest_Character.cs" "NA" <<'INPUT'
INPUT

run_case "Find first index of character" "Practice/IndexNumber_Calculate.cs" "1" <<'INPUT'
Carrot
a
INPUT

run_case "Missing character index returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot
z
INPUT

run_case "Empty character index input returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot

INPUT

run_case "Character occurrence count" "Practice/charCount.cs" "2" <<'INPUT'
Priyanka
a
INPUT

run_case "Missing character occurrence returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka
z
INPUT

run_case "Empty character count target returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka

INPUT

run_case "Sum even integers including negatives" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [10, 15, 20, 25]\nSum of even numbers in the array: 30' <<'INPUT'
4
10 15 20 25
INPUT

run_case "Negative even integer array sum" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [-4, -3, 2]\nSum of even numbers in the array: -2' <<'INPUT'
3
-4 -3 2
INPUT

run_case "Sum up to ten" "Practice/Sum_Upto_n.cs" "55" <<'INPUT'
10
INPUT

run_case "Sum with a large supported input uses a wide accumulator" "Practice/Sum_Upto_n.cs" "2000001000000" <<'INPUT'
2000000
INPUT

run_case "First non-repeated character" "Practice/First_NonRepeated_Char.cs" "n" <<'INPUT'
minimum
INPUT

run_case "No non-repeated character prints empty output" "Practice/First_NonRepeated_Char.cs" "" <<'INPUT'
aabb
INPUT

run_case "Prefix before first repeated character" "Practice/First_Longest_Nonrepeated_Substring.cs" "Arij" <<'INPUT'
Arijit
INPUT

run_case "Unique input remains unchanged" "Practice/First_Longest_Nonrepeated_Substring.cs" "abc" <<'INPUT'
abc
INPUT


run_case "Characters at zero-based odd indexes" "Practice/Character_odd_place.cs" "rjt" <<'INPUT'
Arijit
INPUT

run_case "Words with consecutive vowels" "Practice/Consecutive2vowels.cs" "2" <<'INPUT'
I enjoy eating spaghetti and meatballs for dinner
INPUT

run_case "Consonants at one-based odd positions" "Practice/Consonent_OddPosition.cs" "hs" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Count vowels consonants and digits" "Practice/CountVowel.cs" $'Vowel : 3\nConsonant : 7\nNumber : 3' <<'INPUT'
Hello World 123!
INPUT

run_case "Count lowercase letters" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt
INPUT

run_case "Lowercase count ignores uppercase and punctuation" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt-123!
INPUT

run_case "Count words with repeated spaces and tabs" "Practice/Count_Word.cs" "Number of word : 4" <<'INPUT'
Kalyani  Government	Engineering College
INPUT

run_case "Fibonacci numbers up to twenty" "Practice/Fibonacci.cs" "0 1 1 2 3 5 8 13" <<'INPUT'
20
INPUT

run_case "Fibonacci includes zero limit" "Practice/Fibonacci.cs" "0" <<'INPUT'
0
INPUT

run_case "Find word count ignores punctuation but remains case sensitive" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 2" <<'INPUT'
Home, Sweet Home! home.
Home
INPUT

run_case "Find word count does not match different casing" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 0" <<'INPUT'
Home, Sweet Home! home.
HOME
INPUT

run_case "Split sentence into non-empty words" "Practice/IPA_practice1.cs" $'Kalyani\nGovt\nEng\nCollege' <<'INPUT'
Kalyani   Govt Eng College
INPUT

run_case "Find largest word" "Practice/LargestWord.cs" "The largest string is: funny" <<'INPUT'
He is so funny boy
INPUT

run_case "Find majority element" "Practice/Majority.cs" "The element : 2" <<'INPUT'
7
1 2 3 2 2 2 5
INPUT

run_case "No majority element" "Practice/Majority.cs" "There are no elements" <<'INPUT'
4
1 2 3 4
INPUT

run_case "Character frequencies preserve first appearance order" "Practice/Occurance.cs" $'b: 1\na: 3\nn: 2' <<'INPUT'
banana
INPUT

run_case "Character frequencies ignore whitespace" "Practice/Occurance.cs" $'a: 2\nb: 1' <<'INPUT'
a  b a
INPUT

run_case "Palindrome string" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
pop
INPUT

run_case "Palindrome check is case sensitive" "Practice/Palindrome.cs" "None" <<'INPUT'
Papa
INPUT

run_case "Empty string is a palindrome" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
INPUT

run_case "Positive perfect square" "Practice/PerfectSquareOrNot.cs" "Perfect Square" <<'INPUT'
49
INPUT

run_case "Negative number is not a perfect square" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
-4
INPUT

run_case "Large non-square integer" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
2147483647
INPUT


run_case "Remove consecutive duplicate characters" "Practice/Remove2ConsecutiveLetter.cs" "abcdef" <<'INPUT'
abbcddeff
INPUT

run_case "Remove all occurrences of a character" "Practice/RemoveLetter.cs" "Arjt" <<'INPUT'
Arijit
i
INPUT

run_case "Remove letter with empty target leaves input unchanged" "Practice/RemoveLetter.cs" "Arijit" <<'INPUT'
Arijit

INPUT

run_case "Remove duplicate characters preserving first appearance" "Practice/Remove_Duplicate.cs" "New string removing Duplicates : Arijt Ghos" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Remove vowels from a sentence" "Practice/Remove_Vowel.cs" "rjt Ghsh" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Decode single digit repetition counts" "Practice/RepeatedNumber.cs" "aabbbc" <<'INPUT'
a2b3c1
INPUT

run_case "Decode multi-digit repetition counts" "Practice/RepeatedNumber.cs" "aaaaaaaaaaaab" <<'INPUT'
a12b1
INPUT

run_case "Reverse a string" "Practice/ReverseString.cs" "tijirA" <<'INPUT'
Arijit
INPUT

run_case "Group employees by city preserving city order" "Practice/Set_Employees_By_Location.cs" $'Number of Employee: 1> Enter name: Enter city: 2> Enter name: Enter city: 3> Enter name: Enter city: Kolkata: A,C\nBengaluru: B' <<'INPUT'
3
A
Kolkata
B
Bengaluru
C
Kolkata
INPUT

run_case "Sort books by ascending price and preserve equal-price order" "Practice/SortBookByPrice.cs" $'2 B AuthorB 10.0\n3 C AuthorC 20.0\n4 D AuthorD 20.0\n1 A AuthorA 30.0' <<'INPUT'
1
A
AuthorA
30
2
B
AuthorB
10
3
C
AuthorC
20
4
D
AuthorD
20
INPUT


run_case "Parse ISBN-13 groups using the supplied sample" "Practice/Split.cs" $'Enter ISBN: \nGSI Prefix: 978\nGroup Identifier: 0\nPublisher Code: 13\nItem Number: 110362\nCheck Digit: 8' <<'INPUT'
978-0-13-110362-8
INPUT

run_case "Reject malformed ISBN group layout" "Practice/Split.cs" $'Enter ISBN: \nInvalid ISBN' <<'INPUT'
978-0-13-110362-88
INPUT

run_case "Sum even values from five integers on separate lines" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10
5
20
8
13
INPUT

run_case "Sum even values accepts one-line input" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10 5 20 8 13
INPUT

run_case "Sum prime digits and ignore a leading minus sign" "Practice/Sum_Prime_Digits.cs" "Sum of the prime digits: 17" <<'INPUT'
-2345678910
INPUT

run_case "No prime digits returns message" "Practice/Sum_Prime_Digits.cs" "No prime digits found" <<'INPUT'
18049
INPUT

run_case "Unique characters preserve first appearance in lowercase" "Practice/UniqueCharacters.cs" "xperinc" <<'INPUT'
xperience
INPUT

run_case "Average values between two present limits" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
1
4
INPUT

run_case "Average limits work when supplied in reverse order" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
4
1
INPUT

run_case "Average with adjacent limits reports no interior elements" "Practice/avg.cs" "No elements between limits" <<'INPUT'
3
1 2 3
1
2
INPUT

run_case "Even digit count threshold is true" "Practice/evencheck.cs" "True" <<'INPUT'
2468
INPUT

run_case "Even digit count below threshold is false" "Practice/evencheck.cs" "False" <<'INPUT'
12345
INPUT

run_case "Even digit count handles negative numbers" "Practice/evencheck.cs" "True" <<'INPUT'
-246
INPUT

run_case "Even digit count rejects non-numeric characters" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
24a6
INPUT

run_case "Even digit count rejects a misplaced sign" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
1-2
INPUT

run_case "Even digit count rejects a sign without digits" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
+
INPUT

run_case "Count star and hash difference" "Practice/practice2.cs" "1" <<'INPUT'
***##
INPUT

run_case "Multiplication table through requested limit" "Practice/table.cs" $'3 x 1 = 3\n3 x 2 = 6\n3 x 3 = 9\n3 x 4 = 12\n3 x 5 = 15' <<'INPUT'
3 5
INPUT

run_case "Footwear count and second-highest brand price" "Practice/test.cs" $'4\n200' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Nike
INPUT

run_case "Footwear brand missing is handled" "Practice/test.cs" $'4\nBrand not available' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Puma
INPUT

run_case "Sort three names in dictionary order" "Practice/SortingName.cs" $'Arijit\nArnab\nMinaz' <<'INPUT'
Arijit
Minaz
Arnab
INPUT

run_case "Count spaces and non-space characters" "Practice/Space_Count.cs" $'Number of space : 3\nNumber of character : 14' <<'INPUT'
Arijit is bad boy
INPUT

run_case "Convert a string into a character array" "Practice/StringToArray.cs" "[A, r, i, j, i, t]" <<'INPUT'
Arijit
INPUT

run_case "Sum even digits in a number string" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 20" <<'INPUT'
1234567890
INPUT

echo "========================================"
echo "Practice regression summary: $PASS_COUNT passed, $FAIL_COUNT failed"
if [[ "$FAIL_COUNT" -gt 0 ]]; then
    exit 1
fi
Vowel : 0\nConsonant : 0\nNumber : 0' <<'INPUT'

INPUT

run_case "Word counter handles an empty sentence" "Practice/Count_Word.cs" "Number of word : 0" <<'INPUT'

INPUT

run_case "Word printer handles an empty sentence" "Practice/IPA_practice1.cs" "" <<'INPUT'

INPUT

run_case "Largest-word finder handles an empty sentence" "Practice/LargestWord.cs" "The largest string is: " <<'INPUT'

INPUT

run_case "Consecutive duplicate remover collapses a full repeated run" "Practice/Remove2ConsecutiveLetter.cs" "a" <<'INPUT'
aaaaaa
INPUT

run_case "Duplicate-character remover remains case-sensitive" "Practice/Remove_Duplicate.cs" "New string removing Duplicates : Aa" <<'INPUT'
AaA
INPUT

run_case "Vowel remover handles a string made entirely of vowels" "Practice/Remove_Vowel.cs" "" <<'INPUT'
AEIOUaeiou
INPUT

run_case "String reversal preserves embedded spaces" "Practice/ReverseString.cs" "c ba" <<'INPUT'
ab c
INPUT

run_case "Employee grouping handles zero employees" "Practice/Set_Employees_By_Location.cs" "Number of Employee: " <<'INPUT'
0
INPUT

run_case "Unique-character extraction lowercases before deduplication" "Practice/UniqueCharacters.cs" "abc" <<'INPUT'
AaBBcc
INPUT

run_case "Star-hash difference is zero when neither symbol occurs" "Practice/practice2.cs" "0" <<'INPUT'
plain text
INPUT

run_case "Multiplication table prints nothing for a non-positive limit" "Practice/table.cs" "" <<'INPUT'
3 -1
INPUT

run_case "Name sorting preserves duplicates" "Practice/SortingName.cs" 
echo "Practice regression summary: $PASS_COUNT passed, $FAIL_COUNT failed"
if [[ "$FAIL_COUNT" -gt 0 ]]; then
    exit 1
fi
2#B\n3#C\n2' <<'INPUT'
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

run_case "Second-lowest distinct salary skips duplicate minimum values" "Practice/2nd_Lowest_Salary/Solution.cs" $'3#C\n2' <<'INPUT'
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
100
3
C
35
M
200
4
D
30
F
200
30
INPUT

run_case "Second-lowest salary returns null for one employee" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\n1' <<'INPUT'
1
1
A
25
M
100
25
INPUT

run_case "Second-lowest salary returns null for an empty employee list" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\nNo employee found for the given age' <<'INPUT'
0
25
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


run_case "Missing numbers are found even when input is unsorted" "Practice/Missing.cs" "3 5 6 7 10 13" <<'INPUT'
14 1 4 2 8 9 11 12
INPUT

repeat_input="Hello@123World456"
repeat_expected="The array conversion: [Hello, @, 123, World, 456]"
repeat_expected+=$'\n'
for ((i = 0; i < 8; i++)); do
    repeat_expected+="$repeat_input"
done
run_case "Repeat count uses one-based numeric-token positions" "Practice/RepeatString.cs" "$repeat_expected" <<'INPUT'
Hello@123World456
INPUT

run_case "RepeatString preserves whitespace as a punctuation token" "Practice/RepeatString.cs" $'The array conversion: [A,   , 12,  , B]\nA  12 BA  12 BA  12 B' <<'INPUT'
A  12 B
INPUT

run_case "Vehicle wheel calculation valid case" "Practice/practice1.cs" $'Value of V :Value of W :FW = 5\nTW = 5' <<'INPUT'
10
30
INPUT

run_case "Vehicle wheel calculation rejects impossible wheel count" "Practice/practice1.cs" "Value of V :Value of W :Invalid input" <<'INPUT'
1
100
INPUT

run_case "Cruise guest count calculates maximum occupancy" "Practice/practice3.cs" $'Enter number of time : Entry 1:Entry 2:Entry 3:Leave 1:Leave 2:Leave 3:7 4 9 \nMaximum number of guests on cruise at an instance : 9' <<'INPUT'
3
10
5
7
3
8
2
INPUT

run_case "Cruise guest count rejects zero time points" "Practice/practice3.cs" "Enter number of time : Invalid input" <<'INPUT'
0
INPUT

run_case "Company handles zero employees without indexing an empty array" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nAverage salary: 0.0\nMax salary: 0.0\nEmployees with designation: ' <<'INPUT'
Acme
0
Manager
INPUT

run_case "Company sample calculates averages and filters designation case-insensitively" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nEmployee 1:\nEnter id: Enter name: Enter designation: Enter salary: Employee 2:\nEnter id: Enter name: Enter designation: Enter salary: Employee 3:\nEnter id: Enter name: Enter designation: Enter salary: Average salary: 4500.0\nMax salary: 5000.0\nEmployees with designation: ID: 102, Name: Jane Doe, Designation: Engineer, Salary: 4000.0\nID: 103, Name: Bob Johnson, Designation: Engineer, Salary: 4500.0' <<'INPUT'
ABC Company
3
101
John Smith
Manager
5000
102
Jane Doe
Engineer
4000
103
Bob Johnson
Engineer
4500
eNgInEeR
INPUT

run_case "Uppercase word search handles repeated spaces" "Practice/Find_UpperCase.cs" $'The words starts with capital letter: \nThe\nBrown\nFox' <<'INPUT'
The  quick Brown   Fox jumps over the lazy dog
INPUT

run_case "First and last letter check handles repeated spaces" "Practice/Same_1st_2nd_Letter.cs" "2" <<'INPUT'
Anna  asked about  Ginseng recipe
INPUT

run_case "Last character extraction handles leading and trailing spaces" "Practice/LastChar.cs" "itge" <<'INPUT'
  Kalyani Government Engineering College  
INPUT

run_case "Palindrome word search ignores repeated whitespace" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nnitin\nI\nmalayalam\nThe number of palindrom words: 3' <<'INPUT'
My  name is nitin and I can speak malayalam
INPUT

run_case "Palindrome word search reports no-match message" "Practice/Palindrome_in_String.cs" $'Enter a string: \nNo such palindrom words' <<'INPUT'
This is not one
INPUT

run_case "Palindrome word search preserves case and punctuation" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nlevel\nThe number of palindrom words: 1' <<'INPUT'
Madam madam, level
INPUT

run_case "Player with zero runs is still a valid match" "Practice/PlayerIPA.cs" $'0\n4\n2' <<'INPUT'
1
A
0
Batsman
Test
2
B
10
Batsman
ODI
3
C
5
Bowler
Test
4
D
20
Batsman
ODI
Batsman
ODI
INPUT

run_case "Player search preserves original no-match message" "Practice/PlayerIPA.cs" $'No such player\nNo Player with given match Type' <<'INPUT'
1
A
10
Batsman
Test
2
B
20
Bowler
ODI
3
C
30
Batsman
Test
4
D
40
Bowler
ODI
Keeper
T20
INPUT

run_case "Maximum prime in diagonals excludes one and finds 13" "Practice/MaximumPrimeInDiagMatrix.cs" $'Enter number of row/column :[8, 7, 4]\n[12, 7, 13, 8, 7, 4]\n[7, 13, 7]\nThe maximum prime : 13' <<'INPUT'
3
12 4 8
5 7 6
4 8 13
INPUT


run_case "Perfect number six" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
6
INPUT

run_case "Zero is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
0
INPUT

run_case "Negative odd number reverses with its sign" "Practice/Odd_Reverse.cs" "The reverse of the number : -321" <<'INPUT'
-123
INPUT

run_case "Even number is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
234
INPUT

run_case "Repeated digit sum handles negative values" "Practice/RepeatedSum_Digit.cs" "6" <<'INPUT'
-195
INPUT

run_case "Number extraction reads the supplied input string" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Divisibility by three handles negative input" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Even digit sum ignores a leading minus sign" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 12" <<'INPUT'
-123456
INPUT

run_case "Prime digit count ignores a negative sign" "Practice/CountPrime.cs" "3" <<'INPUT'
-257
INPUT

run_case "Sum of first 100000 natural numbers uses wide arithmetic" "Practice/Sum_Upto_n.cs" "5000050000" <<'INPUT'
100000
INPUT

run_case "Sum of natural numbers for a non-positive limit is zero" "Practice/Sum_Upto_n.cs" "0" <<'INPUT'
-5
INPUT


run_case "Perfect number 28" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
28
INPUT

run_case "Non-perfect number 12" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
12
INPUT

run_case "One is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
1
INPUT

run_case "Reverse odd positive integer" "Practice/Odd_Reverse.cs" "The reverse of the number : 531" <<'INPUT'
135
INPUT

run_case "Even integer is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
246
INPUT

run_case "Repeated digit sum" "Practice/RepeatedSum_Digit.cs" "2" <<'INPUT'
9875
INPUT

run_case "Repeated digit sum supports long minimum value" "Practice/RepeatedSum_Digit.cs" "8" <<'INPUT'
-9223372036854775808
INPUT

run_case "Sum contiguous numbers in mixed text" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Sum of digits divisible by three for a negative integer" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Count prime digits" "Practice/CountPrime.cs" "4" <<'INPUT'
a235789
INPUT

run_case "Maximum ASCII character" "Practice/MaximumAscii.cs" "t" <<'INPUT'
Arijit
INPUT

run_case "Maximum ASCII handles empty input" "Practice/MaximumAscii.cs" "NA" <<'INPUT'
INPUT

run_case "Smallest character" "Practice/Smallest_Character.cs" "a" <<'INPUT'
arijit
INPUT

run_case "Smallest character handles empty input" "Practice/Smallest_Character.cs" "NA" <<'INPUT'
INPUT

run_case "Find first index of character" "Practice/IndexNumber_Calculate.cs" "1" <<'INPUT'
Carrot
a
INPUT

run_case "Missing character index returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot
z
INPUT

run_case "Empty character index input returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot

INPUT

run_case "Character occurrence count" "Practice/charCount.cs" "2" <<'INPUT'
Priyanka
a
INPUT

run_case "Missing character occurrence returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka
z
INPUT

run_case "Empty character count target returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka

INPUT

run_case "Sum even integers including negatives" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [10, 15, 20, 25]\nSum of even numbers in the array: 30' <<'INPUT'
4
10 15 20 25
INPUT

run_case "Negative even integer array sum" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [-4, -3, 2]\nSum of even numbers in the array: -2' <<'INPUT'
3
-4 -3 2
INPUT

run_case "Sum up to ten" "Practice/Sum_Upto_n.cs" "55" <<'INPUT'
10
INPUT

run_case "Sum with a large supported input uses a wide accumulator" "Practice/Sum_Upto_n.cs" "2000001000000" <<'INPUT'
2000000
INPUT

run_case "First non-repeated character" "Practice/First_NonRepeated_Char.cs" "n" <<'INPUT'
minimum
INPUT

run_case "No non-repeated character prints empty output" "Practice/First_NonRepeated_Char.cs" "" <<'INPUT'
aabb
INPUT

run_case "Prefix before first repeated character" "Practice/First_Longest_Nonrepeated_Substring.cs" "Arij" <<'INPUT'
Arijit
INPUT

run_case "Unique input remains unchanged" "Practice/First_Longest_Nonrepeated_Substring.cs" "abc" <<'INPUT'
abc
INPUT


run_case "Characters at zero-based odd indexes" "Practice/Character_odd_place.cs" "rjt" <<'INPUT'
Arijit
INPUT

run_case "Words with consecutive vowels" "Practice/Consecutive2vowels.cs" "2" <<'INPUT'
I enjoy eating spaghetti and meatballs for dinner
INPUT

run_case "Consonants at one-based odd positions" "Practice/Consonent_OddPosition.cs" "hs" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Count vowels consonants and digits" "Practice/CountVowel.cs" $'Vowel : 3\nConsonant : 7\nNumber : 3' <<'INPUT'
Hello World 123!
INPUT

run_case "Count lowercase letters" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt
INPUT

run_case "Lowercase count ignores uppercase and punctuation" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt-123!
INPUT

run_case "Count words with repeated spaces and tabs" "Practice/Count_Word.cs" "Number of word : 4" <<'INPUT'
Kalyani  Government	Engineering College
INPUT

run_case "Fibonacci numbers up to twenty" "Practice/Fibonacci.cs" "0 1 1 2 3 5 8 13" <<'INPUT'
20
INPUT

run_case "Fibonacci includes zero limit" "Practice/Fibonacci.cs" "0" <<'INPUT'
0
INPUT

run_case "Find word count ignores punctuation but remains case sensitive" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 2" <<'INPUT'
Home, Sweet Home! home.
Home
INPUT

run_case "Find word count does not match different casing" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 0" <<'INPUT'
Home, Sweet Home! home.
HOME
INPUT

run_case "Split sentence into non-empty words" "Practice/IPA_practice1.cs" $'Kalyani\nGovt\nEng\nCollege' <<'INPUT'
Kalyani   Govt Eng College
INPUT

run_case "Find largest word" "Practice/LargestWord.cs" "The largest string is: funny" <<'INPUT'
He is so funny boy
INPUT

run_case "Find majority element" "Practice/Majority.cs" "The element : 2" <<'INPUT'
7
1 2 3 2 2 2 5
INPUT

run_case "No majority element" "Practice/Majority.cs" "There are no elements" <<'INPUT'
4
1 2 3 4
INPUT

run_case "Character frequencies preserve first appearance order" "Practice/Occurance.cs" $'b: 1\na: 3\nn: 2' <<'INPUT'
banana
INPUT

run_case "Character frequencies ignore whitespace" "Practice/Occurance.cs" $'a: 2\nb: 1' <<'INPUT'
a  b a
INPUT

run_case "Palindrome string" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
pop
INPUT

run_case "Palindrome check is case sensitive" "Practice/Palindrome.cs" "None" <<'INPUT'
Papa
INPUT

run_case "Empty string is a palindrome" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
INPUT

run_case "Positive perfect square" "Practice/PerfectSquareOrNot.cs" "Perfect Square" <<'INPUT'
49
INPUT

run_case "Negative number is not a perfect square" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
-4
INPUT

run_case "Large non-square integer" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
2147483647
INPUT


run_case "Remove consecutive duplicate characters" "Practice/Remove2ConsecutiveLetter.cs" "abcdef" <<'INPUT'
abbcddeff
INPUT

run_case "Remove all occurrences of a character" "Practice/RemoveLetter.cs" "Arjt" <<'INPUT'
Arijit
i
INPUT

run_case "Remove letter with empty target leaves input unchanged" "Practice/RemoveLetter.cs" "Arijit" <<'INPUT'
Arijit

INPUT

run_case "Remove duplicate characters preserving first appearance" "Practice/Remove_Duplicate.cs" "New string removing Duplicates : Arijt Ghos" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Remove vowels from a sentence" "Practice/Remove_Vowel.cs" "rjt Ghsh" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Decode single digit repetition counts" "Practice/RepeatedNumber.cs" "aabbbc" <<'INPUT'
a2b3c1
INPUT

run_case "Decode multi-digit repetition counts" "Practice/RepeatedNumber.cs" "aaaaaaaaaaaab" <<'INPUT'
a12b1
INPUT

run_case "Reverse a string" "Practice/ReverseString.cs" "tijirA" <<'INPUT'
Arijit
INPUT

run_case "Group employees by city preserving city order" "Practice/Set_Employees_By_Location.cs" $'Number of Employee: 1> Enter name: Enter city: 2> Enter name: Enter city: 3> Enter name: Enter city: Kolkata: A,C\nBengaluru: B' <<'INPUT'
3
A
Kolkata
B
Bengaluru
C
Kolkata
INPUT

run_case "Sort books by ascending price and preserve equal-price order" "Practice/SortBookByPrice.cs" $'2 B AuthorB 10.0\n3 C AuthorC 20.0\n4 D AuthorD 20.0\n1 A AuthorA 30.0' <<'INPUT'
1
A
AuthorA
30
2
B
AuthorB
10
3
C
AuthorC
20
4
D
AuthorD
20
INPUT


run_case "Parse ISBN-13 groups using the supplied sample" "Practice/Split.cs" $'Enter ISBN: \nGSI Prefix: 978\nGroup Identifier: 0\nPublisher Code: 13\nItem Number: 110362\nCheck Digit: 8' <<'INPUT'
978-0-13-110362-8
INPUT

run_case "Reject malformed ISBN group layout" "Practice/Split.cs" $'Enter ISBN: \nInvalid ISBN' <<'INPUT'
978-0-13-110362-88
INPUT

run_case "Sum even values from five integers on separate lines" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10
5
20
8
13
INPUT

run_case "Sum even values accepts one-line input" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10 5 20 8 13
INPUT

run_case "Sum prime digits and ignore a leading minus sign" "Practice/Sum_Prime_Digits.cs" "Sum of the prime digits: 17" <<'INPUT'
-2345678910
INPUT

run_case "No prime digits returns message" "Practice/Sum_Prime_Digits.cs" "No prime digits found" <<'INPUT'
18049
INPUT

run_case "Unique characters preserve first appearance in lowercase" "Practice/UniqueCharacters.cs" "xperinc" <<'INPUT'
xperience
INPUT

run_case "Average values between two present limits" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
1
4
INPUT

run_case "Average limits work when supplied in reverse order" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
4
1
INPUT

run_case "Average with adjacent limits reports no interior elements" "Practice/avg.cs" "No elements between limits" <<'INPUT'
3
1 2 3
1
2
INPUT

run_case "Even digit count threshold is true" "Practice/evencheck.cs" "True" <<'INPUT'
2468
INPUT

run_case "Even digit count below threshold is false" "Practice/evencheck.cs" "False" <<'INPUT'
12345
INPUT

run_case "Even digit count handles negative numbers" "Practice/evencheck.cs" "True" <<'INPUT'
-246
INPUT

run_case "Even digit count rejects non-numeric characters" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
24a6
INPUT

run_case "Even digit count rejects a misplaced sign" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
1-2
INPUT

run_case "Even digit count rejects a sign without digits" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
+
INPUT

run_case "Count star and hash difference" "Practice/practice2.cs" "1" <<'INPUT'
***##
INPUT

run_case "Multiplication table through requested limit" "Practice/table.cs" $'3 x 1 = 3\n3 x 2 = 6\n3 x 3 = 9\n3 x 4 = 12\n3 x 5 = 15' <<'INPUT'
3 5
INPUT

run_case "Footwear count and second-highest brand price" "Practice/test.cs" $'4\n200' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Nike
INPUT

run_case "Footwear brand missing is handled" "Practice/test.cs" $'4\nBrand not available' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Puma
INPUT

run_case "Sort three names in dictionary order" "Practice/SortingName.cs" $'Arijit\nArnab\nMinaz' <<'INPUT'
Arijit
Minaz
Arnab
INPUT

run_case "Count spaces and non-space characters" "Practice/Space_Count.cs" $'Number of space : 3\nNumber of character : 14' <<'INPUT'
Arijit is bad boy
INPUT

run_case "Convert a string into a character array" "Practice/StringToArray.cs" "[A, r, i, j, i, t]" <<'INPUT'
Arijit
INPUT

run_case "Sum even digits in a number string" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 20" <<'INPUT'
1234567890
INPUT

echo "========================================"
echo "Practice regression summary: $PASS_COUNT passed, $FAIL_COUNT failed"
if [[ "$FAIL_COUNT" -gt 0 ]]; then
    exit 1
fi
3#C\n4#D\n2' <<'INPUT'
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
100
3
C
35
M
200
4
D
30
F
200
30
INPUT

run_case "Second-lowest salary returns null for one employee" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\n1' <<'INPUT'
1
1
A
25
M
100
25
INPUT

run_case "Second-lowest salary returns null for an empty employee list" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\nNo employee found for the given age' <<'INPUT'
0
25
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


run_case "Missing numbers are found even when input is unsorted" "Practice/Missing.cs" "3 5 6 7 10 13" <<'INPUT'
14 1 4 2 8 9 11 12
INPUT

repeat_input="Hello@123World456"
repeat_expected="The array conversion: [Hello, @, 123, World, 456]"
repeat_expected+=$'\n'
for ((i = 0; i < 8; i++)); do
    repeat_expected+="$repeat_input"
done
run_case "Repeat count uses one-based numeric-token positions" "Practice/RepeatString.cs" "$repeat_expected" <<'INPUT'
Hello@123World456
INPUT

run_case "RepeatString preserves whitespace as a punctuation token" "Practice/RepeatString.cs" $'The array conversion: [A,   , 12,  , B]\nA  12 BA  12 BA  12 B' <<'INPUT'
A  12 B
INPUT

run_case "Vehicle wheel calculation valid case" "Practice/practice1.cs" $'Value of V :Value of W :FW = 5\nTW = 5' <<'INPUT'
10
30
INPUT

run_case "Vehicle wheel calculation rejects impossible wheel count" "Practice/practice1.cs" "Value of V :Value of W :Invalid input" <<'INPUT'
1
100
INPUT

run_case "Cruise guest count calculates maximum occupancy" "Practice/practice3.cs" $'Enter number of time : Entry 1:Entry 2:Entry 3:Leave 1:Leave 2:Leave 3:7 4 9 \nMaximum number of guests on cruise at an instance : 9' <<'INPUT'
3
10
5
7
3
8
2
INPUT

run_case "Cruise guest count rejects zero time points" "Practice/practice3.cs" "Enter number of time : Invalid input" <<'INPUT'
0
INPUT

run_case "Company handles zero employees without indexing an empty array" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nAverage salary: 0.0\nMax salary: 0.0\nEmployees with designation: ' <<'INPUT'
Acme
0
Manager
INPUT

run_case "Company sample calculates averages and filters designation case-insensitively" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nEmployee 1:\nEnter id: Enter name: Enter designation: Enter salary: Employee 2:\nEnter id: Enter name: Enter designation: Enter salary: Employee 3:\nEnter id: Enter name: Enter designation: Enter salary: Average salary: 4500.0\nMax salary: 5000.0\nEmployees with designation: ID: 102, Name: Jane Doe, Designation: Engineer, Salary: 4000.0\nID: 103, Name: Bob Johnson, Designation: Engineer, Salary: 4500.0' <<'INPUT'
ABC Company
3
101
John Smith
Manager
5000
102
Jane Doe
Engineer
4000
103
Bob Johnson
Engineer
4500
eNgInEeR
INPUT

run_case "Uppercase word search handles repeated spaces" "Practice/Find_UpperCase.cs" $'The words starts with capital letter: \nThe\nBrown\nFox' <<'INPUT'
The  quick Brown   Fox jumps over the lazy dog
INPUT

run_case "First and last letter check handles repeated spaces" "Practice/Same_1st_2nd_Letter.cs" "2" <<'INPUT'
Anna  asked about  Ginseng recipe
INPUT

run_case "Last character extraction handles leading and trailing spaces" "Practice/LastChar.cs" "itge" <<'INPUT'
  Kalyani Government Engineering College  
INPUT

run_case "Palindrome word search ignores repeated whitespace" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nnitin\nI\nmalayalam\nThe number of palindrom words: 3' <<'INPUT'
My  name is nitin and I can speak malayalam
INPUT

run_case "Palindrome word search reports no-match message" "Practice/Palindrome_in_String.cs" $'Enter a string: \nNo such palindrom words' <<'INPUT'
This is not one
INPUT

run_case "Palindrome word search preserves case and punctuation" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nlevel\nThe number of palindrom words: 1' <<'INPUT'
Madam madam, level
INPUT

run_case "Player with zero runs is still a valid match" "Practice/PlayerIPA.cs" $'0\n4\n2' <<'INPUT'
1
A
0
Batsman
Test
2
B
10
Batsman
ODI
3
C
5
Bowler
Test
4
D
20
Batsman
ODI
Batsman
ODI
INPUT

run_case "Player search preserves original no-match message" "Practice/PlayerIPA.cs" $'No such player\nNo Player with given match Type' <<'INPUT'
1
A
10
Batsman
Test
2
B
20
Bowler
ODI
3
C
30
Batsman
Test
4
D
40
Bowler
ODI
Keeper
T20
INPUT

run_case "Maximum prime in diagonals excludes one and finds 13" "Practice/MaximumPrimeInDiagMatrix.cs" $'Enter number of row/column :[8, 7, 4]\n[12, 7, 13, 8, 7, 4]\n[7, 13, 7]\nThe maximum prime : 13' <<'INPUT'
3
12 4 8
5 7 6
4 8 13
INPUT


run_case "Perfect number six" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
6
INPUT

run_case "Zero is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
0
INPUT

run_case "Negative odd number reverses with its sign" "Practice/Odd_Reverse.cs" "The reverse of the number : -321" <<'INPUT'
-123
INPUT

run_case "Even number is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
234
INPUT

run_case "Repeated digit sum handles negative values" "Practice/RepeatedSum_Digit.cs" "6" <<'INPUT'
-195
INPUT

run_case "Number extraction reads the supplied input string" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Divisibility by three handles negative input" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Even digit sum ignores a leading minus sign" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 12" <<'INPUT'
-123456
INPUT

run_case "Prime digit count ignores a negative sign" "Practice/CountPrime.cs" "3" <<'INPUT'
-257
INPUT

run_case "Sum of first 100000 natural numbers uses wide arithmetic" "Practice/Sum_Upto_n.cs" "5000050000" <<'INPUT'
100000
INPUT

run_case "Sum of natural numbers for a non-positive limit is zero" "Practice/Sum_Upto_n.cs" "0" <<'INPUT'
-5
INPUT


run_case "Perfect number 28" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
28
INPUT

run_case "Non-perfect number 12" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
12
INPUT

run_case "One is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
1
INPUT

run_case "Reverse odd positive integer" "Practice/Odd_Reverse.cs" "The reverse of the number : 531" <<'INPUT'
135
INPUT

run_case "Even integer is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
246
INPUT

run_case "Repeated digit sum" "Practice/RepeatedSum_Digit.cs" "2" <<'INPUT'
9875
INPUT

run_case "Repeated digit sum supports long minimum value" "Practice/RepeatedSum_Digit.cs" "8" <<'INPUT'
-9223372036854775808
INPUT

run_case "Sum contiguous numbers in mixed text" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Sum of digits divisible by three for a negative integer" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Count prime digits" "Practice/CountPrime.cs" "4" <<'INPUT'
a235789
INPUT

run_case "Maximum ASCII character" "Practice/MaximumAscii.cs" "t" <<'INPUT'
Arijit
INPUT

run_case "Maximum ASCII handles empty input" "Practice/MaximumAscii.cs" "NA" <<'INPUT'
INPUT

run_case "Smallest character" "Practice/Smallest_Character.cs" "a" <<'INPUT'
arijit
INPUT

run_case "Smallest character handles empty input" "Practice/Smallest_Character.cs" "NA" <<'INPUT'
INPUT

run_case "Find first index of character" "Practice/IndexNumber_Calculate.cs" "1" <<'INPUT'
Carrot
a
INPUT

run_case "Missing character index returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot
z
INPUT

run_case "Empty character index input returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot

INPUT

run_case "Character occurrence count" "Practice/charCount.cs" "2" <<'INPUT'
Priyanka
a
INPUT

run_case "Missing character occurrence returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka
z
INPUT

run_case "Empty character count target returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka

INPUT

run_case "Sum even integers including negatives" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [10, 15, 20, 25]\nSum of even numbers in the array: 30' <<'INPUT'
4
10 15 20 25
INPUT

run_case "Negative even integer array sum" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [-4, -3, 2]\nSum of even numbers in the array: -2' <<'INPUT'
3
-4 -3 2
INPUT

run_case "Sum up to ten" "Practice/Sum_Upto_n.cs" "55" <<'INPUT'
10
INPUT

run_case "Sum with a large supported input uses a wide accumulator" "Practice/Sum_Upto_n.cs" "2000001000000" <<'INPUT'
2000000
INPUT

run_case "First non-repeated character" "Practice/First_NonRepeated_Char.cs" "n" <<'INPUT'
minimum
INPUT

run_case "No non-repeated character prints empty output" "Practice/First_NonRepeated_Char.cs" "" <<'INPUT'
aabb
INPUT

run_case "Prefix before first repeated character" "Practice/First_Longest_Nonrepeated_Substring.cs" "Arij" <<'INPUT'
Arijit
INPUT

run_case "Unique input remains unchanged" "Practice/First_Longest_Nonrepeated_Substring.cs" "abc" <<'INPUT'
abc
INPUT


run_case "Characters at zero-based odd indexes" "Practice/Character_odd_place.cs" "rjt" <<'INPUT'
Arijit
INPUT

run_case "Words with consecutive vowels" "Practice/Consecutive2vowels.cs" "2" <<'INPUT'
I enjoy eating spaghetti and meatballs for dinner
INPUT

run_case "Consonants at one-based odd positions" "Practice/Consonent_OddPosition.cs" "hs" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Count vowels consonants and digits" "Practice/CountVowel.cs" $'Vowel : 3\nConsonant : 7\nNumber : 3' <<'INPUT'
Hello World 123!
INPUT

run_case "Count lowercase letters" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt
INPUT

run_case "Lowercase count ignores uppercase and punctuation" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt-123!
INPUT

run_case "Count words with repeated spaces and tabs" "Practice/Count_Word.cs" "Number of word : 4" <<'INPUT'
Kalyani  Government	Engineering College
INPUT

run_case "Fibonacci numbers up to twenty" "Practice/Fibonacci.cs" "0 1 1 2 3 5 8 13" <<'INPUT'
20
INPUT

run_case "Fibonacci includes zero limit" "Practice/Fibonacci.cs" "0" <<'INPUT'
0
INPUT

run_case "Find word count ignores punctuation but remains case sensitive" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 2" <<'INPUT'
Home, Sweet Home! home.
Home
INPUT

run_case "Find word count does not match different casing" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 0" <<'INPUT'
Home, Sweet Home! home.
HOME
INPUT

run_case "Split sentence into non-empty words" "Practice/IPA_practice1.cs" $'Kalyani\nGovt\nEng\nCollege' <<'INPUT'
Kalyani   Govt Eng College
INPUT

run_case "Find largest word" "Practice/LargestWord.cs" "The largest string is: funny" <<'INPUT'
He is so funny boy
INPUT

run_case "Find majority element" "Practice/Majority.cs" "The element : 2" <<'INPUT'
7
1 2 3 2 2 2 5
INPUT

run_case "No majority element" "Practice/Majority.cs" "There are no elements" <<'INPUT'
4
1 2 3 4
INPUT

run_case "Character frequencies preserve first appearance order" "Practice/Occurance.cs" $'b: 1\na: 3\nn: 2' <<'INPUT'
banana
INPUT

run_case "Character frequencies ignore whitespace" "Practice/Occurance.cs" $'a: 2\nb: 1' <<'INPUT'
a  b a
INPUT

run_case "Palindrome string" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
pop
INPUT

run_case "Palindrome check is case sensitive" "Practice/Palindrome.cs" "None" <<'INPUT'
Papa
INPUT

run_case "Empty string is a palindrome" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
INPUT

run_case "Positive perfect square" "Practice/PerfectSquareOrNot.cs" "Perfect Square" <<'INPUT'
49
INPUT

run_case "Negative number is not a perfect square" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
-4
INPUT

run_case "Large non-square integer" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
2147483647
INPUT


run_case "Remove consecutive duplicate characters" "Practice/Remove2ConsecutiveLetter.cs" "abcdef" <<'INPUT'
abbcddeff
INPUT

run_case "Remove all occurrences of a character" "Practice/RemoveLetter.cs" "Arjt" <<'INPUT'
Arijit
i
INPUT

run_case "Remove letter with empty target leaves input unchanged" "Practice/RemoveLetter.cs" "Arijit" <<'INPUT'
Arijit

INPUT

run_case "Remove duplicate characters preserving first appearance" "Practice/Remove_Duplicate.cs" "New string removing Duplicates : Arijt Ghos" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Remove vowels from a sentence" "Practice/Remove_Vowel.cs" "rjt Ghsh" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Decode single digit repetition counts" "Practice/RepeatedNumber.cs" "aabbbc" <<'INPUT'
a2b3c1
INPUT

run_case "Decode multi-digit repetition counts" "Practice/RepeatedNumber.cs" "aaaaaaaaaaaab" <<'INPUT'
a12b1
INPUT

run_case "Reverse a string" "Practice/ReverseString.cs" "tijirA" <<'INPUT'
Arijit
INPUT

run_case "Group employees by city preserving city order" "Practice/Set_Employees_By_Location.cs" $'Number of Employee: 1> Enter name: Enter city: 2> Enter name: Enter city: 3> Enter name: Enter city: Kolkata: A,C\nBengaluru: B' <<'INPUT'
3
A
Kolkata
B
Bengaluru
C
Kolkata
INPUT

run_case "Sort books by ascending price and preserve equal-price order" "Practice/SortBookByPrice.cs" $'2 B AuthorB 10.0\n3 C AuthorC 20.0\n4 D AuthorD 20.0\n1 A AuthorA 30.0' <<'INPUT'
1
A
AuthorA
30
2
B
AuthorB
10
3
C
AuthorC
20
4
D
AuthorD
20
INPUT


run_case "Parse ISBN-13 groups using the supplied sample" "Practice/Split.cs" $'Enter ISBN: \nGSI Prefix: 978\nGroup Identifier: 0\nPublisher Code: 13\nItem Number: 110362\nCheck Digit: 8' <<'INPUT'
978-0-13-110362-8
INPUT

run_case "Reject malformed ISBN group layout" "Practice/Split.cs" $'Enter ISBN: \nInvalid ISBN' <<'INPUT'
978-0-13-110362-88
INPUT

run_case "Sum even values from five integers on separate lines" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10
5
20
8
13
INPUT

run_case "Sum even values accepts one-line input" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10 5 20 8 13
INPUT

run_case "Sum prime digits and ignore a leading minus sign" "Practice/Sum_Prime_Digits.cs" "Sum of the prime digits: 17" <<'INPUT'
-2345678910
INPUT

run_case "No prime digits returns message" "Practice/Sum_Prime_Digits.cs" "No prime digits found" <<'INPUT'
18049
INPUT

run_case "Unique characters preserve first appearance in lowercase" "Practice/UniqueCharacters.cs" "xperinc" <<'INPUT'
xperience
INPUT

run_case "Average values between two present limits" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
1
4
INPUT

run_case "Average limits work when supplied in reverse order" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
4
1
INPUT

run_case "Average with adjacent limits reports no interior elements" "Practice/avg.cs" "No elements between limits" <<'INPUT'
3
1 2 3
1
2
INPUT

run_case "Even digit count threshold is true" "Practice/evencheck.cs" "True" <<'INPUT'
2468
INPUT

run_case "Even digit count below threshold is false" "Practice/evencheck.cs" "False" <<'INPUT'
12345
INPUT

run_case "Even digit count handles negative numbers" "Practice/evencheck.cs" "True" <<'INPUT'
-246
INPUT

run_case "Even digit count rejects non-numeric characters" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
24a6
INPUT

run_case "Even digit count rejects a misplaced sign" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
1-2
INPUT

run_case "Even digit count rejects a sign without digits" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
+
INPUT

run_case "Count star and hash difference" "Practice/practice2.cs" "1" <<'INPUT'
***##
INPUT

run_case "Multiplication table through requested limit" "Practice/table.cs" $'3 x 1 = 3\n3 x 2 = 6\n3 x 3 = 9\n3 x 4 = 12\n3 x 5 = 15' <<'INPUT'
3 5
INPUT

run_case "Footwear count and second-highest brand price" "Practice/test.cs" $'4\n200' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Nike
INPUT

run_case "Footwear brand missing is handled" "Practice/test.cs" $'4\nBrand not available' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Puma
INPUT

run_case "Sort three names in dictionary order" "Practice/SortingName.cs" $'Arijit\nArnab\nMinaz' <<'INPUT'
Arijit
Minaz
Arnab
INPUT

run_case "Count spaces and non-space characters" "Practice/Space_Count.cs" $'Number of space : 3\nNumber of character : 14' <<'INPUT'
Arijit is bad boy
INPUT

run_case "Convert a string into a character array" "Practice/StringToArray.cs" "[A, r, i, j, i, t]" <<'INPUT'
Arijit
INPUT

run_case "Sum even digits in a number string" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 20" <<'INPUT'
1234567890
INPUT

echo "========================================"
echo "Practice regression summary: $PASS_COUNT passed, $FAIL_COUNT failed"
if [[ "$FAIL_COUNT" -gt 0 ]]; then
    exit 1
fi
2#B\n3#C\n2' <<'INPUT'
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

run_case "Second-lowest distinct salary skips duplicate minimum values" "Practice/2nd_Lowest_Salary/Solution.cs" $'3#C\n2' <<'INPUT'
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
100
3
C
35
M
200
4
D
30
F
200
30
INPUT

run_case "Second-lowest salary returns null for one employee" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\n1' <<'INPUT'
1
1
A
25
M
100
25
INPUT

run_case "Second-lowest salary returns null for an empty employee list" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\nNo employee found for the given age' <<'INPUT'
0
25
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


run_case "Missing numbers are found even when input is unsorted" "Practice/Missing.cs" "3 5 6 7 10 13" <<'INPUT'
14 1 4 2 8 9 11 12
INPUT

repeat_input="Hello@123World456"
repeat_expected="The array conversion: [Hello, @, 123, World, 456]"
repeat_expected+=$'\n'
for ((i = 0; i < 8; i++)); do
    repeat_expected+="$repeat_input"
done
run_case "Repeat count uses one-based numeric-token positions" "Practice/RepeatString.cs" "$repeat_expected" <<'INPUT'
Hello@123World456
INPUT

run_case "RepeatString preserves whitespace as a punctuation token" "Practice/RepeatString.cs" $'The array conversion: [A,   , 12,  , B]\nA  12 BA  12 BA  12 B' <<'INPUT'
A  12 B
INPUT

run_case "Vehicle wheel calculation valid case" "Practice/practice1.cs" $'Value of V :Value of W :FW = 5\nTW = 5' <<'INPUT'
10
30
INPUT

run_case "Vehicle wheel calculation rejects impossible wheel count" "Practice/practice1.cs" "Value of V :Value of W :Invalid input" <<'INPUT'
1
100
INPUT

run_case "Cruise guest count calculates maximum occupancy" "Practice/practice3.cs" $'Enter number of time : Entry 1:Entry 2:Entry 3:Leave 1:Leave 2:Leave 3:7 4 9 \nMaximum number of guests on cruise at an instance : 9' <<'INPUT'
3
10
5
7
3
8
2
INPUT

run_case "Cruise guest count rejects zero time points" "Practice/practice3.cs" "Enter number of time : Invalid input" <<'INPUT'
0
INPUT

run_case "Company handles zero employees without indexing an empty array" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nAverage salary: 0.0\nMax salary: 0.0\nEmployees with designation: ' <<'INPUT'
Acme
0
Manager
INPUT

run_case "Company sample calculates averages and filters designation case-insensitively" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nEmployee 1:\nEnter id: Enter name: Enter designation: Enter salary: Employee 2:\nEnter id: Enter name: Enter designation: Enter salary: Employee 3:\nEnter id: Enter name: Enter designation: Enter salary: Average salary: 4500.0\nMax salary: 5000.0\nEmployees with designation: ID: 102, Name: Jane Doe, Designation: Engineer, Salary: 4000.0\nID: 103, Name: Bob Johnson, Designation: Engineer, Salary: 4500.0' <<'INPUT'
ABC Company
3
101
John Smith
Manager
5000
102
Jane Doe
Engineer
4000
103
Bob Johnson
Engineer
4500
eNgInEeR
INPUT

run_case "Uppercase word search handles repeated spaces" "Practice/Find_UpperCase.cs" $'The words starts with capital letter: \nThe\nBrown\nFox' <<'INPUT'
The  quick Brown   Fox jumps over the lazy dog
INPUT

run_case "First and last letter check handles repeated spaces" "Practice/Same_1st_2nd_Letter.cs" "2" <<'INPUT'
Anna  asked about  Ginseng recipe
INPUT

run_case "Last character extraction handles leading and trailing spaces" "Practice/LastChar.cs" "itge" <<'INPUT'
  Kalyani Government Engineering College  
INPUT

run_case "Palindrome word search ignores repeated whitespace" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nnitin\nI\nmalayalam\nThe number of palindrom words: 3' <<'INPUT'
My  name is nitin and I can speak malayalam
INPUT

run_case "Palindrome word search reports no-match message" "Practice/Palindrome_in_String.cs" $'Enter a string: \nNo such palindrom words' <<'INPUT'
This is not one
INPUT

run_case "Palindrome word search preserves case and punctuation" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nlevel\nThe number of palindrom words: 1' <<'INPUT'
Madam madam, level
INPUT

run_case "Player with zero runs is still a valid match" "Practice/PlayerIPA.cs" $'0\n4\n2' <<'INPUT'
1
A
0
Batsman
Test
2
B
10
Batsman
ODI
3
C
5
Bowler
Test
4
D
20
Batsman
ODI
Batsman
ODI
INPUT

run_case "Player search preserves original no-match message" "Practice/PlayerIPA.cs" $'No such player\nNo Player with given match Type' <<'INPUT'
1
A
10
Batsman
Test
2
B
20
Bowler
ODI
3
C
30
Batsman
Test
4
D
40
Bowler
ODI
Keeper
T20
INPUT

run_case "Maximum prime in diagonals excludes one and finds 13" "Practice/MaximumPrimeInDiagMatrix.cs" $'Enter number of row/column :[8, 7, 4]\n[12, 7, 13, 8, 7, 4]\n[7, 13, 7]\nThe maximum prime : 13' <<'INPUT'
3
12 4 8
5 7 6
4 8 13
INPUT


run_case "Perfect number six" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
6
INPUT

run_case "Zero is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
0
INPUT

run_case "Negative odd number reverses with its sign" "Practice/Odd_Reverse.cs" "The reverse of the number : -321" <<'INPUT'
-123
INPUT

run_case "Even number is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
234
INPUT

run_case "Repeated digit sum handles negative values" "Practice/RepeatedSum_Digit.cs" "6" <<'INPUT'
-195
INPUT

run_case "Number extraction reads the supplied input string" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Divisibility by three handles negative input" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Even digit sum ignores a leading minus sign" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 12" <<'INPUT'
-123456
INPUT

run_case "Prime digit count ignores a negative sign" "Practice/CountPrime.cs" "3" <<'INPUT'
-257
INPUT

run_case "Sum of first 100000 natural numbers uses wide arithmetic" "Practice/Sum_Upto_n.cs" "5000050000" <<'INPUT'
100000
INPUT

run_case "Sum of natural numbers for a non-positive limit is zero" "Practice/Sum_Upto_n.cs" "0" <<'INPUT'
-5
INPUT


run_case "Perfect number 28" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
28
INPUT

run_case "Non-perfect number 12" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
12
INPUT

run_case "One is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
1
INPUT

run_case "Reverse odd positive integer" "Practice/Odd_Reverse.cs" "The reverse of the number : 531" <<'INPUT'
135
INPUT

run_case "Even integer is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
246
INPUT

run_case "Repeated digit sum" "Practice/RepeatedSum_Digit.cs" "2" <<'INPUT'
9875
INPUT

run_case "Repeated digit sum supports long minimum value" "Practice/RepeatedSum_Digit.cs" "8" <<'INPUT'
-9223372036854775808
INPUT

run_case "Sum contiguous numbers in mixed text" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Sum of digits divisible by three for a negative integer" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Count prime digits" "Practice/CountPrime.cs" "4" <<'INPUT'
a235789
INPUT

run_case "Maximum ASCII character" "Practice/MaximumAscii.cs" "t" <<'INPUT'
Arijit
INPUT

run_case "Maximum ASCII handles empty input" "Practice/MaximumAscii.cs" "NA" <<'INPUT'
INPUT

run_case "Smallest character" "Practice/Smallest_Character.cs" "a" <<'INPUT'
arijit
INPUT

run_case "Smallest character handles empty input" "Practice/Smallest_Character.cs" "NA" <<'INPUT'
INPUT

run_case "Find first index of character" "Practice/IndexNumber_Calculate.cs" "1" <<'INPUT'
Carrot
a
INPUT

run_case "Missing character index returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot
z
INPUT

run_case "Empty character index input returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot

INPUT

run_case "Character occurrence count" "Practice/charCount.cs" "2" <<'INPUT'
Priyanka
a
INPUT

run_case "Missing character occurrence returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka
z
INPUT

run_case "Empty character count target returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka

INPUT

run_case "Sum even integers including negatives" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [10, 15, 20, 25]\nSum of even numbers in the array: 30' <<'INPUT'
4
10 15 20 25
INPUT

run_case "Negative even integer array sum" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [-4, -3, 2]\nSum of even numbers in the array: -2' <<'INPUT'
3
-4 -3 2
INPUT

run_case "Sum up to ten" "Practice/Sum_Upto_n.cs" "55" <<'INPUT'
10
INPUT

run_case "Sum with a large supported input uses a wide accumulator" "Practice/Sum_Upto_n.cs" "2000001000000" <<'INPUT'
2000000
INPUT

run_case "First non-repeated character" "Practice/First_NonRepeated_Char.cs" "n" <<'INPUT'
minimum
INPUT

run_case "No non-repeated character prints empty output" "Practice/First_NonRepeated_Char.cs" "" <<'INPUT'
aabb
INPUT

run_case "Prefix before first repeated character" "Practice/First_Longest_Nonrepeated_Substring.cs" "Arij" <<'INPUT'
Arijit
INPUT

run_case "Unique input remains unchanged" "Practice/First_Longest_Nonrepeated_Substring.cs" "abc" <<'INPUT'
abc
INPUT


run_case "Characters at zero-based odd indexes" "Practice/Character_odd_place.cs" "rjt" <<'INPUT'
Arijit
INPUT

run_case "Words with consecutive vowels" "Practice/Consecutive2vowels.cs" "2" <<'INPUT'
I enjoy eating spaghetti and meatballs for dinner
INPUT

run_case "Consonants at one-based odd positions" "Practice/Consonent_OddPosition.cs" "hs" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Count vowels consonants and digits" "Practice/CountVowel.cs" $'Vowel : 3\nConsonant : 7\nNumber : 3' <<'INPUT'
Hello World 123!
INPUT

run_case "Count lowercase letters" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt
INPUT

run_case "Lowercase count ignores uppercase and punctuation" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt-123!
INPUT

run_case "Count words with repeated spaces and tabs" "Practice/Count_Word.cs" "Number of word : 4" <<'INPUT'
Kalyani  Government	Engineering College
INPUT

run_case "Fibonacci numbers up to twenty" "Practice/Fibonacci.cs" "0 1 1 2 3 5 8 13" <<'INPUT'
20
INPUT

run_case "Fibonacci includes zero limit" "Practice/Fibonacci.cs" "0" <<'INPUT'
0
INPUT

run_case "Find word count ignores punctuation but remains case sensitive" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 2" <<'INPUT'
Home, Sweet Home! home.
Home
INPUT

run_case "Find word count does not match different casing" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 0" <<'INPUT'
Home, Sweet Home! home.
HOME
INPUT

run_case "Split sentence into non-empty words" "Practice/IPA_practice1.cs" $'Kalyani\nGovt\nEng\nCollege' <<'INPUT'
Kalyani   Govt Eng College
INPUT

run_case "Find largest word" "Practice/LargestWord.cs" "The largest string is: funny" <<'INPUT'
He is so funny boy
INPUT

run_case "Find majority element" "Practice/Majority.cs" "The element : 2" <<'INPUT'
7
1 2 3 2 2 2 5
INPUT

run_case "No majority element" "Practice/Majority.cs" "There are no elements" <<'INPUT'
4
1 2 3 4
INPUT

run_case "Character frequencies preserve first appearance order" "Practice/Occurance.cs" $'b: 1\na: 3\nn: 2' <<'INPUT'
banana
INPUT

run_case "Character frequencies ignore whitespace" "Practice/Occurance.cs" $'a: 2\nb: 1' <<'INPUT'
a  b a
INPUT

run_case "Palindrome string" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
pop
INPUT

run_case "Palindrome check is case sensitive" "Practice/Palindrome.cs" "None" <<'INPUT'
Papa
INPUT

run_case "Empty string is a palindrome" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
INPUT

run_case "Positive perfect square" "Practice/PerfectSquareOrNot.cs" "Perfect Square" <<'INPUT'
49
INPUT

run_case "Negative number is not a perfect square" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
-4
INPUT

run_case "Large non-square integer" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
2147483647
INPUT


run_case "Remove consecutive duplicate characters" "Practice/Remove2ConsecutiveLetter.cs" "abcdef" <<'INPUT'
abbcddeff
INPUT

run_case "Remove all occurrences of a character" "Practice/RemoveLetter.cs" "Arjt" <<'INPUT'
Arijit
i
INPUT

run_case "Remove letter with empty target leaves input unchanged" "Practice/RemoveLetter.cs" "Arijit" <<'INPUT'
Arijit

INPUT

run_case "Remove duplicate characters preserving first appearance" "Practice/Remove_Duplicate.cs" "New string removing Duplicates : Arijt Ghos" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Remove vowels from a sentence" "Practice/Remove_Vowel.cs" "rjt Ghsh" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Decode single digit repetition counts" "Practice/RepeatedNumber.cs" "aabbbc" <<'INPUT'
a2b3c1
INPUT

run_case "Decode multi-digit repetition counts" "Practice/RepeatedNumber.cs" "aaaaaaaaaaaab" <<'INPUT'
a12b1
INPUT

run_case "Reverse a string" "Practice/ReverseString.cs" "tijirA" <<'INPUT'
Arijit
INPUT

run_case "Group employees by city preserving city order" "Practice/Set_Employees_By_Location.cs" $'Number of Employee: 1> Enter name: Enter city: 2> Enter name: Enter city: 3> Enter name: Enter city: Kolkata: A,C\nBengaluru: B' <<'INPUT'
3
A
Kolkata
B
Bengaluru
C
Kolkata
INPUT

run_case "Sort books by ascending price and preserve equal-price order" "Practice/SortBookByPrice.cs" $'2 B AuthorB 10.0\n3 C AuthorC 20.0\n4 D AuthorD 20.0\n1 A AuthorA 30.0' <<'INPUT'
1
A
AuthorA
30
2
B
AuthorB
10
3
C
AuthorC
20
4
D
AuthorD
20
INPUT


run_case "Parse ISBN-13 groups using the supplied sample" "Practice/Split.cs" $'Enter ISBN: \nGSI Prefix: 978\nGroup Identifier: 0\nPublisher Code: 13\nItem Number: 110362\nCheck Digit: 8' <<'INPUT'
978-0-13-110362-8
INPUT

run_case "Reject malformed ISBN group layout" "Practice/Split.cs" $'Enter ISBN: \nInvalid ISBN' <<'INPUT'
978-0-13-110362-88
INPUT

run_case "Sum even values from five integers on separate lines" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10
5
20
8
13
INPUT

run_case "Sum even values accepts one-line input" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10 5 20 8 13
INPUT

run_case "Sum prime digits and ignore a leading minus sign" "Practice/Sum_Prime_Digits.cs" "Sum of the prime digits: 17" <<'INPUT'
-2345678910
INPUT

run_case "No prime digits returns message" "Practice/Sum_Prime_Digits.cs" "No prime digits found" <<'INPUT'
18049
INPUT

run_case "Unique characters preserve first appearance in lowercase" "Practice/UniqueCharacters.cs" "xperinc" <<'INPUT'
xperience
INPUT

run_case "Average values between two present limits" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
1
4
INPUT

run_case "Average limits work when supplied in reverse order" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
4
1
INPUT

run_case "Average with adjacent limits reports no interior elements" "Practice/avg.cs" "No elements between limits" <<'INPUT'
3
1 2 3
1
2
INPUT

run_case "Even digit count threshold is true" "Practice/evencheck.cs" "True" <<'INPUT'
2468
INPUT

run_case "Even digit count below threshold is false" "Practice/evencheck.cs" "False" <<'INPUT'
12345
INPUT

run_case "Even digit count handles negative numbers" "Practice/evencheck.cs" "True" <<'INPUT'
-246
INPUT

run_case "Even digit count rejects non-numeric characters" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
24a6
INPUT

run_case "Even digit count rejects a misplaced sign" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
1-2
INPUT

run_case "Even digit count rejects a sign without digits" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
+
INPUT

run_case "Count star and hash difference" "Practice/practice2.cs" "1" <<'INPUT'
***##
INPUT

run_case "Multiplication table through requested limit" "Practice/table.cs" $'3 x 1 = 3\n3 x 2 = 6\n3 x 3 = 9\n3 x 4 = 12\n3 x 5 = 15' <<'INPUT'
3 5
INPUT

run_case "Footwear count and second-highest brand price" "Practice/test.cs" $'4\n200' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Nike
INPUT

run_case "Footwear brand missing is handled" "Practice/test.cs" $'4\nBrand not available' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Puma
INPUT

run_case "Sort three names in dictionary order" "Practice/SortingName.cs" $'Arijit\nArnab\nMinaz' <<'INPUT'
Arijit
Minaz
Arnab
INPUT

run_case "Count spaces and non-space characters" "Practice/Space_Count.cs" $'Number of space : 3\nNumber of character : 14' <<'INPUT'
Arijit is bad boy
INPUT

run_case "Convert a string into a character array" "Practice/StringToArray.cs" "[A, r, i, j, i, t]" <<'INPUT'
Arijit
INPUT

run_case "Sum even digits in a number string" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 20" <<'INPUT'
1234567890
INPUT

echo "========================================"
echo "Practice regression summary: $PASS_COUNT passed, $FAIL_COUNT failed"
if [[ "$FAIL_COUNT" -gt 0 ]]; then
    exit 1
fi
Alice\nBob\nBob' <<'INPUT'
Bob
Bob
Alice
INPUT

run_case "Space counter treats tabs as non-space characters" "Practice/Space_Count.cs" 
echo "Practice regression summary: $PASS_COUNT passed, $FAIL_COUNT failed"
if [[ "$FAIL_COUNT" -gt 0 ]]; then
    exit 1
fi
2#B\n3#C\n2' <<'INPUT'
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

run_case "Second-lowest distinct salary skips duplicate minimum values" "Practice/2nd_Lowest_Salary/Solution.cs" $'3#C\n2' <<'INPUT'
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
100
3
C
35
M
200
4
D
30
F
200
30
INPUT

run_case "Second-lowest salary returns null for one employee" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\n1' <<'INPUT'
1
1
A
25
M
100
25
INPUT

run_case "Second-lowest salary returns null for an empty employee list" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\nNo employee found for the given age' <<'INPUT'
0
25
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


run_case "Missing numbers are found even when input is unsorted" "Practice/Missing.cs" "3 5 6 7 10 13" <<'INPUT'
14 1 4 2 8 9 11 12
INPUT

repeat_input="Hello@123World456"
repeat_expected="The array conversion: [Hello, @, 123, World, 456]"
repeat_expected+=$'\n'
for ((i = 0; i < 8; i++)); do
    repeat_expected+="$repeat_input"
done
run_case "Repeat count uses one-based numeric-token positions" "Practice/RepeatString.cs" "$repeat_expected" <<'INPUT'
Hello@123World456
INPUT

run_case "RepeatString preserves whitespace as a punctuation token" "Practice/RepeatString.cs" $'The array conversion: [A,   , 12,  , B]\nA  12 BA  12 BA  12 B' <<'INPUT'
A  12 B
INPUT

run_case "Vehicle wheel calculation valid case" "Practice/practice1.cs" $'Value of V :Value of W :FW = 5\nTW = 5' <<'INPUT'
10
30
INPUT

run_case "Vehicle wheel calculation rejects impossible wheel count" "Practice/practice1.cs" "Value of V :Value of W :Invalid input" <<'INPUT'
1
100
INPUT

run_case "Cruise guest count calculates maximum occupancy" "Practice/practice3.cs" $'Enter number of time : Entry 1:Entry 2:Entry 3:Leave 1:Leave 2:Leave 3:7 4 9 \nMaximum number of guests on cruise at an instance : 9' <<'INPUT'
3
10
5
7
3
8
2
INPUT

run_case "Cruise guest count rejects zero time points" "Practice/practice3.cs" "Enter number of time : Invalid input" <<'INPUT'
0
INPUT

run_case "Company handles zero employees without indexing an empty array" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nAverage salary: 0.0\nMax salary: 0.0\nEmployees with designation: ' <<'INPUT'
Acme
0
Manager
INPUT

run_case "Company sample calculates averages and filters designation case-insensitively" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nEmployee 1:\nEnter id: Enter name: Enter designation: Enter salary: Employee 2:\nEnter id: Enter name: Enter designation: Enter salary: Employee 3:\nEnter id: Enter name: Enter designation: Enter salary: Average salary: 4500.0\nMax salary: 5000.0\nEmployees with designation: ID: 102, Name: Jane Doe, Designation: Engineer, Salary: 4000.0\nID: 103, Name: Bob Johnson, Designation: Engineer, Salary: 4500.0' <<'INPUT'
ABC Company
3
101
John Smith
Manager
5000
102
Jane Doe
Engineer
4000
103
Bob Johnson
Engineer
4500
eNgInEeR
INPUT

run_case "Uppercase word search handles repeated spaces" "Practice/Find_UpperCase.cs" $'The words starts with capital letter: \nThe\nBrown\nFox' <<'INPUT'
The  quick Brown   Fox jumps over the lazy dog
INPUT

run_case "First and last letter check handles repeated spaces" "Practice/Same_1st_2nd_Letter.cs" "2" <<'INPUT'
Anna  asked about  Ginseng recipe
INPUT

run_case "Last character extraction handles leading and trailing spaces" "Practice/LastChar.cs" "itge" <<'INPUT'
  Kalyani Government Engineering College  
INPUT

run_case "Palindrome word search ignores repeated whitespace" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nnitin\nI\nmalayalam\nThe number of palindrom words: 3' <<'INPUT'
My  name is nitin and I can speak malayalam
INPUT

run_case "Palindrome word search reports no-match message" "Practice/Palindrome_in_String.cs" $'Enter a string: \nNo such palindrom words' <<'INPUT'
This is not one
INPUT

run_case "Palindrome word search preserves case and punctuation" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nlevel\nThe number of palindrom words: 1' <<'INPUT'
Madam madam, level
INPUT

run_case "Player with zero runs is still a valid match" "Practice/PlayerIPA.cs" $'0\n4\n2' <<'INPUT'
1
A
0
Batsman
Test
2
B
10
Batsman
ODI
3
C
5
Bowler
Test
4
D
20
Batsman
ODI
Batsman
ODI
INPUT

run_case "Player search preserves original no-match message" "Practice/PlayerIPA.cs" $'No such player\nNo Player with given match Type' <<'INPUT'
1
A
10
Batsman
Test
2
B
20
Bowler
ODI
3
C
30
Batsman
Test
4
D
40
Bowler
ODI
Keeper
T20
INPUT

run_case "Maximum prime in diagonals excludes one and finds 13" "Practice/MaximumPrimeInDiagMatrix.cs" $'Enter number of row/column :[8, 7, 4]\n[12, 7, 13, 8, 7, 4]\n[7, 13, 7]\nThe maximum prime : 13' <<'INPUT'
3
12 4 8
5 7 6
4 8 13
INPUT


run_case "Perfect number six" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
6
INPUT

run_case "Zero is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
0
INPUT

run_case "Negative odd number reverses with its sign" "Practice/Odd_Reverse.cs" "The reverse of the number : -321" <<'INPUT'
-123
INPUT

run_case "Even number is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
234
INPUT

run_case "Repeated digit sum handles negative values" "Practice/RepeatedSum_Digit.cs" "6" <<'INPUT'
-195
INPUT

run_case "Number extraction reads the supplied input string" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Divisibility by three handles negative input" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Even digit sum ignores a leading minus sign" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 12" <<'INPUT'
-123456
INPUT

run_case "Prime digit count ignores a negative sign" "Practice/CountPrime.cs" "3" <<'INPUT'
-257
INPUT

run_case "Sum of first 100000 natural numbers uses wide arithmetic" "Practice/Sum_Upto_n.cs" "5000050000" <<'INPUT'
100000
INPUT

run_case "Sum of natural numbers for a non-positive limit is zero" "Practice/Sum_Upto_n.cs" "0" <<'INPUT'
-5
INPUT


run_case "Perfect number 28" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
28
INPUT

run_case "Non-perfect number 12" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
12
INPUT

run_case "One is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
1
INPUT

run_case "Reverse odd positive integer" "Practice/Odd_Reverse.cs" "The reverse of the number : 531" <<'INPUT'
135
INPUT

run_case "Even integer is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
246
INPUT

run_case "Repeated digit sum" "Practice/RepeatedSum_Digit.cs" "2" <<'INPUT'
9875
INPUT

run_case "Repeated digit sum supports long minimum value" "Practice/RepeatedSum_Digit.cs" "8" <<'INPUT'
-9223372036854775808
INPUT

run_case "Sum contiguous numbers in mixed text" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Sum of digits divisible by three for a negative integer" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Count prime digits" "Practice/CountPrime.cs" "4" <<'INPUT'
a235789
INPUT

run_case "Maximum ASCII character" "Practice/MaximumAscii.cs" "t" <<'INPUT'
Arijit
INPUT

run_case "Maximum ASCII handles empty input" "Practice/MaximumAscii.cs" "NA" <<'INPUT'
INPUT

run_case "Smallest character" "Practice/Smallest_Character.cs" "a" <<'INPUT'
arijit
INPUT

run_case "Smallest character handles empty input" "Practice/Smallest_Character.cs" "NA" <<'INPUT'
INPUT

run_case "Find first index of character" "Practice/IndexNumber_Calculate.cs" "1" <<'INPUT'
Carrot
a
INPUT

run_case "Missing character index returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot
z
INPUT

run_case "Empty character index input returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot

INPUT

run_case "Character occurrence count" "Practice/charCount.cs" "2" <<'INPUT'
Priyanka
a
INPUT

run_case "Missing character occurrence returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka
z
INPUT

run_case "Empty character count target returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka

INPUT

run_case "Sum even integers including negatives" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [10, 15, 20, 25]\nSum of even numbers in the array: 30' <<'INPUT'
4
10 15 20 25
INPUT

run_case "Negative even integer array sum" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [-4, -3, 2]\nSum of even numbers in the array: -2' <<'INPUT'
3
-4 -3 2
INPUT

run_case "Sum up to ten" "Practice/Sum_Upto_n.cs" "55" <<'INPUT'
10
INPUT

run_case "Sum with a large supported input uses a wide accumulator" "Practice/Sum_Upto_n.cs" "2000001000000" <<'INPUT'
2000000
INPUT

run_case "First non-repeated character" "Practice/First_NonRepeated_Char.cs" "n" <<'INPUT'
minimum
INPUT

run_case "No non-repeated character prints empty output" "Practice/First_NonRepeated_Char.cs" "" <<'INPUT'
aabb
INPUT

run_case "Prefix before first repeated character" "Practice/First_Longest_Nonrepeated_Substring.cs" "Arij" <<'INPUT'
Arijit
INPUT

run_case "Unique input remains unchanged" "Practice/First_Longest_Nonrepeated_Substring.cs" "abc" <<'INPUT'
abc
INPUT


run_case "Characters at zero-based odd indexes" "Practice/Character_odd_place.cs" "rjt" <<'INPUT'
Arijit
INPUT

run_case "Words with consecutive vowels" "Practice/Consecutive2vowels.cs" "2" <<'INPUT'
I enjoy eating spaghetti and meatballs for dinner
INPUT

run_case "Consonants at one-based odd positions" "Practice/Consonent_OddPosition.cs" "hs" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Count vowels consonants and digits" "Practice/CountVowel.cs" $'Vowel : 3\nConsonant : 7\nNumber : 3' <<'INPUT'
Hello World 123!
INPUT

run_case "Count lowercase letters" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt
INPUT

run_case "Lowercase count ignores uppercase and punctuation" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt-123!
INPUT

run_case "Count words with repeated spaces and tabs" "Practice/Count_Word.cs" "Number of word : 4" <<'INPUT'
Kalyani  Government	Engineering College
INPUT

run_case "Fibonacci numbers up to twenty" "Practice/Fibonacci.cs" "0 1 1 2 3 5 8 13" <<'INPUT'
20
INPUT

run_case "Fibonacci includes zero limit" "Practice/Fibonacci.cs" "0" <<'INPUT'
0
INPUT

run_case "Find word count ignores punctuation but remains case sensitive" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 2" <<'INPUT'
Home, Sweet Home! home.
Home
INPUT

run_case "Find word count does not match different casing" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 0" <<'INPUT'
Home, Sweet Home! home.
HOME
INPUT

run_case "Split sentence into non-empty words" "Practice/IPA_practice1.cs" $'Kalyani\nGovt\nEng\nCollege' <<'INPUT'
Kalyani   Govt Eng College
INPUT

run_case "Find largest word" "Practice/LargestWord.cs" "The largest string is: funny" <<'INPUT'
He is so funny boy
INPUT

run_case "Find majority element" "Practice/Majority.cs" "The element : 2" <<'INPUT'
7
1 2 3 2 2 2 5
INPUT

run_case "No majority element" "Practice/Majority.cs" "There are no elements" <<'INPUT'
4
1 2 3 4
INPUT

run_case "Character frequencies preserve first appearance order" "Practice/Occurance.cs" $'b: 1\na: 3\nn: 2' <<'INPUT'
banana
INPUT

run_case "Character frequencies ignore whitespace" "Practice/Occurance.cs" $'a: 2\nb: 1' <<'INPUT'
a  b a
INPUT

run_case "Palindrome string" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
pop
INPUT

run_case "Palindrome check is case sensitive" "Practice/Palindrome.cs" "None" <<'INPUT'
Papa
INPUT

run_case "Empty string is a palindrome" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
INPUT

run_case "Positive perfect square" "Practice/PerfectSquareOrNot.cs" "Perfect Square" <<'INPUT'
49
INPUT

run_case "Negative number is not a perfect square" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
-4
INPUT

run_case "Large non-square integer" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
2147483647
INPUT


run_case "Remove consecutive duplicate characters" "Practice/Remove2ConsecutiveLetter.cs" "abcdef" <<'INPUT'
abbcddeff
INPUT

run_case "Remove all occurrences of a character" "Practice/RemoveLetter.cs" "Arjt" <<'INPUT'
Arijit
i
INPUT

run_case "Remove letter with empty target leaves input unchanged" "Practice/RemoveLetter.cs" "Arijit" <<'INPUT'
Arijit

INPUT

run_case "Remove duplicate characters preserving first appearance" "Practice/Remove_Duplicate.cs" "New string removing Duplicates : Arijt Ghos" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Remove vowels from a sentence" "Practice/Remove_Vowel.cs" "rjt Ghsh" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Decode single digit repetition counts" "Practice/RepeatedNumber.cs" "aabbbc" <<'INPUT'
a2b3c1
INPUT

run_case "Decode multi-digit repetition counts" "Practice/RepeatedNumber.cs" "aaaaaaaaaaaab" <<'INPUT'
a12b1
INPUT

run_case "Reverse a string" "Practice/ReverseString.cs" "tijirA" <<'INPUT'
Arijit
INPUT

run_case "Group employees by city preserving city order" "Practice/Set_Employees_By_Location.cs" $'Number of Employee: 1> Enter name: Enter city: 2> Enter name: Enter city: 3> Enter name: Enter city: Kolkata: A,C\nBengaluru: B' <<'INPUT'
3
A
Kolkata
B
Bengaluru
C
Kolkata
INPUT

run_case "Sort books by ascending price and preserve equal-price order" "Practice/SortBookByPrice.cs" $'2 B AuthorB 10.0\n3 C AuthorC 20.0\n4 D AuthorD 20.0\n1 A AuthorA 30.0' <<'INPUT'
1
A
AuthorA
30
2
B
AuthorB
10
3
C
AuthorC
20
4
D
AuthorD
20
INPUT


run_case "Parse ISBN-13 groups using the supplied sample" "Practice/Split.cs" $'Enter ISBN: \nGSI Prefix: 978\nGroup Identifier: 0\nPublisher Code: 13\nItem Number: 110362\nCheck Digit: 8' <<'INPUT'
978-0-13-110362-8
INPUT

run_case "Reject malformed ISBN group layout" "Practice/Split.cs" $'Enter ISBN: \nInvalid ISBN' <<'INPUT'
978-0-13-110362-88
INPUT

run_case "Sum even values from five integers on separate lines" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10
5
20
8
13
INPUT

run_case "Sum even values accepts one-line input" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10 5 20 8 13
INPUT

run_case "Sum prime digits and ignore a leading minus sign" "Practice/Sum_Prime_Digits.cs" "Sum of the prime digits: 17" <<'INPUT'
-2345678910
INPUT

run_case "No prime digits returns message" "Practice/Sum_Prime_Digits.cs" "No prime digits found" <<'INPUT'
18049
INPUT

run_case "Unique characters preserve first appearance in lowercase" "Practice/UniqueCharacters.cs" "xperinc" <<'INPUT'
xperience
INPUT

run_case "Average values between two present limits" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
1
4
INPUT

run_case "Average limits work when supplied in reverse order" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
4
1
INPUT

run_case "Average with adjacent limits reports no interior elements" "Practice/avg.cs" "No elements between limits" <<'INPUT'
3
1 2 3
1
2
INPUT

run_case "Even digit count threshold is true" "Practice/evencheck.cs" "True" <<'INPUT'
2468
INPUT

run_case "Even digit count below threshold is false" "Practice/evencheck.cs" "False" <<'INPUT'
12345
INPUT

run_case "Even digit count handles negative numbers" "Practice/evencheck.cs" "True" <<'INPUT'
-246
INPUT

run_case "Even digit count rejects non-numeric characters" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
24a6
INPUT

run_case "Even digit count rejects a misplaced sign" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
1-2
INPUT

run_case "Even digit count rejects a sign without digits" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
+
INPUT

run_case "Count star and hash difference" "Practice/practice2.cs" "1" <<'INPUT'
***##
INPUT

run_case "Multiplication table through requested limit" "Practice/table.cs" $'3 x 1 = 3\n3 x 2 = 6\n3 x 3 = 9\n3 x 4 = 12\n3 x 5 = 15' <<'INPUT'
3 5
INPUT

run_case "Footwear count and second-highest brand price" "Practice/test.cs" $'4\n200' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Nike
INPUT

run_case "Footwear brand missing is handled" "Practice/test.cs" $'4\nBrand not available' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Puma
INPUT

run_case "Sort three names in dictionary order" "Practice/SortingName.cs" $'Arijit\nArnab\nMinaz' <<'INPUT'
Arijit
Minaz
Arnab
INPUT

run_case "Count spaces and non-space characters" "Practice/Space_Count.cs" $'Number of space : 3\nNumber of character : 14' <<'INPUT'
Arijit is bad boy
INPUT

run_case "Convert a string into a character array" "Practice/StringToArray.cs" "[A, r, i, j, i, t]" <<'INPUT'
Arijit
INPUT

run_case "Sum even digits in a number string" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 20" <<'INPUT'
1234567890
INPUT

echo "========================================"
echo "Practice regression summary: $PASS_COUNT passed, $FAIL_COUNT failed"
if [[ "$FAIL_COUNT" -gt 0 ]]; then
    exit 1
fi
3#C\n4#D\n2' <<'INPUT'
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
100
3
C
35
M
200
4
D
30
F
200
30
INPUT

run_case "Second-lowest salary returns null for one employee" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\n1' <<'INPUT'
1
1
A
25
M
100
25
INPUT

run_case "Second-lowest salary returns null for an empty employee list" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\nNo employee found for the given age' <<'INPUT'
0
25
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


run_case "Missing numbers are found even when input is unsorted" "Practice/Missing.cs" "3 5 6 7 10 13" <<'INPUT'
14 1 4 2 8 9 11 12
INPUT

repeat_input="Hello@123World456"
repeat_expected="The array conversion: [Hello, @, 123, World, 456]"
repeat_expected+=$'\n'
for ((i = 0; i < 8; i++)); do
    repeat_expected+="$repeat_input"
done
run_case "Repeat count uses one-based numeric-token positions" "Practice/RepeatString.cs" "$repeat_expected" <<'INPUT'
Hello@123World456
INPUT

run_case "RepeatString preserves whitespace as a punctuation token" "Practice/RepeatString.cs" $'The array conversion: [A,   , 12,  , B]\nA  12 BA  12 BA  12 B' <<'INPUT'
A  12 B
INPUT

run_case "Vehicle wheel calculation valid case" "Practice/practice1.cs" $'Value of V :Value of W :FW = 5\nTW = 5' <<'INPUT'
10
30
INPUT

run_case "Vehicle wheel calculation rejects impossible wheel count" "Practice/practice1.cs" "Value of V :Value of W :Invalid input" <<'INPUT'
1
100
INPUT

run_case "Cruise guest count calculates maximum occupancy" "Practice/practice3.cs" $'Enter number of time : Entry 1:Entry 2:Entry 3:Leave 1:Leave 2:Leave 3:7 4 9 \nMaximum number of guests on cruise at an instance : 9' <<'INPUT'
3
10
5
7
3
8
2
INPUT

run_case "Cruise guest count rejects zero time points" "Practice/practice3.cs" "Enter number of time : Invalid input" <<'INPUT'
0
INPUT

run_case "Company handles zero employees without indexing an empty array" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nAverage salary: 0.0\nMax salary: 0.0\nEmployees with designation: ' <<'INPUT'
Acme
0
Manager
INPUT

run_case "Company sample calculates averages and filters designation case-insensitively" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nEmployee 1:\nEnter id: Enter name: Enter designation: Enter salary: Employee 2:\nEnter id: Enter name: Enter designation: Enter salary: Employee 3:\nEnter id: Enter name: Enter designation: Enter salary: Average salary: 4500.0\nMax salary: 5000.0\nEmployees with designation: ID: 102, Name: Jane Doe, Designation: Engineer, Salary: 4000.0\nID: 103, Name: Bob Johnson, Designation: Engineer, Salary: 4500.0' <<'INPUT'
ABC Company
3
101
John Smith
Manager
5000
102
Jane Doe
Engineer
4000
103
Bob Johnson
Engineer
4500
eNgInEeR
INPUT

run_case "Uppercase word search handles repeated spaces" "Practice/Find_UpperCase.cs" $'The words starts with capital letter: \nThe\nBrown\nFox' <<'INPUT'
The  quick Brown   Fox jumps over the lazy dog
INPUT

run_case "First and last letter check handles repeated spaces" "Practice/Same_1st_2nd_Letter.cs" "2" <<'INPUT'
Anna  asked about  Ginseng recipe
INPUT

run_case "Last character extraction handles leading and trailing spaces" "Practice/LastChar.cs" "itge" <<'INPUT'
  Kalyani Government Engineering College  
INPUT

run_case "Palindrome word search ignores repeated whitespace" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nnitin\nI\nmalayalam\nThe number of palindrom words: 3' <<'INPUT'
My  name is nitin and I can speak malayalam
INPUT

run_case "Palindrome word search reports no-match message" "Practice/Palindrome_in_String.cs" $'Enter a string: \nNo such palindrom words' <<'INPUT'
This is not one
INPUT

run_case "Palindrome word search preserves case and punctuation" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nlevel\nThe number of palindrom words: 1' <<'INPUT'
Madam madam, level
INPUT

run_case "Player with zero runs is still a valid match" "Practice/PlayerIPA.cs" $'0\n4\n2' <<'INPUT'
1
A
0
Batsman
Test
2
B
10
Batsman
ODI
3
C
5
Bowler
Test
4
D
20
Batsman
ODI
Batsman
ODI
INPUT

run_case "Player search preserves original no-match message" "Practice/PlayerIPA.cs" $'No such player\nNo Player with given match Type' <<'INPUT'
1
A
10
Batsman
Test
2
B
20
Bowler
ODI
3
C
30
Batsman
Test
4
D
40
Bowler
ODI
Keeper
T20
INPUT

run_case "Maximum prime in diagonals excludes one and finds 13" "Practice/MaximumPrimeInDiagMatrix.cs" $'Enter number of row/column :[8, 7, 4]\n[12, 7, 13, 8, 7, 4]\n[7, 13, 7]\nThe maximum prime : 13' <<'INPUT'
3
12 4 8
5 7 6
4 8 13
INPUT


run_case "Perfect number six" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
6
INPUT

run_case "Zero is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
0
INPUT

run_case "Negative odd number reverses with its sign" "Practice/Odd_Reverse.cs" "The reverse of the number : -321" <<'INPUT'
-123
INPUT

run_case "Even number is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
234
INPUT

run_case "Repeated digit sum handles negative values" "Practice/RepeatedSum_Digit.cs" "6" <<'INPUT'
-195
INPUT

run_case "Number extraction reads the supplied input string" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Divisibility by three handles negative input" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Even digit sum ignores a leading minus sign" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 12" <<'INPUT'
-123456
INPUT

run_case "Prime digit count ignores a negative sign" "Practice/CountPrime.cs" "3" <<'INPUT'
-257
INPUT

run_case "Sum of first 100000 natural numbers uses wide arithmetic" "Practice/Sum_Upto_n.cs" "5000050000" <<'INPUT'
100000
INPUT

run_case "Sum of natural numbers for a non-positive limit is zero" "Practice/Sum_Upto_n.cs" "0" <<'INPUT'
-5
INPUT


run_case "Perfect number 28" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
28
INPUT

run_case "Non-perfect number 12" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
12
INPUT

run_case "One is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
1
INPUT

run_case "Reverse odd positive integer" "Practice/Odd_Reverse.cs" "The reverse of the number : 531" <<'INPUT'
135
INPUT

run_case "Even integer is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
246
INPUT

run_case "Repeated digit sum" "Practice/RepeatedSum_Digit.cs" "2" <<'INPUT'
9875
INPUT

run_case "Repeated digit sum supports long minimum value" "Practice/RepeatedSum_Digit.cs" "8" <<'INPUT'
-9223372036854775808
INPUT

run_case "Sum contiguous numbers in mixed text" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Sum of digits divisible by three for a negative integer" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Count prime digits" "Practice/CountPrime.cs" "4" <<'INPUT'
a235789
INPUT

run_case "Maximum ASCII character" "Practice/MaximumAscii.cs" "t" <<'INPUT'
Arijit
INPUT

run_case "Maximum ASCII handles empty input" "Practice/MaximumAscii.cs" "NA" <<'INPUT'
INPUT

run_case "Smallest character" "Practice/Smallest_Character.cs" "a" <<'INPUT'
arijit
INPUT

run_case "Smallest character handles empty input" "Practice/Smallest_Character.cs" "NA" <<'INPUT'
INPUT

run_case "Find first index of character" "Practice/IndexNumber_Calculate.cs" "1" <<'INPUT'
Carrot
a
INPUT

run_case "Missing character index returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot
z
INPUT

run_case "Empty character index input returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot

INPUT

run_case "Character occurrence count" "Practice/charCount.cs" "2" <<'INPUT'
Priyanka
a
INPUT

run_case "Missing character occurrence returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka
z
INPUT

run_case "Empty character count target returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka

INPUT

run_case "Sum even integers including negatives" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [10, 15, 20, 25]\nSum of even numbers in the array: 30' <<'INPUT'
4
10 15 20 25
INPUT

run_case "Negative even integer array sum" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [-4, -3, 2]\nSum of even numbers in the array: -2' <<'INPUT'
3
-4 -3 2
INPUT

run_case "Sum up to ten" "Practice/Sum_Upto_n.cs" "55" <<'INPUT'
10
INPUT

run_case "Sum with a large supported input uses a wide accumulator" "Practice/Sum_Upto_n.cs" "2000001000000" <<'INPUT'
2000000
INPUT

run_case "First non-repeated character" "Practice/First_NonRepeated_Char.cs" "n" <<'INPUT'
minimum
INPUT

run_case "No non-repeated character prints empty output" "Practice/First_NonRepeated_Char.cs" "" <<'INPUT'
aabb
INPUT

run_case "Prefix before first repeated character" "Practice/First_Longest_Nonrepeated_Substring.cs" "Arij" <<'INPUT'
Arijit
INPUT

run_case "Unique input remains unchanged" "Practice/First_Longest_Nonrepeated_Substring.cs" "abc" <<'INPUT'
abc
INPUT


run_case "Characters at zero-based odd indexes" "Practice/Character_odd_place.cs" "rjt" <<'INPUT'
Arijit
INPUT

run_case "Words with consecutive vowels" "Practice/Consecutive2vowels.cs" "2" <<'INPUT'
I enjoy eating spaghetti and meatballs for dinner
INPUT

run_case "Consonants at one-based odd positions" "Practice/Consonent_OddPosition.cs" "hs" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Count vowels consonants and digits" "Practice/CountVowel.cs" $'Vowel : 3\nConsonant : 7\nNumber : 3' <<'INPUT'
Hello World 123!
INPUT

run_case "Count lowercase letters" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt
INPUT

run_case "Lowercase count ignores uppercase and punctuation" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt-123!
INPUT

run_case "Count words with repeated spaces and tabs" "Practice/Count_Word.cs" "Number of word : 4" <<'INPUT'
Kalyani  Government	Engineering College
INPUT

run_case "Fibonacci numbers up to twenty" "Practice/Fibonacci.cs" "0 1 1 2 3 5 8 13" <<'INPUT'
20
INPUT

run_case "Fibonacci includes zero limit" "Practice/Fibonacci.cs" "0" <<'INPUT'
0
INPUT

run_case "Find word count ignores punctuation but remains case sensitive" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 2" <<'INPUT'
Home, Sweet Home! home.
Home
INPUT

run_case "Find word count does not match different casing" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 0" <<'INPUT'
Home, Sweet Home! home.
HOME
INPUT

run_case "Split sentence into non-empty words" "Practice/IPA_practice1.cs" $'Kalyani\nGovt\nEng\nCollege' <<'INPUT'
Kalyani   Govt Eng College
INPUT

run_case "Find largest word" "Practice/LargestWord.cs" "The largest string is: funny" <<'INPUT'
He is so funny boy
INPUT

run_case "Find majority element" "Practice/Majority.cs" "The element : 2" <<'INPUT'
7
1 2 3 2 2 2 5
INPUT

run_case "No majority element" "Practice/Majority.cs" "There are no elements" <<'INPUT'
4
1 2 3 4
INPUT

run_case "Character frequencies preserve first appearance order" "Practice/Occurance.cs" $'b: 1\na: 3\nn: 2' <<'INPUT'
banana
INPUT

run_case "Character frequencies ignore whitespace" "Practice/Occurance.cs" $'a: 2\nb: 1' <<'INPUT'
a  b a
INPUT

run_case "Palindrome string" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
pop
INPUT

run_case "Palindrome check is case sensitive" "Practice/Palindrome.cs" "None" <<'INPUT'
Papa
INPUT

run_case "Empty string is a palindrome" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
INPUT

run_case "Positive perfect square" "Practice/PerfectSquareOrNot.cs" "Perfect Square" <<'INPUT'
49
INPUT

run_case "Negative number is not a perfect square" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
-4
INPUT

run_case "Large non-square integer" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
2147483647
INPUT


run_case "Remove consecutive duplicate characters" "Practice/Remove2ConsecutiveLetter.cs" "abcdef" <<'INPUT'
abbcddeff
INPUT

run_case "Remove all occurrences of a character" "Practice/RemoveLetter.cs" "Arjt" <<'INPUT'
Arijit
i
INPUT

run_case "Remove letter with empty target leaves input unchanged" "Practice/RemoveLetter.cs" "Arijit" <<'INPUT'
Arijit

INPUT

run_case "Remove duplicate characters preserving first appearance" "Practice/Remove_Duplicate.cs" "New string removing Duplicates : Arijt Ghos" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Remove vowels from a sentence" "Practice/Remove_Vowel.cs" "rjt Ghsh" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Decode single digit repetition counts" "Practice/RepeatedNumber.cs" "aabbbc" <<'INPUT'
a2b3c1
INPUT

run_case "Decode multi-digit repetition counts" "Practice/RepeatedNumber.cs" "aaaaaaaaaaaab" <<'INPUT'
a12b1
INPUT

run_case "Reverse a string" "Practice/ReverseString.cs" "tijirA" <<'INPUT'
Arijit
INPUT

run_case "Group employees by city preserving city order" "Practice/Set_Employees_By_Location.cs" $'Number of Employee: 1> Enter name: Enter city: 2> Enter name: Enter city: 3> Enter name: Enter city: Kolkata: A,C\nBengaluru: B' <<'INPUT'
3
A
Kolkata
B
Bengaluru
C
Kolkata
INPUT

run_case "Sort books by ascending price and preserve equal-price order" "Practice/SortBookByPrice.cs" $'2 B AuthorB 10.0\n3 C AuthorC 20.0\n4 D AuthorD 20.0\n1 A AuthorA 30.0' <<'INPUT'
1
A
AuthorA
30
2
B
AuthorB
10
3
C
AuthorC
20
4
D
AuthorD
20
INPUT


run_case "Parse ISBN-13 groups using the supplied sample" "Practice/Split.cs" $'Enter ISBN: \nGSI Prefix: 978\nGroup Identifier: 0\nPublisher Code: 13\nItem Number: 110362\nCheck Digit: 8' <<'INPUT'
978-0-13-110362-8
INPUT

run_case "Reject malformed ISBN group layout" "Practice/Split.cs" $'Enter ISBN: \nInvalid ISBN' <<'INPUT'
978-0-13-110362-88
INPUT

run_case "Sum even values from five integers on separate lines" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10
5
20
8
13
INPUT

run_case "Sum even values accepts one-line input" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10 5 20 8 13
INPUT

run_case "Sum prime digits and ignore a leading minus sign" "Practice/Sum_Prime_Digits.cs" "Sum of the prime digits: 17" <<'INPUT'
-2345678910
INPUT

run_case "No prime digits returns message" "Practice/Sum_Prime_Digits.cs" "No prime digits found" <<'INPUT'
18049
INPUT

run_case "Unique characters preserve first appearance in lowercase" "Practice/UniqueCharacters.cs" "xperinc" <<'INPUT'
xperience
INPUT

run_case "Average values between two present limits" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
1
4
INPUT

run_case "Average limits work when supplied in reverse order" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
4
1
INPUT

run_case "Average with adjacent limits reports no interior elements" "Practice/avg.cs" "No elements between limits" <<'INPUT'
3
1 2 3
1
2
INPUT

run_case "Even digit count threshold is true" "Practice/evencheck.cs" "True" <<'INPUT'
2468
INPUT

run_case "Even digit count below threshold is false" "Practice/evencheck.cs" "False" <<'INPUT'
12345
INPUT

run_case "Even digit count handles negative numbers" "Practice/evencheck.cs" "True" <<'INPUT'
-246
INPUT

run_case "Even digit count rejects non-numeric characters" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
24a6
INPUT

run_case "Even digit count rejects a misplaced sign" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
1-2
INPUT

run_case "Even digit count rejects a sign without digits" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
+
INPUT

run_case "Count star and hash difference" "Practice/practice2.cs" "1" <<'INPUT'
***##
INPUT

run_case "Multiplication table through requested limit" "Practice/table.cs" $'3 x 1 = 3\n3 x 2 = 6\n3 x 3 = 9\n3 x 4 = 12\n3 x 5 = 15' <<'INPUT'
3 5
INPUT

run_case "Footwear count and second-highest brand price" "Practice/test.cs" $'4\n200' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Nike
INPUT

run_case "Footwear brand missing is handled" "Practice/test.cs" $'4\nBrand not available' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Puma
INPUT

run_case "Sort three names in dictionary order" "Practice/SortingName.cs" $'Arijit\nArnab\nMinaz' <<'INPUT'
Arijit
Minaz
Arnab
INPUT

run_case "Count spaces and non-space characters" "Practice/Space_Count.cs" $'Number of space : 3\nNumber of character : 14' <<'INPUT'
Arijit is bad boy
INPUT

run_case "Convert a string into a character array" "Practice/StringToArray.cs" "[A, r, i, j, i, t]" <<'INPUT'
Arijit
INPUT

run_case "Sum even digits in a number string" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 20" <<'INPUT'
1234567890
INPUT

echo "========================================"
echo "Practice regression summary: $PASS_COUNT passed, $FAIL_COUNT failed"
if [[ "$FAIL_COUNT" -gt 0 ]]; then
    exit 1
fi
2#B\n3#C\n2' <<'INPUT'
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

run_case "Second-lowest distinct salary skips duplicate minimum values" "Practice/2nd_Lowest_Salary/Solution.cs" $'3#C\n2' <<'INPUT'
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
100
3
C
35
M
200
4
D
30
F
200
30
INPUT

run_case "Second-lowest salary returns null for one employee" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\n1' <<'INPUT'
1
1
A
25
M
100
25
INPUT

run_case "Second-lowest salary returns null for an empty employee list" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\nNo employee found for the given age' <<'INPUT'
0
25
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


run_case "Missing numbers are found even when input is unsorted" "Practice/Missing.cs" "3 5 6 7 10 13" <<'INPUT'
14 1 4 2 8 9 11 12
INPUT

repeat_input="Hello@123World456"
repeat_expected="The array conversion: [Hello, @, 123, World, 456]"
repeat_expected+=$'\n'
for ((i = 0; i < 8; i++)); do
    repeat_expected+="$repeat_input"
done
run_case "Repeat count uses one-based numeric-token positions" "Practice/RepeatString.cs" "$repeat_expected" <<'INPUT'
Hello@123World456
INPUT

run_case "RepeatString preserves whitespace as a punctuation token" "Practice/RepeatString.cs" $'The array conversion: [A,   , 12,  , B]\nA  12 BA  12 BA  12 B' <<'INPUT'
A  12 B
INPUT

run_case "Vehicle wheel calculation valid case" "Practice/practice1.cs" $'Value of V :Value of W :FW = 5\nTW = 5' <<'INPUT'
10
30
INPUT

run_case "Vehicle wheel calculation rejects impossible wheel count" "Practice/practice1.cs" "Value of V :Value of W :Invalid input" <<'INPUT'
1
100
INPUT

run_case "Cruise guest count calculates maximum occupancy" "Practice/practice3.cs" $'Enter number of time : Entry 1:Entry 2:Entry 3:Leave 1:Leave 2:Leave 3:7 4 9 \nMaximum number of guests on cruise at an instance : 9' <<'INPUT'
3
10
5
7
3
8
2
INPUT

run_case "Cruise guest count rejects zero time points" "Practice/practice3.cs" "Enter number of time : Invalid input" <<'INPUT'
0
INPUT

run_case "Company handles zero employees without indexing an empty array" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nAverage salary: 0.0\nMax salary: 0.0\nEmployees with designation: ' <<'INPUT'
Acme
0
Manager
INPUT

run_case "Company sample calculates averages and filters designation case-insensitively" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nEmployee 1:\nEnter id: Enter name: Enter designation: Enter salary: Employee 2:\nEnter id: Enter name: Enter designation: Enter salary: Employee 3:\nEnter id: Enter name: Enter designation: Enter salary: Average salary: 4500.0\nMax salary: 5000.0\nEmployees with designation: ID: 102, Name: Jane Doe, Designation: Engineer, Salary: 4000.0\nID: 103, Name: Bob Johnson, Designation: Engineer, Salary: 4500.0' <<'INPUT'
ABC Company
3
101
John Smith
Manager
5000
102
Jane Doe
Engineer
4000
103
Bob Johnson
Engineer
4500
eNgInEeR
INPUT

run_case "Uppercase word search handles repeated spaces" "Practice/Find_UpperCase.cs" $'The words starts with capital letter: \nThe\nBrown\nFox' <<'INPUT'
The  quick Brown   Fox jumps over the lazy dog
INPUT

run_case "First and last letter check handles repeated spaces" "Practice/Same_1st_2nd_Letter.cs" "2" <<'INPUT'
Anna  asked about  Ginseng recipe
INPUT

run_case "Last character extraction handles leading and trailing spaces" "Practice/LastChar.cs" "itge" <<'INPUT'
  Kalyani Government Engineering College  
INPUT

run_case "Palindrome word search ignores repeated whitespace" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nnitin\nI\nmalayalam\nThe number of palindrom words: 3' <<'INPUT'
My  name is nitin and I can speak malayalam
INPUT

run_case "Palindrome word search reports no-match message" "Practice/Palindrome_in_String.cs" $'Enter a string: \nNo such palindrom words' <<'INPUT'
This is not one
INPUT

run_case "Palindrome word search preserves case and punctuation" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nlevel\nThe number of palindrom words: 1' <<'INPUT'
Madam madam, level
INPUT

run_case "Player with zero runs is still a valid match" "Practice/PlayerIPA.cs" $'0\n4\n2' <<'INPUT'
1
A
0
Batsman
Test
2
B
10
Batsman
ODI
3
C
5
Bowler
Test
4
D
20
Batsman
ODI
Batsman
ODI
INPUT

run_case "Player search preserves original no-match message" "Practice/PlayerIPA.cs" $'No such player\nNo Player with given match Type' <<'INPUT'
1
A
10
Batsman
Test
2
B
20
Bowler
ODI
3
C
30
Batsman
Test
4
D
40
Bowler
ODI
Keeper
T20
INPUT

run_case "Maximum prime in diagonals excludes one and finds 13" "Practice/MaximumPrimeInDiagMatrix.cs" $'Enter number of row/column :[8, 7, 4]\n[12, 7, 13, 8, 7, 4]\n[7, 13, 7]\nThe maximum prime : 13' <<'INPUT'
3
12 4 8
5 7 6
4 8 13
INPUT


run_case "Perfect number six" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
6
INPUT

run_case "Zero is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
0
INPUT

run_case "Negative odd number reverses with its sign" "Practice/Odd_Reverse.cs" "The reverse of the number : -321" <<'INPUT'
-123
INPUT

run_case "Even number is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
234
INPUT

run_case "Repeated digit sum handles negative values" "Practice/RepeatedSum_Digit.cs" "6" <<'INPUT'
-195
INPUT

run_case "Number extraction reads the supplied input string" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Divisibility by three handles negative input" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Even digit sum ignores a leading minus sign" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 12" <<'INPUT'
-123456
INPUT

run_case "Prime digit count ignores a negative sign" "Practice/CountPrime.cs" "3" <<'INPUT'
-257
INPUT

run_case "Sum of first 100000 natural numbers uses wide arithmetic" "Practice/Sum_Upto_n.cs" "5000050000" <<'INPUT'
100000
INPUT

run_case "Sum of natural numbers for a non-positive limit is zero" "Practice/Sum_Upto_n.cs" "0" <<'INPUT'
-5
INPUT


run_case "Perfect number 28" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
28
INPUT

run_case "Non-perfect number 12" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
12
INPUT

run_case "One is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
1
INPUT

run_case "Reverse odd positive integer" "Practice/Odd_Reverse.cs" "The reverse of the number : 531" <<'INPUT'
135
INPUT

run_case "Even integer is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
246
INPUT

run_case "Repeated digit sum" "Practice/RepeatedSum_Digit.cs" "2" <<'INPUT'
9875
INPUT

run_case "Repeated digit sum supports long minimum value" "Practice/RepeatedSum_Digit.cs" "8" <<'INPUT'
-9223372036854775808
INPUT

run_case "Sum contiguous numbers in mixed text" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Sum of digits divisible by three for a negative integer" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Count prime digits" "Practice/CountPrime.cs" "4" <<'INPUT'
a235789
INPUT

run_case "Maximum ASCII character" "Practice/MaximumAscii.cs" "t" <<'INPUT'
Arijit
INPUT

run_case "Maximum ASCII handles empty input" "Practice/MaximumAscii.cs" "NA" <<'INPUT'
INPUT

run_case "Smallest character" "Practice/Smallest_Character.cs" "a" <<'INPUT'
arijit
INPUT

run_case "Smallest character handles empty input" "Practice/Smallest_Character.cs" "NA" <<'INPUT'
INPUT

run_case "Find first index of character" "Practice/IndexNumber_Calculate.cs" "1" <<'INPUT'
Carrot
a
INPUT

run_case "Missing character index returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot
z
INPUT

run_case "Empty character index input returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot

INPUT

run_case "Character occurrence count" "Practice/charCount.cs" "2" <<'INPUT'
Priyanka
a
INPUT

run_case "Missing character occurrence returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka
z
INPUT

run_case "Empty character count target returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka

INPUT

run_case "Sum even integers including negatives" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [10, 15, 20, 25]\nSum of even numbers in the array: 30' <<'INPUT'
4
10 15 20 25
INPUT

run_case "Negative even integer array sum" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [-4, -3, 2]\nSum of even numbers in the array: -2' <<'INPUT'
3
-4 -3 2
INPUT

run_case "Sum up to ten" "Practice/Sum_Upto_n.cs" "55" <<'INPUT'
10
INPUT

run_case "Sum with a large supported input uses a wide accumulator" "Practice/Sum_Upto_n.cs" "2000001000000" <<'INPUT'
2000000
INPUT

run_case "First non-repeated character" "Practice/First_NonRepeated_Char.cs" "n" <<'INPUT'
minimum
INPUT

run_case "No non-repeated character prints empty output" "Practice/First_NonRepeated_Char.cs" "" <<'INPUT'
aabb
INPUT

run_case "Prefix before first repeated character" "Practice/First_Longest_Nonrepeated_Substring.cs" "Arij" <<'INPUT'
Arijit
INPUT

run_case "Unique input remains unchanged" "Practice/First_Longest_Nonrepeated_Substring.cs" "abc" <<'INPUT'
abc
INPUT


run_case "Characters at zero-based odd indexes" "Practice/Character_odd_place.cs" "rjt" <<'INPUT'
Arijit
INPUT

run_case "Words with consecutive vowels" "Practice/Consecutive2vowels.cs" "2" <<'INPUT'
I enjoy eating spaghetti and meatballs for dinner
INPUT

run_case "Consonants at one-based odd positions" "Practice/Consonent_OddPosition.cs" "hs" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Count vowels consonants and digits" "Practice/CountVowel.cs" $'Vowel : 3\nConsonant : 7\nNumber : 3' <<'INPUT'
Hello World 123!
INPUT

run_case "Count lowercase letters" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt
INPUT

run_case "Lowercase count ignores uppercase and punctuation" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt-123!
INPUT

run_case "Count words with repeated spaces and tabs" "Practice/Count_Word.cs" "Number of word : 4" <<'INPUT'
Kalyani  Government	Engineering College
INPUT

run_case "Fibonacci numbers up to twenty" "Practice/Fibonacci.cs" "0 1 1 2 3 5 8 13" <<'INPUT'
20
INPUT

run_case "Fibonacci includes zero limit" "Practice/Fibonacci.cs" "0" <<'INPUT'
0
INPUT

run_case "Find word count ignores punctuation but remains case sensitive" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 2" <<'INPUT'
Home, Sweet Home! home.
Home
INPUT

run_case "Find word count does not match different casing" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 0" <<'INPUT'
Home, Sweet Home! home.
HOME
INPUT

run_case "Split sentence into non-empty words" "Practice/IPA_practice1.cs" $'Kalyani\nGovt\nEng\nCollege' <<'INPUT'
Kalyani   Govt Eng College
INPUT

run_case "Find largest word" "Practice/LargestWord.cs" "The largest string is: funny" <<'INPUT'
He is so funny boy
INPUT

run_case "Find majority element" "Practice/Majority.cs" "The element : 2" <<'INPUT'
7
1 2 3 2 2 2 5
INPUT

run_case "No majority element" "Practice/Majority.cs" "There are no elements" <<'INPUT'
4
1 2 3 4
INPUT

run_case "Character frequencies preserve first appearance order" "Practice/Occurance.cs" $'b: 1\na: 3\nn: 2' <<'INPUT'
banana
INPUT

run_case "Character frequencies ignore whitespace" "Practice/Occurance.cs" $'a: 2\nb: 1' <<'INPUT'
a  b a
INPUT

run_case "Palindrome string" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
pop
INPUT

run_case "Palindrome check is case sensitive" "Practice/Palindrome.cs" "None" <<'INPUT'
Papa
INPUT

run_case "Empty string is a palindrome" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
INPUT

run_case "Positive perfect square" "Practice/PerfectSquareOrNot.cs" "Perfect Square" <<'INPUT'
49
INPUT

run_case "Negative number is not a perfect square" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
-4
INPUT

run_case "Large non-square integer" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
2147483647
INPUT


run_case "Remove consecutive duplicate characters" "Practice/Remove2ConsecutiveLetter.cs" "abcdef" <<'INPUT'
abbcddeff
INPUT

run_case "Remove all occurrences of a character" "Practice/RemoveLetter.cs" "Arjt" <<'INPUT'
Arijit
i
INPUT

run_case "Remove letter with empty target leaves input unchanged" "Practice/RemoveLetter.cs" "Arijit" <<'INPUT'
Arijit

INPUT

run_case "Remove duplicate characters preserving first appearance" "Practice/Remove_Duplicate.cs" "New string removing Duplicates : Arijt Ghos" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Remove vowels from a sentence" "Practice/Remove_Vowel.cs" "rjt Ghsh" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Decode single digit repetition counts" "Practice/RepeatedNumber.cs" "aabbbc" <<'INPUT'
a2b3c1
INPUT

run_case "Decode multi-digit repetition counts" "Practice/RepeatedNumber.cs" "aaaaaaaaaaaab" <<'INPUT'
a12b1
INPUT

run_case "Reverse a string" "Practice/ReverseString.cs" "tijirA" <<'INPUT'
Arijit
INPUT

run_case "Group employees by city preserving city order" "Practice/Set_Employees_By_Location.cs" $'Number of Employee: 1> Enter name: Enter city: 2> Enter name: Enter city: 3> Enter name: Enter city: Kolkata: A,C\nBengaluru: B' <<'INPUT'
3
A
Kolkata
B
Bengaluru
C
Kolkata
INPUT

run_case "Sort books by ascending price and preserve equal-price order" "Practice/SortBookByPrice.cs" $'2 B AuthorB 10.0\n3 C AuthorC 20.0\n4 D AuthorD 20.0\n1 A AuthorA 30.0' <<'INPUT'
1
A
AuthorA
30
2
B
AuthorB
10
3
C
AuthorC
20
4
D
AuthorD
20
INPUT


run_case "Parse ISBN-13 groups using the supplied sample" "Practice/Split.cs" $'Enter ISBN: \nGSI Prefix: 978\nGroup Identifier: 0\nPublisher Code: 13\nItem Number: 110362\nCheck Digit: 8' <<'INPUT'
978-0-13-110362-8
INPUT

run_case "Reject malformed ISBN group layout" "Practice/Split.cs" $'Enter ISBN: \nInvalid ISBN' <<'INPUT'
978-0-13-110362-88
INPUT

run_case "Sum even values from five integers on separate lines" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10
5
20
8
13
INPUT

run_case "Sum even values accepts one-line input" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10 5 20 8 13
INPUT

run_case "Sum prime digits and ignore a leading minus sign" "Practice/Sum_Prime_Digits.cs" "Sum of the prime digits: 17" <<'INPUT'
-2345678910
INPUT

run_case "No prime digits returns message" "Practice/Sum_Prime_Digits.cs" "No prime digits found" <<'INPUT'
18049
INPUT

run_case "Unique characters preserve first appearance in lowercase" "Practice/UniqueCharacters.cs" "xperinc" <<'INPUT'
xperience
INPUT

run_case "Average values between two present limits" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
1
4
INPUT

run_case "Average limits work when supplied in reverse order" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
4
1
INPUT

run_case "Average with adjacent limits reports no interior elements" "Practice/avg.cs" "No elements between limits" <<'INPUT'
3
1 2 3
1
2
INPUT

run_case "Even digit count threshold is true" "Practice/evencheck.cs" "True" <<'INPUT'
2468
INPUT

run_case "Even digit count below threshold is false" "Practice/evencheck.cs" "False" <<'INPUT'
12345
INPUT

run_case "Even digit count handles negative numbers" "Practice/evencheck.cs" "True" <<'INPUT'
-246
INPUT

run_case "Even digit count rejects non-numeric characters" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
24a6
INPUT

run_case "Even digit count rejects a misplaced sign" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
1-2
INPUT

run_case "Even digit count rejects a sign without digits" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
+
INPUT

run_case "Count star and hash difference" "Practice/practice2.cs" "1" <<'INPUT'
***##
INPUT

run_case "Multiplication table through requested limit" "Practice/table.cs" $'3 x 1 = 3\n3 x 2 = 6\n3 x 3 = 9\n3 x 4 = 12\n3 x 5 = 15' <<'INPUT'
3 5
INPUT

run_case "Footwear count and second-highest brand price" "Practice/test.cs" $'4\n200' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Nike
INPUT

run_case "Footwear brand missing is handled" "Practice/test.cs" $'4\nBrand not available' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Puma
INPUT

run_case "Sort three names in dictionary order" "Practice/SortingName.cs" $'Arijit\nArnab\nMinaz' <<'INPUT'
Arijit
Minaz
Arnab
INPUT

run_case "Count spaces and non-space characters" "Practice/Space_Count.cs" $'Number of space : 3\nNumber of character : 14' <<'INPUT'
Arijit is bad boy
INPUT

run_case "Convert a string into a character array" "Practice/StringToArray.cs" "[A, r, i, j, i, t]" <<'INPUT'
Arijit
INPUT

run_case "Sum even digits in a number string" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 20" <<'INPUT'
1234567890
INPUT

echo "========================================"
echo "Practice regression summary: $PASS_COUNT passed, $FAIL_COUNT failed"
if [[ "$FAIL_COUNT" -gt 0 ]]; then
    exit 1
fi
Number of space : 1\nNumber of character : 4' <<'INPUT'
a	b c
INPUT

run_case "String-to-array conversion handles an empty string" "Practice/StringToArray.cs" "[]" <<'INPUT'

INPUT

echo "========================================"
echo "Practice regression summary: $PASS_COUNT passed, $FAIL_COUNT failed"
if [[ "$FAIL_COUNT" -gt 0 ]]; then
    exit 1
fi
2#B\n3#C\n2' <<'INPUT'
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

run_case "Second-lowest distinct salary skips duplicate minimum values" "Practice/2nd_Lowest_Salary/Solution.cs" $'3#C\n2' <<'INPUT'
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
100
3
C
35
M
200
4
D
30
F
200
30
INPUT

run_case "Second-lowest salary returns null for one employee" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\n1' <<'INPUT'
1
1
A
25
M
100
25
INPUT

run_case "Second-lowest salary returns null for an empty employee list" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\nNo employee found for the given age' <<'INPUT'
0
25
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


run_case "Missing numbers are found even when input is unsorted" "Practice/Missing.cs" "3 5 6 7 10 13" <<'INPUT'
14 1 4 2 8 9 11 12
INPUT

repeat_input="Hello@123World456"
repeat_expected="The array conversion: [Hello, @, 123, World, 456]"
repeat_expected+=$'\n'
for ((i = 0; i < 8; i++)); do
    repeat_expected+="$repeat_input"
done
run_case "Repeat count uses one-based numeric-token positions" "Practice/RepeatString.cs" "$repeat_expected" <<'INPUT'
Hello@123World456
INPUT

run_case "RepeatString preserves whitespace as a punctuation token" "Practice/RepeatString.cs" $'The array conversion: [A,   , 12,  , B]\nA  12 BA  12 BA  12 B' <<'INPUT'
A  12 B
INPUT

run_case "Vehicle wheel calculation valid case" "Practice/practice1.cs" $'Value of V :Value of W :FW = 5\nTW = 5' <<'INPUT'
10
30
INPUT

run_case "Vehicle wheel calculation rejects impossible wheel count" "Practice/practice1.cs" "Value of V :Value of W :Invalid input" <<'INPUT'
1
100
INPUT

run_case "Cruise guest count calculates maximum occupancy" "Practice/practice3.cs" $'Enter number of time : Entry 1:Entry 2:Entry 3:Leave 1:Leave 2:Leave 3:7 4 9 \nMaximum number of guests on cruise at an instance : 9' <<'INPUT'
3
10
5
7
3
8
2
INPUT

run_case "Cruise guest count rejects zero time points" "Practice/practice3.cs" "Enter number of time : Invalid input" <<'INPUT'
0
INPUT

run_case "Company handles zero employees without indexing an empty array" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nAverage salary: 0.0\nMax salary: 0.0\nEmployees with designation: ' <<'INPUT'
Acme
0
Manager
INPUT

run_case "Company sample calculates averages and filters designation case-insensitively" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nEmployee 1:\nEnter id: Enter name: Enter designation: Enter salary: Employee 2:\nEnter id: Enter name: Enter designation: Enter salary: Employee 3:\nEnter id: Enter name: Enter designation: Enter salary: Average salary: 4500.0\nMax salary: 5000.0\nEmployees with designation: ID: 102, Name: Jane Doe, Designation: Engineer, Salary: 4000.0\nID: 103, Name: Bob Johnson, Designation: Engineer, Salary: 4500.0' <<'INPUT'
ABC Company
3
101
John Smith
Manager
5000
102
Jane Doe
Engineer
4000
103
Bob Johnson
Engineer
4500
eNgInEeR
INPUT

run_case "Uppercase word search handles repeated spaces" "Practice/Find_UpperCase.cs" $'The words starts with capital letter: \nThe\nBrown\nFox' <<'INPUT'
The  quick Brown   Fox jumps over the lazy dog
INPUT

run_case "First and last letter check handles repeated spaces" "Practice/Same_1st_2nd_Letter.cs" "2" <<'INPUT'
Anna  asked about  Ginseng recipe
INPUT

run_case "Last character extraction handles leading and trailing spaces" "Practice/LastChar.cs" "itge" <<'INPUT'
  Kalyani Government Engineering College  
INPUT

run_case "Palindrome word search ignores repeated whitespace" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nnitin\nI\nmalayalam\nThe number of palindrom words: 3' <<'INPUT'
My  name is nitin and I can speak malayalam
INPUT

run_case "Palindrome word search reports no-match message" "Practice/Palindrome_in_String.cs" $'Enter a string: \nNo such palindrom words' <<'INPUT'
This is not one
INPUT

run_case "Palindrome word search preserves case and punctuation" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nlevel\nThe number of palindrom words: 1' <<'INPUT'
Madam madam, level
INPUT

run_case "Player with zero runs is still a valid match" "Practice/PlayerIPA.cs" $'0\n4\n2' <<'INPUT'
1
A
0
Batsman
Test
2
B
10
Batsman
ODI
3
C
5
Bowler
Test
4
D
20
Batsman
ODI
Batsman
ODI
INPUT

run_case "Player search preserves original no-match message" "Practice/PlayerIPA.cs" $'No such player\nNo Player with given match Type' <<'INPUT'
1
A
10
Batsman
Test
2
B
20
Bowler
ODI
3
C
30
Batsman
Test
4
D
40
Bowler
ODI
Keeper
T20
INPUT

run_case "Maximum prime in diagonals excludes one and finds 13" "Practice/MaximumPrimeInDiagMatrix.cs" $'Enter number of row/column :[8, 7, 4]\n[12, 7, 13, 8, 7, 4]\n[7, 13, 7]\nThe maximum prime : 13' <<'INPUT'
3
12 4 8
5 7 6
4 8 13
INPUT


run_case "Perfect number six" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
6
INPUT

run_case "Zero is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
0
INPUT

run_case "Negative odd number reverses with its sign" "Practice/Odd_Reverse.cs" "The reverse of the number : -321" <<'INPUT'
-123
INPUT

run_case "Even number is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
234
INPUT

run_case "Repeated digit sum handles negative values" "Practice/RepeatedSum_Digit.cs" "6" <<'INPUT'
-195
INPUT

run_case "Number extraction reads the supplied input string" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Divisibility by three handles negative input" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Even digit sum ignores a leading minus sign" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 12" <<'INPUT'
-123456
INPUT

run_case "Prime digit count ignores a negative sign" "Practice/CountPrime.cs" "3" <<'INPUT'
-257
INPUT

run_case "Sum of first 100000 natural numbers uses wide arithmetic" "Practice/Sum_Upto_n.cs" "5000050000" <<'INPUT'
100000
INPUT

run_case "Sum of natural numbers for a non-positive limit is zero" "Practice/Sum_Upto_n.cs" "0" <<'INPUT'
-5
INPUT


run_case "Perfect number 28" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
28
INPUT

run_case "Non-perfect number 12" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
12
INPUT

run_case "One is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
1
INPUT

run_case "Reverse odd positive integer" "Practice/Odd_Reverse.cs" "The reverse of the number : 531" <<'INPUT'
135
INPUT

run_case "Even integer is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
246
INPUT

run_case "Repeated digit sum" "Practice/RepeatedSum_Digit.cs" "2" <<'INPUT'
9875
INPUT

run_case "Repeated digit sum supports long minimum value" "Practice/RepeatedSum_Digit.cs" "8" <<'INPUT'
-9223372036854775808
INPUT

run_case "Sum contiguous numbers in mixed text" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Sum of digits divisible by three for a negative integer" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Count prime digits" "Practice/CountPrime.cs" "4" <<'INPUT'
a235789
INPUT

run_case "Maximum ASCII character" "Practice/MaximumAscii.cs" "t" <<'INPUT'
Arijit
INPUT

run_case "Maximum ASCII handles empty input" "Practice/MaximumAscii.cs" "NA" <<'INPUT'
INPUT

run_case "Smallest character" "Practice/Smallest_Character.cs" "a" <<'INPUT'
arijit
INPUT

run_case "Smallest character handles empty input" "Practice/Smallest_Character.cs" "NA" <<'INPUT'
INPUT

run_case "Find first index of character" "Practice/IndexNumber_Calculate.cs" "1" <<'INPUT'
Carrot
a
INPUT

run_case "Missing character index returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot
z
INPUT

run_case "Empty character index input returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot

INPUT

run_case "Character occurrence count" "Practice/charCount.cs" "2" <<'INPUT'
Priyanka
a
INPUT

run_case "Missing character occurrence returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka
z
INPUT

run_case "Empty character count target returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka

INPUT

run_case "Sum even integers including negatives" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [10, 15, 20, 25]\nSum of even numbers in the array: 30' <<'INPUT'
4
10 15 20 25
INPUT

run_case "Negative even integer array sum" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [-4, -3, 2]\nSum of even numbers in the array: -2' <<'INPUT'
3
-4 -3 2
INPUT

run_case "Sum up to ten" "Practice/Sum_Upto_n.cs" "55" <<'INPUT'
10
INPUT

run_case "Sum with a large supported input uses a wide accumulator" "Practice/Sum_Upto_n.cs" "2000001000000" <<'INPUT'
2000000
INPUT

run_case "First non-repeated character" "Practice/First_NonRepeated_Char.cs" "n" <<'INPUT'
minimum
INPUT

run_case "No non-repeated character prints empty output" "Practice/First_NonRepeated_Char.cs" "" <<'INPUT'
aabb
INPUT

run_case "Prefix before first repeated character" "Practice/First_Longest_Nonrepeated_Substring.cs" "Arij" <<'INPUT'
Arijit
INPUT

run_case "Unique input remains unchanged" "Practice/First_Longest_Nonrepeated_Substring.cs" "abc" <<'INPUT'
abc
INPUT


run_case "Characters at zero-based odd indexes" "Practice/Character_odd_place.cs" "rjt" <<'INPUT'
Arijit
INPUT

run_case "Words with consecutive vowels" "Practice/Consecutive2vowels.cs" "2" <<'INPUT'
I enjoy eating spaghetti and meatballs for dinner
INPUT

run_case "Consonants at one-based odd positions" "Practice/Consonent_OddPosition.cs" "hs" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Count vowels consonants and digits" "Practice/CountVowel.cs" $'Vowel : 3\nConsonant : 7\nNumber : 3' <<'INPUT'
Hello World 123!
INPUT

run_case "Count lowercase letters" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt
INPUT

run_case "Lowercase count ignores uppercase and punctuation" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt-123!
INPUT

run_case "Count words with repeated spaces and tabs" "Practice/Count_Word.cs" "Number of word : 4" <<'INPUT'
Kalyani  Government	Engineering College
INPUT

run_case "Fibonacci numbers up to twenty" "Practice/Fibonacci.cs" "0 1 1 2 3 5 8 13" <<'INPUT'
20
INPUT

run_case "Fibonacci includes zero limit" "Practice/Fibonacci.cs" "0" <<'INPUT'
0
INPUT

run_case "Find word count ignores punctuation but remains case sensitive" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 2" <<'INPUT'
Home, Sweet Home! home.
Home
INPUT

run_case "Find word count does not match different casing" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 0" <<'INPUT'
Home, Sweet Home! home.
HOME
INPUT

run_case "Split sentence into non-empty words" "Practice/IPA_practice1.cs" $'Kalyani\nGovt\nEng\nCollege' <<'INPUT'
Kalyani   Govt Eng College
INPUT

run_case "Find largest word" "Practice/LargestWord.cs" "The largest string is: funny" <<'INPUT'
He is so funny boy
INPUT

run_case "Find majority element" "Practice/Majority.cs" "The element : 2" <<'INPUT'
7
1 2 3 2 2 2 5
INPUT

run_case "No majority element" "Practice/Majority.cs" "There are no elements" <<'INPUT'
4
1 2 3 4
INPUT

run_case "Character frequencies preserve first appearance order" "Practice/Occurance.cs" $'b: 1\na: 3\nn: 2' <<'INPUT'
banana
INPUT

run_case "Character frequencies ignore whitespace" "Practice/Occurance.cs" $'a: 2\nb: 1' <<'INPUT'
a  b a
INPUT

run_case "Palindrome string" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
pop
INPUT

run_case "Palindrome check is case sensitive" "Practice/Palindrome.cs" "None" <<'INPUT'
Papa
INPUT

run_case "Empty string is a palindrome" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
INPUT

run_case "Positive perfect square" "Practice/PerfectSquareOrNot.cs" "Perfect Square" <<'INPUT'
49
INPUT

run_case "Negative number is not a perfect square" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
-4
INPUT

run_case "Large non-square integer" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
2147483647
INPUT


run_case "Remove consecutive duplicate characters" "Practice/Remove2ConsecutiveLetter.cs" "abcdef" <<'INPUT'
abbcddeff
INPUT

run_case "Remove all occurrences of a character" "Practice/RemoveLetter.cs" "Arjt" <<'INPUT'
Arijit
i
INPUT

run_case "Remove letter with empty target leaves input unchanged" "Practice/RemoveLetter.cs" "Arijit" <<'INPUT'
Arijit

INPUT

run_case "Remove duplicate characters preserving first appearance" "Practice/Remove_Duplicate.cs" "New string removing Duplicates : Arijt Ghos" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Remove vowels from a sentence" "Practice/Remove_Vowel.cs" "rjt Ghsh" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Decode single digit repetition counts" "Practice/RepeatedNumber.cs" "aabbbc" <<'INPUT'
a2b3c1
INPUT

run_case "Decode multi-digit repetition counts" "Practice/RepeatedNumber.cs" "aaaaaaaaaaaab" <<'INPUT'
a12b1
INPUT

run_case "Reverse a string" "Practice/ReverseString.cs" "tijirA" <<'INPUT'
Arijit
INPUT

run_case "Group employees by city preserving city order" "Practice/Set_Employees_By_Location.cs" $'Number of Employee: 1> Enter name: Enter city: 2> Enter name: Enter city: 3> Enter name: Enter city: Kolkata: A,C\nBengaluru: B' <<'INPUT'
3
A
Kolkata
B
Bengaluru
C
Kolkata
INPUT

run_case "Sort books by ascending price and preserve equal-price order" "Practice/SortBookByPrice.cs" $'2 B AuthorB 10.0\n3 C AuthorC 20.0\n4 D AuthorD 20.0\n1 A AuthorA 30.0' <<'INPUT'
1
A
AuthorA
30
2
B
AuthorB
10
3
C
AuthorC
20
4
D
AuthorD
20
INPUT


run_case "Parse ISBN-13 groups using the supplied sample" "Practice/Split.cs" $'Enter ISBN: \nGSI Prefix: 978\nGroup Identifier: 0\nPublisher Code: 13\nItem Number: 110362\nCheck Digit: 8' <<'INPUT'
978-0-13-110362-8
INPUT

run_case "Reject malformed ISBN group layout" "Practice/Split.cs" $'Enter ISBN: \nInvalid ISBN' <<'INPUT'
978-0-13-110362-88
INPUT

run_case "Sum even values from five integers on separate lines" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10
5
20
8
13
INPUT

run_case "Sum even values accepts one-line input" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10 5 20 8 13
INPUT

run_case "Sum prime digits and ignore a leading minus sign" "Practice/Sum_Prime_Digits.cs" "Sum of the prime digits: 17" <<'INPUT'
-2345678910
INPUT

run_case "No prime digits returns message" "Practice/Sum_Prime_Digits.cs" "No prime digits found" <<'INPUT'
18049
INPUT

run_case "Unique characters preserve first appearance in lowercase" "Practice/UniqueCharacters.cs" "xperinc" <<'INPUT'
xperience
INPUT

run_case "Average values between two present limits" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
1
4
INPUT

run_case "Average limits work when supplied in reverse order" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
4
1
INPUT

run_case "Average with adjacent limits reports no interior elements" "Practice/avg.cs" "No elements between limits" <<'INPUT'
3
1 2 3
1
2
INPUT

run_case "Even digit count threshold is true" "Practice/evencheck.cs" "True" <<'INPUT'
2468
INPUT

run_case "Even digit count below threshold is false" "Practice/evencheck.cs" "False" <<'INPUT'
12345
INPUT

run_case "Even digit count handles negative numbers" "Practice/evencheck.cs" "True" <<'INPUT'
-246
INPUT

run_case "Even digit count rejects non-numeric characters" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
24a6
INPUT

run_case "Even digit count rejects a misplaced sign" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
1-2
INPUT

run_case "Even digit count rejects a sign without digits" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
+
INPUT

run_case "Count star and hash difference" "Practice/practice2.cs" "1" <<'INPUT'
***##
INPUT

run_case "Multiplication table through requested limit" "Practice/table.cs" $'3 x 1 = 3\n3 x 2 = 6\n3 x 3 = 9\n3 x 4 = 12\n3 x 5 = 15' <<'INPUT'
3 5
INPUT

run_case "Footwear count and second-highest brand price" "Practice/test.cs" $'4\n200' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Nike
INPUT

run_case "Footwear brand missing is handled" "Practice/test.cs" $'4\nBrand not available' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Puma
INPUT

run_case "Sort three names in dictionary order" "Practice/SortingName.cs" $'Arijit\nArnab\nMinaz' <<'INPUT'
Arijit
Minaz
Arnab
INPUT

run_case "Count spaces and non-space characters" "Practice/Space_Count.cs" $'Number of space : 3\nNumber of character : 14' <<'INPUT'
Arijit is bad boy
INPUT

run_case "Convert a string into a character array" "Practice/StringToArray.cs" "[A, r, i, j, i, t]" <<'INPUT'
Arijit
INPUT

run_case "Sum even digits in a number string" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 20" <<'INPUT'
1234567890
INPUT

echo "========================================"
echo "Practice regression summary: $PASS_COUNT passed, $FAIL_COUNT failed"
if [[ "$FAIL_COUNT" -gt 0 ]]; then
    exit 1
fi
3#C\n4#D\n2' <<'INPUT'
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
100
3
C
35
M
200
4
D
30
F
200
30
INPUT

run_case "Second-lowest salary returns null for one employee" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\n1' <<'INPUT'
1
1
A
25
M
100
25
INPUT

run_case "Second-lowest salary returns null for an empty employee list" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\nNo employee found for the given age' <<'INPUT'
0
25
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


run_case "Missing numbers are found even when input is unsorted" "Practice/Missing.cs" "3 5 6 7 10 13" <<'INPUT'
14 1 4 2 8 9 11 12
INPUT

repeat_input="Hello@123World456"
repeat_expected="The array conversion: [Hello, @, 123, World, 456]"
repeat_expected+=$'\n'
for ((i = 0; i < 8; i++)); do
    repeat_expected+="$repeat_input"
done
run_case "Repeat count uses one-based numeric-token positions" "Practice/RepeatString.cs" "$repeat_expected" <<'INPUT'
Hello@123World456
INPUT

run_case "RepeatString preserves whitespace as a punctuation token" "Practice/RepeatString.cs" $'The array conversion: [A,   , 12,  , B]\nA  12 BA  12 BA  12 B' <<'INPUT'
A  12 B
INPUT

run_case "Vehicle wheel calculation valid case" "Practice/practice1.cs" $'Value of V :Value of W :FW = 5\nTW = 5' <<'INPUT'
10
30
INPUT

run_case "Vehicle wheel calculation rejects impossible wheel count" "Practice/practice1.cs" "Value of V :Value of W :Invalid input" <<'INPUT'
1
100
INPUT

run_case "Cruise guest count calculates maximum occupancy" "Practice/practice3.cs" $'Enter number of time : Entry 1:Entry 2:Entry 3:Leave 1:Leave 2:Leave 3:7 4 9 \nMaximum number of guests on cruise at an instance : 9' <<'INPUT'
3
10
5
7
3
8
2
INPUT

run_case "Cruise guest count rejects zero time points" "Practice/practice3.cs" "Enter number of time : Invalid input" <<'INPUT'
0
INPUT

run_case "Company handles zero employees without indexing an empty array" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nAverage salary: 0.0\nMax salary: 0.0\nEmployees with designation: ' <<'INPUT'
Acme
0
Manager
INPUT

run_case "Company sample calculates averages and filters designation case-insensitively" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nEmployee 1:\nEnter id: Enter name: Enter designation: Enter salary: Employee 2:\nEnter id: Enter name: Enter designation: Enter salary: Employee 3:\nEnter id: Enter name: Enter designation: Enter salary: Average salary: 4500.0\nMax salary: 5000.0\nEmployees with designation: ID: 102, Name: Jane Doe, Designation: Engineer, Salary: 4000.0\nID: 103, Name: Bob Johnson, Designation: Engineer, Salary: 4500.0' <<'INPUT'
ABC Company
3
101
John Smith
Manager
5000
102
Jane Doe
Engineer
4000
103
Bob Johnson
Engineer
4500
eNgInEeR
INPUT

run_case "Uppercase word search handles repeated spaces" "Practice/Find_UpperCase.cs" $'The words starts with capital letter: \nThe\nBrown\nFox' <<'INPUT'
The  quick Brown   Fox jumps over the lazy dog
INPUT

run_case "First and last letter check handles repeated spaces" "Practice/Same_1st_2nd_Letter.cs" "2" <<'INPUT'
Anna  asked about  Ginseng recipe
INPUT

run_case "Last character extraction handles leading and trailing spaces" "Practice/LastChar.cs" "itge" <<'INPUT'
  Kalyani Government Engineering College  
INPUT

run_case "Palindrome word search ignores repeated whitespace" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nnitin\nI\nmalayalam\nThe number of palindrom words: 3' <<'INPUT'
My  name is nitin and I can speak malayalam
INPUT

run_case "Palindrome word search reports no-match message" "Practice/Palindrome_in_String.cs" $'Enter a string: \nNo such palindrom words' <<'INPUT'
This is not one
INPUT

run_case "Palindrome word search preserves case and punctuation" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nlevel\nThe number of palindrom words: 1' <<'INPUT'
Madam madam, level
INPUT

run_case "Player with zero runs is still a valid match" "Practice/PlayerIPA.cs" $'0\n4\n2' <<'INPUT'
1
A
0
Batsman
Test
2
B
10
Batsman
ODI
3
C
5
Bowler
Test
4
D
20
Batsman
ODI
Batsman
ODI
INPUT

run_case "Player search preserves original no-match message" "Practice/PlayerIPA.cs" $'No such player\nNo Player with given match Type' <<'INPUT'
1
A
10
Batsman
Test
2
B
20
Bowler
ODI
3
C
30
Batsman
Test
4
D
40
Bowler
ODI
Keeper
T20
INPUT

run_case "Maximum prime in diagonals excludes one and finds 13" "Practice/MaximumPrimeInDiagMatrix.cs" $'Enter number of row/column :[8, 7, 4]\n[12, 7, 13, 8, 7, 4]\n[7, 13, 7]\nThe maximum prime : 13' <<'INPUT'
3
12 4 8
5 7 6
4 8 13
INPUT


run_case "Perfect number six" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
6
INPUT

run_case "Zero is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
0
INPUT

run_case "Negative odd number reverses with its sign" "Practice/Odd_Reverse.cs" "The reverse of the number : -321" <<'INPUT'
-123
INPUT

run_case "Even number is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
234
INPUT

run_case "Repeated digit sum handles negative values" "Practice/RepeatedSum_Digit.cs" "6" <<'INPUT'
-195
INPUT

run_case "Number extraction reads the supplied input string" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Divisibility by three handles negative input" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Even digit sum ignores a leading minus sign" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 12" <<'INPUT'
-123456
INPUT

run_case "Prime digit count ignores a negative sign" "Practice/CountPrime.cs" "3" <<'INPUT'
-257
INPUT

run_case "Sum of first 100000 natural numbers uses wide arithmetic" "Practice/Sum_Upto_n.cs" "5000050000" <<'INPUT'
100000
INPUT

run_case "Sum of natural numbers for a non-positive limit is zero" "Practice/Sum_Upto_n.cs" "0" <<'INPUT'
-5
INPUT


run_case "Perfect number 28" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
28
INPUT

run_case "Non-perfect number 12" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
12
INPUT

run_case "One is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
1
INPUT

run_case "Reverse odd positive integer" "Practice/Odd_Reverse.cs" "The reverse of the number : 531" <<'INPUT'
135
INPUT

run_case "Even integer is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
246
INPUT

run_case "Repeated digit sum" "Practice/RepeatedSum_Digit.cs" "2" <<'INPUT'
9875
INPUT

run_case "Repeated digit sum supports long minimum value" "Practice/RepeatedSum_Digit.cs" "8" <<'INPUT'
-9223372036854775808
INPUT

run_case "Sum contiguous numbers in mixed text" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Sum of digits divisible by three for a negative integer" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Count prime digits" "Practice/CountPrime.cs" "4" <<'INPUT'
a235789
INPUT

run_case "Maximum ASCII character" "Practice/MaximumAscii.cs" "t" <<'INPUT'
Arijit
INPUT

run_case "Maximum ASCII handles empty input" "Practice/MaximumAscii.cs" "NA" <<'INPUT'
INPUT

run_case "Smallest character" "Practice/Smallest_Character.cs" "a" <<'INPUT'
arijit
INPUT

run_case "Smallest character handles empty input" "Practice/Smallest_Character.cs" "NA" <<'INPUT'
INPUT

run_case "Find first index of character" "Practice/IndexNumber_Calculate.cs" "1" <<'INPUT'
Carrot
a
INPUT

run_case "Missing character index returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot
z
INPUT

run_case "Empty character index input returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot

INPUT

run_case "Character occurrence count" "Practice/charCount.cs" "2" <<'INPUT'
Priyanka
a
INPUT

run_case "Missing character occurrence returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka
z
INPUT

run_case "Empty character count target returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka

INPUT

run_case "Sum even integers including negatives" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [10, 15, 20, 25]\nSum of even numbers in the array: 30' <<'INPUT'
4
10 15 20 25
INPUT

run_case "Negative even integer array sum" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [-4, -3, 2]\nSum of even numbers in the array: -2' <<'INPUT'
3
-4 -3 2
INPUT

run_case "Sum up to ten" "Practice/Sum_Upto_n.cs" "55" <<'INPUT'
10
INPUT

run_case "Sum with a large supported input uses a wide accumulator" "Practice/Sum_Upto_n.cs" "2000001000000" <<'INPUT'
2000000
INPUT

run_case "First non-repeated character" "Practice/First_NonRepeated_Char.cs" "n" <<'INPUT'
minimum
INPUT

run_case "No non-repeated character prints empty output" "Practice/First_NonRepeated_Char.cs" "" <<'INPUT'
aabb
INPUT

run_case "Prefix before first repeated character" "Practice/First_Longest_Nonrepeated_Substring.cs" "Arij" <<'INPUT'
Arijit
INPUT

run_case "Unique input remains unchanged" "Practice/First_Longest_Nonrepeated_Substring.cs" "abc" <<'INPUT'
abc
INPUT


run_case "Characters at zero-based odd indexes" "Practice/Character_odd_place.cs" "rjt" <<'INPUT'
Arijit
INPUT

run_case "Words with consecutive vowels" "Practice/Consecutive2vowels.cs" "2" <<'INPUT'
I enjoy eating spaghetti and meatballs for dinner
INPUT

run_case "Consonants at one-based odd positions" "Practice/Consonent_OddPosition.cs" "hs" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Count vowels consonants and digits" "Practice/CountVowel.cs" $'Vowel : 3\nConsonant : 7\nNumber : 3' <<'INPUT'
Hello World 123!
INPUT

run_case "Count lowercase letters" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt
INPUT

run_case "Lowercase count ignores uppercase and punctuation" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt-123!
INPUT

run_case "Count words with repeated spaces and tabs" "Practice/Count_Word.cs" "Number of word : 4" <<'INPUT'
Kalyani  Government	Engineering College
INPUT

run_case "Fibonacci numbers up to twenty" "Practice/Fibonacci.cs" "0 1 1 2 3 5 8 13" <<'INPUT'
20
INPUT

run_case "Fibonacci includes zero limit" "Practice/Fibonacci.cs" "0" <<'INPUT'
0
INPUT

run_case "Find word count ignores punctuation but remains case sensitive" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 2" <<'INPUT'
Home, Sweet Home! home.
Home
INPUT

run_case "Find word count does not match different casing" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 0" <<'INPUT'
Home, Sweet Home! home.
HOME
INPUT

run_case "Split sentence into non-empty words" "Practice/IPA_practice1.cs" $'Kalyani\nGovt\nEng\nCollege' <<'INPUT'
Kalyani   Govt Eng College
INPUT

run_case "Find largest word" "Practice/LargestWord.cs" "The largest string is: funny" <<'INPUT'
He is so funny boy
INPUT

run_case "Find majority element" "Practice/Majority.cs" "The element : 2" <<'INPUT'
7
1 2 3 2 2 2 5
INPUT

run_case "No majority element" "Practice/Majority.cs" "There are no elements" <<'INPUT'
4
1 2 3 4
INPUT

run_case "Character frequencies preserve first appearance order" "Practice/Occurance.cs" $'b: 1\na: 3\nn: 2' <<'INPUT'
banana
INPUT

run_case "Character frequencies ignore whitespace" "Practice/Occurance.cs" $'a: 2\nb: 1' <<'INPUT'
a  b a
INPUT

run_case "Palindrome string" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
pop
INPUT

run_case "Palindrome check is case sensitive" "Practice/Palindrome.cs" "None" <<'INPUT'
Papa
INPUT

run_case "Empty string is a palindrome" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
INPUT

run_case "Positive perfect square" "Practice/PerfectSquareOrNot.cs" "Perfect Square" <<'INPUT'
49
INPUT

run_case "Negative number is not a perfect square" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
-4
INPUT

run_case "Large non-square integer" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
2147483647
INPUT


run_case "Remove consecutive duplicate characters" "Practice/Remove2ConsecutiveLetter.cs" "abcdef" <<'INPUT'
abbcddeff
INPUT

run_case "Remove all occurrences of a character" "Practice/RemoveLetter.cs" "Arjt" <<'INPUT'
Arijit
i
INPUT

run_case "Remove letter with empty target leaves input unchanged" "Practice/RemoveLetter.cs" "Arijit" <<'INPUT'
Arijit

INPUT

run_case "Remove duplicate characters preserving first appearance" "Practice/Remove_Duplicate.cs" "New string removing Duplicates : Arijt Ghos" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Remove vowels from a sentence" "Practice/Remove_Vowel.cs" "rjt Ghsh" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Decode single digit repetition counts" "Practice/RepeatedNumber.cs" "aabbbc" <<'INPUT'
a2b3c1
INPUT

run_case "Decode multi-digit repetition counts" "Practice/RepeatedNumber.cs" "aaaaaaaaaaaab" <<'INPUT'
a12b1
INPUT

run_case "Reverse a string" "Practice/ReverseString.cs" "tijirA" <<'INPUT'
Arijit
INPUT

run_case "Group employees by city preserving city order" "Practice/Set_Employees_By_Location.cs" $'Number of Employee: 1> Enter name: Enter city: 2> Enter name: Enter city: 3> Enter name: Enter city: Kolkata: A,C\nBengaluru: B' <<'INPUT'
3
A
Kolkata
B
Bengaluru
C
Kolkata
INPUT

run_case "Sort books by ascending price and preserve equal-price order" "Practice/SortBookByPrice.cs" $'2 B AuthorB 10.0\n3 C AuthorC 20.0\n4 D AuthorD 20.0\n1 A AuthorA 30.0' <<'INPUT'
1
A
AuthorA
30
2
B
AuthorB
10
3
C
AuthorC
20
4
D
AuthorD
20
INPUT


run_case "Parse ISBN-13 groups using the supplied sample" "Practice/Split.cs" $'Enter ISBN: \nGSI Prefix: 978\nGroup Identifier: 0\nPublisher Code: 13\nItem Number: 110362\nCheck Digit: 8' <<'INPUT'
978-0-13-110362-8
INPUT

run_case "Reject malformed ISBN group layout" "Practice/Split.cs" $'Enter ISBN: \nInvalid ISBN' <<'INPUT'
978-0-13-110362-88
INPUT

run_case "Sum even values from five integers on separate lines" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10
5
20
8
13
INPUT

run_case "Sum even values accepts one-line input" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10 5 20 8 13
INPUT

run_case "Sum prime digits and ignore a leading minus sign" "Practice/Sum_Prime_Digits.cs" "Sum of the prime digits: 17" <<'INPUT'
-2345678910
INPUT

run_case "No prime digits returns message" "Practice/Sum_Prime_Digits.cs" "No prime digits found" <<'INPUT'
18049
INPUT

run_case "Unique characters preserve first appearance in lowercase" "Practice/UniqueCharacters.cs" "xperinc" <<'INPUT'
xperience
INPUT

run_case "Average values between two present limits" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
1
4
INPUT

run_case "Average limits work when supplied in reverse order" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
4
1
INPUT

run_case "Average with adjacent limits reports no interior elements" "Practice/avg.cs" "No elements between limits" <<'INPUT'
3
1 2 3
1
2
INPUT

run_case "Even digit count threshold is true" "Practice/evencheck.cs" "True" <<'INPUT'
2468
INPUT

run_case "Even digit count below threshold is false" "Practice/evencheck.cs" "False" <<'INPUT'
12345
INPUT

run_case "Even digit count handles negative numbers" "Practice/evencheck.cs" "True" <<'INPUT'
-246
INPUT

run_case "Even digit count rejects non-numeric characters" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
24a6
INPUT

run_case "Even digit count rejects a misplaced sign" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
1-2
INPUT

run_case "Even digit count rejects a sign without digits" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
+
INPUT

run_case "Count star and hash difference" "Practice/practice2.cs" "1" <<'INPUT'
***##
INPUT

run_case "Multiplication table through requested limit" "Practice/table.cs" $'3 x 1 = 3\n3 x 2 = 6\n3 x 3 = 9\n3 x 4 = 12\n3 x 5 = 15' <<'INPUT'
3 5
INPUT

run_case "Footwear count and second-highest brand price" "Practice/test.cs" $'4\n200' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Nike
INPUT

run_case "Footwear brand missing is handled" "Practice/test.cs" $'4\nBrand not available' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Puma
INPUT

run_case "Sort three names in dictionary order" "Practice/SortingName.cs" $'Arijit\nArnab\nMinaz' <<'INPUT'
Arijit
Minaz
Arnab
INPUT

run_case "Count spaces and non-space characters" "Practice/Space_Count.cs" $'Number of space : 3\nNumber of character : 14' <<'INPUT'
Arijit is bad boy
INPUT

run_case "Convert a string into a character array" "Practice/StringToArray.cs" "[A, r, i, j, i, t]" <<'INPUT'
Arijit
INPUT

run_case "Sum even digits in a number string" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 20" <<'INPUT'
1234567890
INPUT

echo "========================================"
echo "Practice regression summary: $PASS_COUNT passed, $FAIL_COUNT failed"
if [[ "$FAIL_COUNT" -gt 0 ]]; then
    exit 1
fi
2#B\n3#C\n2' <<'INPUT'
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

run_case "Second-lowest distinct salary skips duplicate minimum values" "Practice/2nd_Lowest_Salary/Solution.cs" $'3#C\n2' <<'INPUT'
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
100
3
C
35
M
200
4
D
30
F
200
30
INPUT

run_case "Second-lowest salary returns null for one employee" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\n1' <<'INPUT'
1
1
A
25
M
100
25
INPUT

run_case "Second-lowest salary returns null for an empty employee list" "Practice/2nd_Lowest_Salary/Solution.cs" $'Null\nNo employee found for the given age' <<'INPUT'
0
25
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


run_case "Missing numbers are found even when input is unsorted" "Practice/Missing.cs" "3 5 6 7 10 13" <<'INPUT'
14 1 4 2 8 9 11 12
INPUT

repeat_input="Hello@123World456"
repeat_expected="The array conversion: [Hello, @, 123, World, 456]"
repeat_expected+=$'\n'
for ((i = 0; i < 8; i++)); do
    repeat_expected+="$repeat_input"
done
run_case "Repeat count uses one-based numeric-token positions" "Practice/RepeatString.cs" "$repeat_expected" <<'INPUT'
Hello@123World456
INPUT

run_case "RepeatString preserves whitespace as a punctuation token" "Practice/RepeatString.cs" $'The array conversion: [A,   , 12,  , B]\nA  12 BA  12 BA  12 B' <<'INPUT'
A  12 B
INPUT

run_case "Vehicle wheel calculation valid case" "Practice/practice1.cs" $'Value of V :Value of W :FW = 5\nTW = 5' <<'INPUT'
10
30
INPUT

run_case "Vehicle wheel calculation rejects impossible wheel count" "Practice/practice1.cs" "Value of V :Value of W :Invalid input" <<'INPUT'
1
100
INPUT

run_case "Cruise guest count calculates maximum occupancy" "Practice/practice3.cs" $'Enter number of time : Entry 1:Entry 2:Entry 3:Leave 1:Leave 2:Leave 3:7 4 9 \nMaximum number of guests on cruise at an instance : 9' <<'INPUT'
3
10
5
7
3
8
2
INPUT

run_case "Cruise guest count rejects zero time points" "Practice/practice3.cs" "Enter number of time : Invalid input" <<'INPUT'
0
INPUT

run_case "Company handles zero employees without indexing an empty array" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nAverage salary: 0.0\nMax salary: 0.0\nEmployees with designation: ' <<'INPUT'
Acme
0
Manager
INPUT

run_case "Company sample calculates averages and filters designation case-insensitively" "Practice/Company_Employee/Answer.cs" $'Enter company name: Enter number of employees: Enter employee details: \nEmployee 1:\nEnter id: Enter name: Enter designation: Enter salary: Employee 2:\nEnter id: Enter name: Enter designation: Enter salary: Employee 3:\nEnter id: Enter name: Enter designation: Enter salary: Average salary: 4500.0\nMax salary: 5000.0\nEmployees with designation: ID: 102, Name: Jane Doe, Designation: Engineer, Salary: 4000.0\nID: 103, Name: Bob Johnson, Designation: Engineer, Salary: 4500.0' <<'INPUT'
ABC Company
3
101
John Smith
Manager
5000
102
Jane Doe
Engineer
4000
103
Bob Johnson
Engineer
4500
eNgInEeR
INPUT

run_case "Uppercase word search handles repeated spaces" "Practice/Find_UpperCase.cs" $'The words starts with capital letter: \nThe\nBrown\nFox' <<'INPUT'
The  quick Brown   Fox jumps over the lazy dog
INPUT

run_case "First and last letter check handles repeated spaces" "Practice/Same_1st_2nd_Letter.cs" "2" <<'INPUT'
Anna  asked about  Ginseng recipe
INPUT

run_case "Last character extraction handles leading and trailing spaces" "Practice/LastChar.cs" "itge" <<'INPUT'
  Kalyani Government Engineering College  
INPUT

run_case "Palindrome word search ignores repeated whitespace" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nnitin\nI\nmalayalam\nThe number of palindrom words: 3' <<'INPUT'
My  name is nitin and I can speak malayalam
INPUT

run_case "Palindrome word search reports no-match message" "Practice/Palindrome_in_String.cs" $'Enter a string: \nNo such palindrom words' <<'INPUT'
This is not one
INPUT

run_case "Palindrome word search preserves case and punctuation" "Practice/Palindrome_in_String.cs" $'Enter a string: \nThe palindroms are :\nlevel\nThe number of palindrom words: 1' <<'INPUT'
Madam madam, level
INPUT

run_case "Player with zero runs is still a valid match" "Practice/PlayerIPA.cs" $'0\n4\n2' <<'INPUT'
1
A
0
Batsman
Test
2
B
10
Batsman
ODI
3
C
5
Bowler
Test
4
D
20
Batsman
ODI
Batsman
ODI
INPUT

run_case "Player search preserves original no-match message" "Practice/PlayerIPA.cs" $'No such player\nNo Player with given match Type' <<'INPUT'
1
A
10
Batsman
Test
2
B
20
Bowler
ODI
3
C
30
Batsman
Test
4
D
40
Bowler
ODI
Keeper
T20
INPUT

run_case "Maximum prime in diagonals excludes one and finds 13" "Practice/MaximumPrimeInDiagMatrix.cs" $'Enter number of row/column :[8, 7, 4]\n[12, 7, 13, 8, 7, 4]\n[7, 13, 7]\nThe maximum prime : 13' <<'INPUT'
3
12 4 8
5 7 6
4 8 13
INPUT


run_case "Perfect number six" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
6
INPUT

run_case "Zero is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
0
INPUT

run_case "Negative odd number reverses with its sign" "Practice/Odd_Reverse.cs" "The reverse of the number : -321" <<'INPUT'
-123
INPUT

run_case "Even number is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
234
INPUT

run_case "Repeated digit sum handles negative values" "Practice/RepeatedSum_Digit.cs" "6" <<'INPUT'
-195
INPUT

run_case "Number extraction reads the supplied input string" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Divisibility by three handles negative input" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Even digit sum ignores a leading minus sign" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 12" <<'INPUT'
-123456
INPUT

run_case "Prime digit count ignores a negative sign" "Practice/CountPrime.cs" "3" <<'INPUT'
-257
INPUT

run_case "Sum of first 100000 natural numbers uses wide arithmetic" "Practice/Sum_Upto_n.cs" "5000050000" <<'INPUT'
100000
INPUT

run_case "Sum of natural numbers for a non-positive limit is zero" "Practice/Sum_Upto_n.cs" "0" <<'INPUT'
-5
INPUT


run_case "Perfect number 28" "Practice/PerfectNumber.cs" "Perfect Number" <<'INPUT'
28
INPUT

run_case "Non-perfect number 12" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
12
INPUT

run_case "One is not a perfect number" "Practice/PerfectNumber.cs" "Not Perfect Number" <<'INPUT'
1
INPUT

run_case "Reverse odd positive integer" "Practice/Odd_Reverse.cs" "The reverse of the number : 531" <<'INPUT'
135
INPUT

run_case "Even integer is not reversed" "Practice/Odd_Reverse.cs" "Can't reverse" <<'INPUT'
246
INPUT

run_case "Repeated digit sum" "Practice/RepeatedSum_Digit.cs" "2" <<'INPUT'
9875
INPUT

run_case "Repeated digit sum supports long minimum value" "Practice/RepeatedSum_Digit.cs" "8" <<'INPUT'
-9223372036854775808
INPUT

run_case "Sum contiguous numbers in mixed text" "Practice/SumOfNum.cs" "2131" <<'INPUT'
123Arijit1998Arijit10
INPUT

run_case "Sum of digits divisible by three for a negative integer" "Practice/IPA_practice2.cs" "True" <<'INPUT'
-123
INPUT

run_case "Count prime digits" "Practice/CountPrime.cs" "4" <<'INPUT'
a235789
INPUT

run_case "Maximum ASCII character" "Practice/MaximumAscii.cs" "t" <<'INPUT'
Arijit
INPUT

run_case "Maximum ASCII handles empty input" "Practice/MaximumAscii.cs" "NA" <<'INPUT'
INPUT

run_case "Smallest character" "Practice/Smallest_Character.cs" "a" <<'INPUT'
arijit
INPUT

run_case "Smallest character handles empty input" "Practice/Smallest_Character.cs" "NA" <<'INPUT'
INPUT

run_case "Find first index of character" "Practice/IndexNumber_Calculate.cs" "1" <<'INPUT'
Carrot
a
INPUT

run_case "Missing character index returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot
z
INPUT

run_case "Empty character index input returns NA" "Practice/IndexNumber_Calculate.cs" "NA" <<'INPUT'
Carrot

INPUT

run_case "Character occurrence count" "Practice/charCount.cs" "2" <<'INPUT'
Priyanka
a
INPUT

run_case "Missing character occurrence returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka
z
INPUT

run_case "Empty character count target returns NA" "Practice/charCount.cs" "NA" <<'INPUT'
Priyanka

INPUT

run_case "Sum even integers including negatives" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [10, 15, 20, 25]\nSum of even numbers in the array: 30' <<'INPUT'
4
10 15 20 25
INPUT

run_case "Negative even integer array sum" "Practice/Sum_EvenInteger.cs" $'Enter size of Array: Create an array:\nThe array is: [-4, -3, 2]\nSum of even numbers in the array: -2' <<'INPUT'
3
-4 -3 2
INPUT

run_case "Sum up to ten" "Practice/Sum_Upto_n.cs" "55" <<'INPUT'
10
INPUT

run_case "Sum with a large supported input uses a wide accumulator" "Practice/Sum_Upto_n.cs" "2000001000000" <<'INPUT'
2000000
INPUT

run_case "First non-repeated character" "Practice/First_NonRepeated_Char.cs" "n" <<'INPUT'
minimum
INPUT

run_case "No non-repeated character prints empty output" "Practice/First_NonRepeated_Char.cs" "" <<'INPUT'
aabb
INPUT

run_case "Prefix before first repeated character" "Practice/First_Longest_Nonrepeated_Substring.cs" "Arij" <<'INPUT'
Arijit
INPUT

run_case "Unique input remains unchanged" "Practice/First_Longest_Nonrepeated_Substring.cs" "abc" <<'INPUT'
abc
INPUT


run_case "Characters at zero-based odd indexes" "Practice/Character_odd_place.cs" "rjt" <<'INPUT'
Arijit
INPUT

run_case "Words with consecutive vowels" "Practice/Consecutive2vowels.cs" "2" <<'INPUT'
I enjoy eating spaghetti and meatballs for dinner
INPUT

run_case "Consonants at one-based odd positions" "Practice/Consonent_OddPosition.cs" "hs" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Count vowels consonants and digits" "Practice/CountVowel.cs" $'Vowel : 3\nConsonant : 7\nNumber : 3' <<'INPUT'
Hello World 123!
INPUT

run_case "Count lowercase letters" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt
INPUT

run_case "Lowercase count ignores uppercase and punctuation" "Practice/Count_LowerCase.cs" "3" <<'INPUT'
AriJIt-123!
INPUT

run_case "Count words with repeated spaces and tabs" "Practice/Count_Word.cs" "Number of word : 4" <<'INPUT'
Kalyani  Government	Engineering College
INPUT

run_case "Fibonacci numbers up to twenty" "Practice/Fibonacci.cs" "0 1 1 2 3 5 8 13" <<'INPUT'
20
INPUT

run_case "Fibonacci includes zero limit" "Practice/Fibonacci.cs" "0" <<'INPUT'
0
INPUT

run_case "Find word count ignores punctuation but remains case sensitive" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 2" <<'INPUT'
Home, Sweet Home! home.
Home
INPUT

run_case "Find word count does not match different casing" "Practice/Find_CountWord.cs" "Number of that word present in the Sentence : 0" <<'INPUT'
Home, Sweet Home! home.
HOME
INPUT

run_case "Split sentence into non-empty words" "Practice/IPA_practice1.cs" $'Kalyani\nGovt\nEng\nCollege' <<'INPUT'
Kalyani   Govt Eng College
INPUT

run_case "Find largest word" "Practice/LargestWord.cs" "The largest string is: funny" <<'INPUT'
He is so funny boy
INPUT

run_case "Find majority element" "Practice/Majority.cs" "The element : 2" <<'INPUT'
7
1 2 3 2 2 2 5
INPUT

run_case "No majority element" "Practice/Majority.cs" "There are no elements" <<'INPUT'
4
1 2 3 4
INPUT

run_case "Character frequencies preserve first appearance order" "Practice/Occurance.cs" $'b: 1\na: 3\nn: 2' <<'INPUT'
banana
INPUT

run_case "Character frequencies ignore whitespace" "Practice/Occurance.cs" $'a: 2\nb: 1' <<'INPUT'
a  b a
INPUT

run_case "Palindrome string" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
pop
INPUT

run_case "Palindrome check is case sensitive" "Practice/Palindrome.cs" "None" <<'INPUT'
Papa
INPUT

run_case "Empty string is a palindrome" "Practice/Palindrome.cs" "Palindrome" <<'INPUT'
INPUT

run_case "Positive perfect square" "Practice/PerfectSquareOrNot.cs" "Perfect Square" <<'INPUT'
49
INPUT

run_case "Negative number is not a perfect square" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
-4
INPUT

run_case "Large non-square integer" "Practice/PerfectSquareOrNot.cs" "Not a perfect square" <<'INPUT'
2147483647
INPUT


run_case "Remove consecutive duplicate characters" "Practice/Remove2ConsecutiveLetter.cs" "abcdef" <<'INPUT'
abbcddeff
INPUT

run_case "Remove all occurrences of a character" "Practice/RemoveLetter.cs" "Arjt" <<'INPUT'
Arijit
i
INPUT

run_case "Remove letter with empty target leaves input unchanged" "Practice/RemoveLetter.cs" "Arijit" <<'INPUT'
Arijit

INPUT

run_case "Remove duplicate characters preserving first appearance" "Practice/Remove_Duplicate.cs" "New string removing Duplicates : Arijt Ghos" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Remove vowels from a sentence" "Practice/Remove_Vowel.cs" "rjt Ghsh" <<'INPUT'
Arijit Ghosh
INPUT

run_case "Decode single digit repetition counts" "Practice/RepeatedNumber.cs" "aabbbc" <<'INPUT'
a2b3c1
INPUT

run_case "Decode multi-digit repetition counts" "Practice/RepeatedNumber.cs" "aaaaaaaaaaaab" <<'INPUT'
a12b1
INPUT

run_case "Reverse a string" "Practice/ReverseString.cs" "tijirA" <<'INPUT'
Arijit
INPUT

run_case "Group employees by city preserving city order" "Practice/Set_Employees_By_Location.cs" $'Number of Employee: 1> Enter name: Enter city: 2> Enter name: Enter city: 3> Enter name: Enter city: Kolkata: A,C\nBengaluru: B' <<'INPUT'
3
A
Kolkata
B
Bengaluru
C
Kolkata
INPUT

run_case "Sort books by ascending price and preserve equal-price order" "Practice/SortBookByPrice.cs" $'2 B AuthorB 10.0\n3 C AuthorC 20.0\n4 D AuthorD 20.0\n1 A AuthorA 30.0' <<'INPUT'
1
A
AuthorA
30
2
B
AuthorB
10
3
C
AuthorC
20
4
D
AuthorD
20
INPUT


run_case "Parse ISBN-13 groups using the supplied sample" "Practice/Split.cs" $'Enter ISBN: \nGSI Prefix: 978\nGroup Identifier: 0\nPublisher Code: 13\nItem Number: 110362\nCheck Digit: 8' <<'INPUT'
978-0-13-110362-8
INPUT

run_case "Reject malformed ISBN group layout" "Practice/Split.cs" $'Enter ISBN: \nInvalid ISBN' <<'INPUT'
978-0-13-110362-88
INPUT

run_case "Sum even values from five integers on separate lines" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10
5
20
8
13
INPUT

run_case "Sum even values accepts one-line input" "Practice/SumEven.cs" "Sum of even numbers: 38" <<'INPUT'
10 5 20 8 13
INPUT

run_case "Sum prime digits and ignore a leading minus sign" "Practice/Sum_Prime_Digits.cs" "Sum of the prime digits: 17" <<'INPUT'
-2345678910
INPUT

run_case "No prime digits returns message" "Practice/Sum_Prime_Digits.cs" "No prime digits found" <<'INPUT'
18049
INPUT

run_case "Unique characters preserve first appearance in lowercase" "Practice/UniqueCharacters.cs" "xperinc" <<'INPUT'
xperience
INPUT

run_case "Average values between two present limits" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
1
4
INPUT

run_case "Average limits work when supplied in reverse order" "Practice/avg.cs" "2" <<'INPUT'
5
1 2 3 4 5
4
1
INPUT

run_case "Average with adjacent limits reports no interior elements" "Practice/avg.cs" "No elements between limits" <<'INPUT'
3
1 2 3
1
2
INPUT

run_case "Even digit count threshold is true" "Practice/evencheck.cs" "True" <<'INPUT'
2468
INPUT

run_case "Even digit count below threshold is false" "Practice/evencheck.cs" "False" <<'INPUT'
12345
INPUT

run_case "Even digit count handles negative numbers" "Practice/evencheck.cs" "True" <<'INPUT'
-246
INPUT

run_case "Even digit count rejects non-numeric characters" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
24a6
INPUT

run_case "Even digit count rejects a misplaced sign" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
1-2
INPUT

run_case "Even digit count rejects a sign without digits" "Practice/evencheck.cs" "Invalid number" <<'INPUT'
+
INPUT

run_case "Count star and hash difference" "Practice/practice2.cs" "1" <<'INPUT'
***##
INPUT

run_case "Multiplication table through requested limit" "Practice/table.cs" $'3 x 1 = 3\n3 x 2 = 6\n3 x 3 = 9\n3 x 4 = 12\n3 x 5 = 15' <<'INPUT'
3 5
INPUT

run_case "Footwear count and second-highest brand price" "Practice/test.cs" $'4\n200' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Nike
INPUT

run_case "Footwear brand missing is handled" "Practice/test.cs" $'4\nBrand not available' <<'INPUT'
1
Nike
Running
100
2
Nike
Casual
300
3
Nike
Running
200
4
Adidas
Running
150
5
Nike
Running
200
Running
Puma
INPUT

run_case "Sort three names in dictionary order" "Practice/SortingName.cs" $'Arijit\nArnab\nMinaz' <<'INPUT'
Arijit
Minaz
Arnab
INPUT

run_case "Count spaces and non-space characters" "Practice/Space_Count.cs" $'Number of space : 3\nNumber of character : 14' <<'INPUT'
Arijit is bad boy
INPUT

run_case "Convert a string into a character array" "Practice/StringToArray.cs" "[A, r, i, j, i, t]" <<'INPUT'
Arijit
INPUT

run_case "Sum even digits in a number string" "Practice/SumOfEvenDigit.cs" "The sum of even digit : 20" <<'INPUT'
1234567890
INPUT

echo "========================================"
echo "Practice regression summary: $PASS_COUNT passed, $FAIL_COUNT failed"
if [[ "$FAIL_COUNT" -gt 0 ]]; then
    exit 1
fi
