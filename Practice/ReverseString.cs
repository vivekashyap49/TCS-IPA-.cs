using System;

namespace Practice_ReverseString
{
    public class ReverseString
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;
            char[] characters = input.ToCharArray();
            Array.Reverse(characters);
            Console.WriteLine(new string(characters));
        }
    }
}