using System;

namespace Practice_Count_LowerCase
{
    public class Count_LowerCase
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;
            int count = 0;

            foreach (char character in input)
            {
                if (char.IsLower(character))
                {
                    count++;
                }
            }

            Console.WriteLine(count);
        }
    }
}