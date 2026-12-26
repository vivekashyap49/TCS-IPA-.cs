using System;
using System.Collections.Generic;
using System.Text;

namespace Practice_Remove_Duplicate
{
    public class Remove_Duplicate
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;
            Console.WriteLine(
                "New string removing Duplicates : " +
                RemoveDuplicateCharacters(input));
        }

        public static string RemoveDuplicateCharacters(string input)
        {
            if (string.IsNullOrEmpty(input))
            {
                return string.Empty;
            }

            HashSet<char> seen = new HashSet<char>();
            StringBuilder result = new StringBuilder();

            foreach (char character in input)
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