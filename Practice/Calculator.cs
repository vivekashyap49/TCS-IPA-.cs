using System;
using System.Globalization;
using Practice_Common;

namespace Practice_Calculator
{
    public class Calculator
    {
        public static void Main(string[] args)
        {
            TokenReader reader = new TokenReader();

            Console.Write("Enter 1st number: ");
            if (!decimal.TryParse(
                reader.ReadToken(),
                NumberStyles.Number,
                CultureInfo.InvariantCulture,
                out decimal first))
            {
                Console.WriteLine("Invalid number");
                return;
            }

            Console.Write("Enter 2nd number: ");
            if (!decimal.TryParse(
                reader.ReadToken(),
                NumberStyles.Number,
                CultureInfo.InvariantCulture,
                out decimal second))
            {
                Console.WriteLine("Invalid number");
                return;
            }

            Console.Write("Enter operator: ");
            string operatorText = reader.ReadToken();

            if (operatorText.Length != 1)
            {
                Console.WriteLine("Invalid operator");
                return;
            }

            char operation = operatorText[0];

            if (!TryCalculate(first, second, operation, out decimal result, out string error))
            {
                Console.WriteLine(error);
                return;
            }

            Console.WriteLine(
                first.ToString("G", CultureInfo.InvariantCulture) + " " +
                operation + " " +
                second.ToString("G", CultureInfo.InvariantCulture) + " = " +
                result.ToString("G", CultureInfo.InvariantCulture));
        }

        public static bool TryCalculate(
            decimal first,
            decimal second,
            char operation,
            out decimal result,
            out string error)
        {
            result = 0;
            error = null;

            try
            {
                switch (operation)
                {
                    case '+':
                        result = first + second;
                        return true;
                    case '-':
                        result = first - second;
                        return true;
                    case '*':
                        result = first * second;
                        return true;
                    case '/':
                        if (second == 0)
                        {
                            error = "Cannot divide by zero";
                            return false;
                        }

                        result = first / second;
                        return true;
                    default:
                        error = "Invalid operator";
                        return false;
                }
            }
            catch (OverflowException)
            {
                error = "Result is too large";
                return false;
            }
        }
    }
}