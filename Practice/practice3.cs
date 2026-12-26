using System;
using Practice_Common;

namespace Practice3
{
    public class practice3
    {
        public static void Main(string[] args)
        {
            TokenReader reader = new TokenReader();

            Console.Write("Enter number of time : ");
            int count = reader.ReadInt();

            if (count < 1 || count > 25)
            {
                Console.WriteLine("Invalid input");
                return;
            }

            long[] entries = new long[count];
            long[] leaves = new long[count];

            for (int i = 0; i < count; i++)
            {
                Console.Write("Entry " + (i + 1) + ":");
                entries[i] = reader.ReadInt();
            }

            for (int i = 0; i < count; i++)
            {
                Console.Write("Leave " + (i + 1) + ":");
                leaves[i] = reader.ReadInt();
            }

            long currentGuests = 0;
            long maximumGuests = long.MinValue;

            for (int i = 0; i < count; i++)
            {
                currentGuests += entries[i] - leaves[i];
                maximumGuests = Math.Max(maximumGuests, currentGuests);
                Console.Write(currentGuests + " ");
            }

            Console.Write(
                "\nMaximum number of guests on cruise at an instance : ");
            Console.WriteLine(maximumGuests);
        }
    }
}