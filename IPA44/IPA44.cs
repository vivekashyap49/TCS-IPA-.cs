using System;
using System.Globalization;

namespace IPA44
{
    public class IPA44
    {
        private const int RectangleCount = 2;

        public static void Main(string[] args)
        {
            Rectangle[] rectangles = new Rectangle[RectangleCount];

            for (int i = 0; i < rectangles.Length; i++)
            {
                double length = ReadDouble();
                double breadth = ReadDouble();

                rectangles[i] = new Rectangle(length, breadth);
            }

            double[] areas = calculateArea(rectangles);
            double[] perimeters = calculatePerimeter(rectangles);

            if (areas.Length == rectangles.Length &&
                perimeters.Length == rectangles.Length)
            {
                for (int i = 0; i < rectangles.Length; i++)
                {
                    Console.WriteLine(FormatDouble(areas[i]));
                    Console.WriteLine(FormatDouble(perimeters[i]));
                }
            }
            else
            {
                Console.WriteLine("Data not found");
            }
        }

        // Calculates one area for each rectangle, preserving input order.
        public static double[] calculateArea(Rectangle[] rectangles)
        {
            if (rectangles == null || rectangles.Length == 0)
            {
                return Array.Empty<double>();
            }

            double[] areas = new double[rectangles.Length];

            for (int i = 0; i < rectangles.Length; i++)
            {
                if (rectangles[i] == null)
                {
                    return Array.Empty<double>();
                }

                areas[i] = rectangles[i].getL() * rectangles[i].getB();
            }

            return areas;
        }

        // Calculates one perimeter for each rectangle, preserving input order.
        public static double[] calculatePerimeter(Rectangle[] rectangles)
        {
            if (rectangles == null || rectangles.Length == 0)
            {
                return Array.Empty<double>();
            }

            double[] perimeters = new double[rectangles.Length];

            for (int i = 0; i < rectangles.Length; i++)
            {
                if (rectangles[i] == null)
                {
                    return Array.Empty<double>();
                }

                perimeters[i] = 2 * (
                    rectangles[i].getL() + rectangles[i].getB());
            }

            return perimeters;
        }

        private static double ReadDouble()
        {
            string value = Console.ReadLine();

            if (value == null)
            {
                throw new InvalidOperationException("Unexpected end of input.");
            }

            return double.Parse(
                value.Trim(),
                NumberStyles.Float,
                CultureInfo.InvariantCulture);
        }

        private static string FormatDouble(double value)
        {
            return value.ToString(
                "0.0################",
                CultureInfo.InvariantCulture);
        }
    }

    public class Rectangle
    {
        private double length;
        private double breadth;

        public Rectangle(double length, double breadth)
        {
            this.length = length;
            this.breadth = breadth;
        }

        public double getL()
        {
            return length;
        }

        public void setL(double length)
        {
            this.length = length;
        }

        public double getB()
        {
            return breadth;
        }

        public void setB(double breadth)
        {
            this.breadth = breadth;
        }
    }
}
