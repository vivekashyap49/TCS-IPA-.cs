using System;
using System.Text;

namespace Practice_Character_odd_place
{
    // Print characters at zero-based odd indexes.
    // Example: Arijit -> rjt.
    public class Character_odd_place
    {
        public static void Main(string[] args)
        {
            string input = Console.ReadLine() ?? string.Empty;
            StringBuilder result = new StringBuilder();

            for (int i = 1; i < input.Length; i += 2)
            {
                result.Append(input[i]);
            }

            Console.WriteLine(result.ToString());
        }
    }
}