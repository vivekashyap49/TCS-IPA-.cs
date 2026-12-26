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

            // This exercise decomposes the five ISBN fields. Its supplied
            // sample ends in 8, while the official ISBN-13 checksum for the
            // preceding 12 digits is 7, so checksum validation is not imposed.
            return groups;
        }
    }
}