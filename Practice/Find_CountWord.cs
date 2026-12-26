using System;

namespace Practice_Find_CountWord
{
    public class Find_CountWord
    {
        public static void Main(string[] args)
        {
            string sentence = Console.ReadLine() ?? string.Empty;
            string target = Console.ReadLine() ?? string.Empty;

            string normalizedTarget = NormalizeWord(target);
            if (normalizedTarget.Length == 0)
            {
                Console.WriteLine("Number of that word present in the Sentence : 0");
                return;
            }

            string[] words = sentence.Split(
                (char[])null,
                StringSplitOptions.RemoveEmptyEntries);

            int count = 0;

            foreach (string word in words)
            {
                if (string.Equals(
                    NormalizeWord(word),
                    normalizedTarget,
                    StringComparison.OrdinalIgnoreCase))
                {
                    count++;
                }
            }

            Console.WriteLine(
                "Number of that word present in the Sentence : " + count);
        }

        private static string NormalizeWord(string word)
        {
            if (string.IsNullOrEmpty(word))
            {
                return string.Empty;
            }

            char[] characters = new char[word.Length];
            int length = 0;

            foreach (char character in word)
            {
                if (char.IsLetterOrDigit(character))
                {
                    characters[length++] = character;
                }
            }

            return new string(characters, 0, length);
        }
    }
}