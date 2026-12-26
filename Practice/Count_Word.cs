using System;

namespace Practice_Count_Word
{
    public class Count_Word
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;
            string[] words = input.Split(
                (char[])null,
                StringSplitOptions.RemoveEmptyEntries);

            Console.WriteLine("Number of word : " + words.Length);
        }
    }
}