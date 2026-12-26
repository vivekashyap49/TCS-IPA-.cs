using System;

namespace Practice_LargestWord
{
    public class LargestWord
    {
        public static void Main(string[] args)
        {
            string sentence = Console.ReadLine() ?? string.Empty;
            string[] words = sentence.Split(
                (char[])null,
                StringSplitOptions.RemoveEmptyEntries);

            string largest = string.Empty;

            // Strict greater-than keeps the first word when lengths tie.
            foreach (string word in words)
            {
                if (word.Length > largest.Length)
                {
                    largest = word;
                }
            }

            Console.WriteLine("The largest string is: " + largest);
        }
    }
}