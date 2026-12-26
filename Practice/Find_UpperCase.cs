using System;

namespace Practice_Find_UpperCase
{
    public class Find_UpperCase
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;
            string[] words = input.Split(
                (char[])null,
                StringSplitOptions.RemoveEmptyEntries);

            Console.WriteLine("The words starts with capital letter: ");

            foreach (string word in words)
            {
                if (word.Length > 0 && char.IsUpper(word[0]))
                {
                    Console.WriteLine(word);
                }
            }
        }
    }
}