using System;

namespace Practice_Count_UpperCase
{
    public class Count_UpperCase
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;
            int count = CountUppercaseLetters(input);

            if (count == 0)
            {
                Console.WriteLine("No upper case available in string");
            }
            else
            {
                Console.WriteLine(count);
            }
        }

        public static int CountUppercaseLetters(string input)
        {
            if (string.IsNullOrEmpty(input))
            {
                return 0;
            }

            int count = 0;
            foreach (char character in input)
            {
                if (char.IsUpper(character))
                {
                    count++;
                }
            }

            return count;
        }
    }
}