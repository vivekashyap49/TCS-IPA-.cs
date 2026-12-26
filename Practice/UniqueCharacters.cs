using System;
using System.Collections.Generic;
using System.Text;

namespace Practice_UniqueCharacters
{
    public class UniqueCharacters
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;
            Console.WriteLine(GetUniqueCharacters(input));
        }

        public static string GetUniqueCharacters(string input)
        {
            if (string.IsNullOrEmpty(input))
            {
                return string.Empty;
            }

            string normalized = input.ToLowerInvariant();
            HashSet<char> seen = new HashSet<char>();
            StringBuilder result = new StringBuilder();

            foreach (char character in normalized)
            {
                if (seen.Add(character))
                {
                    result.Append(character);
                }
            }

            return result.ToString();
        }
    }
}