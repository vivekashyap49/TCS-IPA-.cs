using System;

namespace Practice_Same_1st_2nd_Letter
{
    public class Same_1st_2nd_Letter
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;
            string[] words = input.Split(
                (char[])null,
                StringSplitOptions.RemoveEmptyEntries);

            int count = 0;

            foreach (string word in words)
            {
                if (FirstAndLastLettersMatch(word))
                {
                    count++;
                }
            }

            Console.WriteLine(
                count > 0 ? count.ToString() : "No word found");
        }

        public static bool FirstAndLastLettersMatch(string word)
        {
            if (string.IsNullOrEmpty(word))
            {
                return false;
            }

            int first = 0;
            while (first < word.Length && !char.IsLetter(word[first]))
            {
                first++;
            }

            int last = word.Length - 1;
            while (last >= first && !char.IsLetter(word[last]))
            {
                last--;
            }

            return first <= last &&
                char.ToUpperInvariant(word[first]) ==
                char.ToUpperInvariant(word[last]);
        }
    }
}