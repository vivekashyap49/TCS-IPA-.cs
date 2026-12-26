using System;

namespace Practice_Consecutive2vowels
{
    public class Consecutive2vowels
    {
        public static void Main(string[] args)
        {
            string sentence = Console.ReadLine() ?? string.Empty;
            string[] words = sentence.Split(
                (char[])null,
                StringSplitOptions.RemoveEmptyEntries);

            int count = 0;

            foreach (string word in words)
            {
                if (ContainsConsecutiveVowels(word))
                {
                    count++;
                }
            }

            Console.WriteLine(count);
        }

        public static bool ContainsConsecutiveVowels(string word)
        {
            if (string.IsNullOrEmpty(word))
            {
                return false;
            }

            for (int i = 1; i < word.Length; i++)
            {
                if (IsVowel(word[i - 1]) && IsVowel(word[i]))
                {
                    return true;
                }
            }

            return false;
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