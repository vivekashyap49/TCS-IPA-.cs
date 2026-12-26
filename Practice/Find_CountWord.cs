using System;

namespace Practice_Find_CountWord
{
    public class Find_CountWord
    {
        public static void Main(string[] args)
        {
            string sentence = Console.ReadLine() ?? string.Empty;
            string target = Console.ReadLine() ?? string.Empty;

            if (target.Length == 0)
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
                // The source question removes non-letters from each sentence
                // token, then compares the requested word exactly.
                if (string.Equals(
                    ExtractLetters(word),
                    target,
                    StringComparison.Ordinal))
                {
                    count++;
                }
            }

            Console.WriteLine(
                "Number of that word present in the Sentence : " + count);
        }

        private static string ExtractLetters(string word)
        {
            if (string.IsNullOrEmpty(word))
            {
                return string.Empty;
            }

            char[] letters = new char[word.Length];
            int length = 0;

            foreach (char character in word)
            {
                if (char.IsLetter(character))
                {
                    letters[length++] = character;
                }
            }

            return new string(letters, 0, length);
        }
    }
}