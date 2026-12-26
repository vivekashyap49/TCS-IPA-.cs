using System;
using Practice_Common;

namespace Practice1
{
    public class practice1
    {
        public static void Main(string[] args)
        {
            TokenReader reader = new TokenReader();

            Console.Write("Value of V :");
            int vehicles = reader.ReadInt();

            Console.Write("Value of W :");
            int wheels = reader.ReadInt();

            if (vehicles <= 0 ||
                wheels < 2L * vehicles ||
                wheels > 4L * vehicles ||
                wheels % 2 != 0)
            {
                Console.WriteLine("Invalid input");
                return;
            }

            long fourWheelers = (wheels - 2L * vehicles) / 2;
            long twoWheelers = vehicles - fourWheelers;

            Console.WriteLine("FW = " + fourWheelers);
            Console.WriteLine("TW = " + twoWheelers);
        }
    }
}