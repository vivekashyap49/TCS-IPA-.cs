using System;
using System.Text;

namespace Practice_Remove_Vowel
{
    public class Remove_Vowel
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;
            Console.WriteLine(RemoveVowels(input));
        }

        public static string RemoveVowels(string input)
        {
            if (string.IsNullOrEmpty(input))
            {
                return string.Empty;
            }

            StringBuilder result = new StringBuilder();

            foreach (char character in input)
            {
                if (!IsVowel(character))
                {
                    result.Append(character);
                }
            }

            return result.ToString();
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