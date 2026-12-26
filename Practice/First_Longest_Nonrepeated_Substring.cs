using System;
using System.Collections.Generic;
using System.Text;

namespace Practice_First_Longest_Nonrepeated_Substring
{
    /// <summary>
    /// Preserves the source example's interpretation:
    /// return the prefix ending immediately before the first repeated character.
    /// Example: Arijit -> Arij.
    /// </summary>
    public class First_Longest_Nonrepeated_Substring
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;
            Console.WriteLine(GetPrefixBeforeFirstRepeatedCharacter(input));
        }

        public static string GetPrefixBeforeFirstRepeatedCharacter(string input)
        {
            if (string.IsNullOrEmpty(input))
            {
                return string.Empty;
            }

            HashSet<char> seen = new HashSet<char>();
            StringBuilder result = new StringBuilder();

            foreach (char character in input)
            {
                if (!seen.Add(character))
                {
                    break;
                }

                result.Append(character);
            }

            return result.ToString();
        }
    }
}