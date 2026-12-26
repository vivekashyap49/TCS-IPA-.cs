using System;
using System.Globalization;

namespace IPA02
{
    /// <summary>
    /// Represents one footwear record.
    /// Auto-properties provide private backing fields with public getters/setters.
    /// </summary>
    internal sealed class Footwear
    {
        public int FootwearId { get; set; }
        public string FootwearName { get; set; }
        public string FootwearType { get; set; }
        public int Price { get; set; }

        public Footwear(int footwearId, string footwearName, string footwearType, int price)
        {
            FootwearId = footwearId;
            FootwearName = footwearName;
            FootwearType = footwearType;
            Price = price;
        }
    }

    internal static class FootwearProgram
    {
        private const int FootwearCount = 5;

        public static void Main()
        {
            Footwear[] footwearItems = new Footwear[FootwearCount];

            // Read five footwear records in the order specified by the question.
            for (int i = 0; i < FootwearCount; i++)
            {
                int footwearId = ReadInt();
                string footwearName = ReadRequiredLine();
                string footwearType = ReadRequiredLine();
                int price = ReadInt();

                footwearItems[i] = new Footwear(
                    footwearId,
                    footwearName,
                    footwearType,
                    price);
            }

            string requestedType = ReadRequiredLine();
            string requestedBrand = ReadRequiredLine();

            int typeCount = GetCountByType(footwearItems, requestedType);

            if (typeCount > 0)
            {
                Console.WriteLine(typeCount);
            }
            else
            {
                Console.WriteLine("Footwear not available");
            }

            Footwear secondHighest = GetSecondHighestPriceByBrand(
                footwearItems,
                requestedBrand);

            if (secondHighest == null)
            {
                Console.WriteLine("Brand not available");
            }
            else
            {
                Console.WriteLine(secondHighest.FootwearId);
                Console.WriteLine(secondHighest.FootwearName);
                Console.WriteLine(secondHighest.Price);
            }
        }

        /// <summary>
        /// Counts footwear records whose type matches the requested type.
        /// The comparison is case-insensitive.
        /// Returns zero when there is no match.
        /// </summary>
        public static int GetCountByType(Footwear[] footwearItems, string requestedType)
        {
            int count = 0;

            foreach (Footwear item in footwearItems)
            {
                if (string.Equals(
                    item.FootwearType,
                    requestedType,
                    StringComparison.OrdinalIgnoreCase))
                {
                    count++;
                }
            }

            return count;
        }

        /// <summary>
        /// Returns the second footwear object when matching-brand records are
        /// ranked by descending price. Equal prices retain their input order.
        /// Returns null when fewer than two records match the brand.
        /// </summary>
        public static Footwear GetSecondHighestPriceByBrand(
            Footwear[] footwearItems,
            string requestedBrand)
        {
            Footwear highestPriced = null;
            Footwear secondHighestPriced = null;

            foreach (Footwear item in footwearItems)
            {
                if (!string.Equals(
                    item.FootwearName,
                    requestedBrand,
                    StringComparison.OrdinalIgnoreCase))
                {
                    continue;
                }

                if (highestPriced == null || item.Price > highestPriced.Price)
                {
                    // The previous highest becomes the second highest.
                    secondHighestPriced = highestPriced;
                    highestPriced = item;
                }
                else if (secondHighestPriced == null ||
                         item.Price > secondHighestPriced.Price)
                {
                    secondHighestPriced = item;
                }
            }

            return secondHighestPriced;
        }

        private static string ReadRequiredLine()
        {
            string line = Console.ReadLine();

            if (line == null)
            {
                throw new InvalidOperationException("Unexpected end of input.");
            }

            return line.Trim();
        }

        private static int ReadInt()
        {
            return int.Parse(ReadRequiredLine(), CultureInfo.InvariantCulture);
        }
    }
}
