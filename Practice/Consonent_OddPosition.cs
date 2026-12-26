using System;
using System.Text;

namespace Practice_Consonent_OddPosition
{
    // Print consonants at one-based odd positions.
    // Example: "Arijit Ghosh" -> "hs".
    public class Consonent_OddPosition
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;
            StringBuilder result = new StringBuilder();

            for (int i = 0; i < input.Length; i++)
            {
                if ((i + 1) % 2 == 1 &&
                    char.IsLetter(input[i]) &&
                    !IsVowel(input[i]))
                {
                    result.Append(input[i]);
                }
            }

            Console.WriteLine(result.ToString());
        }

        private static bool IsVowel(char character)
        {
            switch (char.ToLowerInvariant(character))
            {
                case 'a':
                case 'e':
                case 'i':
                case 'o':
                case 'u':
                    return true;
                default:
                    return false;
            }
        }
    }
}