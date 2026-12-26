using System;

namespace Practice_CountVowel
{
    public class CountVowel
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;
            int vowels = 0;
            int consonants = 0;
            int digits = 0;

            foreach (char character in input)
            {
                if (char.IsLetter(character))
                {
                    if (IsVowel(character))
                    {
                        vowels++;
                    }
                    else
                    {
                        consonants++;
                    }
                }
                else if (char.IsDigit(character))
                {
                    digits++;
                }
            }

            Console.WriteLine("Vowel : " + vowels);
            Console.WriteLine("Consonant : " + consonants);
            Console.WriteLine("Number : " + digits);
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