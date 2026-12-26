using System;

namespace Practice_Count_Word_Vowel
{
    public class Count_Word_Vowel
    {
        public static void Main(string[] args)
        {
            string sentence = Console.ReadLine() ?? string.Empty;
            int count = CountWordsStartingWithVowel(sentence);

            Console.WriteLine(
                count > 0
                    ? count.ToString()
                    : "No such words");
        }

        public static int CountWordsStartingWithVowel(string sentence)
        {
            if (string.IsNullOrWhiteSpace(sentence))
            {
                return 0;
            }

            string[] words = sentence.Split(
                (char[])null,
                StringSplitOptions.RemoveEmptyEntries);

            int count = 0;

            foreach (string word in words)
            {
                char firstLetter = '\0';

                foreach (char character in word)
                {
                    if (char.IsLetter(character))
                    {
                        firstLetter = char.ToLowerInvariant(character);
                        break;
                    }
                }

                if (firstLetter == 'a' || firstLetter == 'e' ||
                    firstLetter == 'i' || firstLetter == 'o' ||
                    firstLetter == 'u')
                {
                    count++;
                }
            }

            return count;
        }
    }
}