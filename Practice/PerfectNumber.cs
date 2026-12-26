using System;

namespace Practice_PerfectNumber
{
    public class PerfectNumber
    {
        public static void Main(string[] args)
        {
            int number = int.Parse(Console.ReadLine() ?? "0");
            Console.WriteLine(
                isPerfect(number) ? "Perfect Number" : "Not Perfect Number");
        }

        public static bool isPerfect(int number)
        {
            if (number <= 1)
            {
                return false;
            }

            long divisorSum = 1;

            // Add divisor pairs in O(sqrt(n)) rather than checking every
            // integer below n.
            for (long divisor = 2; divisor <= number / divisor; divisor++)
            {
                if (number % divisor != 0)
                {
                    continue;
                }

                divisorSum += divisor;

                long pairedDivisor = number / divisor;
                if (pairedDivisor != divisor)
                {
                    divisorSum += pairedDivisor;
                }

                if (divisorSum > number)
                {
                    return false;
                }
            }

            return divisorSum == number;
        }
    }
}