using System;
using System.Collections.Generic;
using System.Linq;

namespace Practice_Palindrome_in_String
{
    public class Palindrome_in_String
    {
        public static void Main(string[] args)
        {
            Console.WriteLine("Enter a string: ");
            string input = Console.ReadLine() ?? string.Empty;
            string[] palindromes = findPalindrome(input);

            if (palindromes == null)
            {
                Console.WriteLine("No such palindrom words");
                return;
            }

            Console.WriteLine("The palindroms are :");
            foreach (string palindrome in palindromes)
            {
                Console.WriteLine(palindrome);
            }

            Console.WriteLine(
                "The number of palindrom words: " + palindromes.Length);
        }

        public static string[] findPalindrome(string input)
        {
            if (string.IsNullOrWhiteSpace(input))
            {
                return null;
            }

            List<string> result = new List<string>();
            string[] words = input.Split(
                (char[])null,
                StringSplitOptions.RemoveEmptyEntries);

            foreach (string word in words)
            {
                string normalized = new string(
                    word.Where(char.IsLetterOrDigit).ToArray());

                if (isPalindrome(normalized))
                {
                    result.Add(normalized);
                }
            }

            return result.Count == 0 ? null : result.ToArray();
        }

        public static bool isPalindrome(string value)
        {
            if (string.IsNullOrEmpty(value))
            {
                return false;
            }

            int left = 0;
            int right = value.Length - 1;

            while (left < right)
            {
                if (char.ToUpperInvariant(value[left]) !=
                    char.ToUpperInvariant(value[right]))
                {
                    return false;
                }

                left++;
                right--;
            }

            return true;
        }
    }
}