using System;

namespace Practice_StringToArray
{
    public class StringToArray
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;
            char[] characters = input.ToCharArray();

            Console.WriteLine("[" + string.Join(", ", characters) + "]");
        }
    }
}