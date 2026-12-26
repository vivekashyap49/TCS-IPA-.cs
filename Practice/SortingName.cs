using System;

namespace Practice_SortingName
{
    /// <summary>
    /// Reads three names and prints them in ordinal dictionary order.
    /// </summary>
    public class SortingName
    {
        public static void Main(string[] args)
        {
            const int nameCount = 3;
            string[] names = new string[nameCount];

            for (int i = 0; i < names.Length; i++)
            {
                names[i] = Console.ReadLine() ?? string.Empty;
            }

            // Ordinal comparison gives predictable character-by-character
            // ordering and avoids machine-locale-dependent results.
            Array.Sort(names, StringComparer.Ordinal);

            foreach (string name in names)
            {
                Console.WriteLine(name);
            }
        }
    }
}