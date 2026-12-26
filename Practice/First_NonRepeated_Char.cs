using System;
using System.Collections.Generic;

namespace Practice_First_NonRepeated_Char
{
    public class First_NonRepeated_Char
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;
            char? result = FindFirstNonRepeatedCharacter(input);

            // Preserve the original behaviour: print nothing when every
            // character repeats.
            if (result.HasValue)
            {
                Console.WriteLine(result.Value);
            }
        }

        public static char? FindFirstNonRepeatedCharacter(string input)
        {
            if (string.IsNullOrEmpty(input))
            {
                return null;
            }

            Dictionary<char, int> frequency = new Dictionary<char, int>();

            foreach (char character in input)
            {
                if (frequency.ContainsKey(character))
                {
                    frequency[character]++;
                }
                else
                {
                    frequency[character] = 1;
                }
            }

            // A second pass preserves the order in which characters appear.
            foreach (char character in input)
            {
                if (frequency[character] == 1)
                {
                    return character;
                }
            }

            return null;
        }
    }
}