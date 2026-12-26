using System;

namespace Practice_IPA_practice1
{
    public class IPA_practice1
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;
            string[] words = input.Split(
                (char[])null,
                StringSplitOptions.RemoveEmptyEntries);

            foreach (string word in words)
            {
                Console.WriteLine(word);
            }
        }
    }
}