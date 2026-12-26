using System;
using System.Globalization;

namespace IPA55
{
    public class Solution
    {
        private const int ResortCount = 4;

        public static void Main(string[] args)
        {
            Resort[] resorts = new Resort[ResortCount];

            for (int i = 0; i < resorts.Length; i++)
            {
                int resortId = ReadInt();
                string resortName = ReadRequiredLine();
                string category = ReadRequiredLine();
                double resortPrice = ReadDouble();
                double resortRating = ReadDouble();

                resorts[i] = new Resort(
                    resortId, resortName, category, resortPrice, resortRating);
            }

            string requestedCategory = ReadRequiredLine();
            double averagePrice = findAvgPrice(resorts, requestedCategory);

            if (averagePrice > 0)
            {
                // Preserve the integer display shown by the supplied sample.
                int displayedAverage = (int)averagePrice;
                Console.WriteLine(
                    "The average price of " + requestedCategory + ":" +
                    displayedAverage.ToString(CultureInfo.InvariantCulture));
            }
            else
            {
                // Follow the explicit wording in the question.
                Console.WriteLine("No such Resort found");
            }
        }

        // Average price for matching categories with a strictly greater-than-4 rating.
        public static double findAvgPrice(Resort[] resorts, string requestedCategory)
        {
            if (resorts == null || resorts.Length == 0 || requestedCategory == null)
            {
                return 0;
            }

            double totalPrice = 0;
            int matchingCount = 0;

            foreach (Resort resort in resorts)
            {
                if (resort == null)
                {
                    continue;
                }

                bool categoryMatches = string.Equals(
                    resort.Category,
                    requestedCategory,
                    StringComparison.OrdinalIgnoreCase);

                if (categoryMatches && resort.ResortRating > 4.0)
                {
                    totalPrice += resort.ResortPrice;
                    matchingCount++;
                }
            }

            return matchingCount == 0 ? 0 : totalPrice / matchingCount;
        }

        private static string ReadRequiredLine()
        {
            string value = Console.ReadLine();
            if (value == null)
            {
                throw new InvalidOperationException("Unexpected end of input.");
            }

            return value;
        }

        private static int ReadInt()
        {
            return int.Parse(
                ReadRequiredLine().Trim(),
                NumberStyles.Integer,
                CultureInfo.InvariantCulture);
        }

        private static double ReadDouble()
        {
            return double.Parse(
                ReadRequiredLine().Trim(),
                NumberStyles.Float,
                CultureInfo.InvariantCulture);
        }
    }

    public class Resort
    {
        public int ResortId { get; set; }
        public string ResortName { get; set; }
        public string Category { get; set; }
        public double ResortPrice { get; set; }
        public double ResortRating { get; set; }

        public Resort(
            int resortId,
            string resortName,
            string category,
            double resortPrice,
            double resortRating)
        {
            ResortId = resortId;
            ResortName = resortName;
            Category = category;
            ResortPrice = resortPrice;
            ResortRating = resortRating;
        }
    }
}
