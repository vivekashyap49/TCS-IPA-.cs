using System;

namespace Practice_Palindrome
{
    public class Palindrome
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;
            Console.WriteLine(IsPalindrome(input) ? "Palindrome" : "None");
        }

        public static bool IsPalindrome(string input)
        {
            if (input == null)
            {
                return false;
            }

            // An empty string is a palindrome: there is no mismatched pair.
            int left = 0;
            int right = input.Length - 1;

            while (left < right)
            {
                if (input[left] != input[right])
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