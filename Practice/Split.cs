using System;
using System.Linq;

namespace Practice_Split
{
    public class Split
    {
        public static void Main(string[] args)
        {
            Console.WriteLine("Enter ISBN: ");
            string input = Console.ReadLine() ?? string.Empty;
            string[] groups = ExtractElement(input);

            if (groups == null)
            {
                Console.WriteLine("Invalid ISBN");
                return;
            }

            Console.WriteLine("GSI Prefix: " + groups[0]);
            Console.WriteLine("Group Identifier: " + groups[1]);
            Console.WriteLine("Publisher Code: " + groups[2]);
            Console.WriteLine("Item Number: " + groups[3]);
            Console.WriteLine("Check Digit: " + groups[4]);
        }

        public static string[] ExtractElement(string input)
        {
            if (string.IsNullOrWhiteSpace(input))
            {
                return null;
            }

            string[] groups = input.Trim().Split('-');

            if (groups.Length != 5 ||
                groups.Any(group =>
                    group.Length == 0 ||
                    group.Any(character => character < '0' || character > '9')))
            {
                return null;
            }

            string digits = string.Concat(groups);

            if (digits.Length != 13 ||
                (groups[0] != "978" && groups[0] != "979"))
            {
                return null;
            }

            int weightedSum = 0;

            for (int i = 0; i < 12; i++)
            {
                int digit = digits[i] - '0';
                weightedSum += digit * (i % 2 == 0 ? 1 : 3);
            }

            int expectedCheckDigit = (10 - weightedSum % 10) % 10;
            int actualCheckDigit = digits[12] - '0';

            return expectedCheckDigit == actualCheckDigit ? groups : null;
        }
    }
}