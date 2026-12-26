using System;
using System.Globalization;

namespace IPA39
{
    public class Solution
    {
        private const int VegetableCount = 4;

        public static void Main(string[] args)
        {
            Vegetable[] vegetables = new Vegetable[VegetableCount];

            for (int i = 0; i < vegetables.Length; i++)
            {
                int id = ReadInt();
                string name = ReadRequiredLine();
                int price = ReadInt();
                int rating = ReadInt();

                vegetables[i] = new Vegetable(id, name, price, rating);
            }

            int minimumRating = ReadInt();

            Vegetable result = findMinimumPriceByRating(
                vegetables,
                minimumRating);

            if (result != null)
            {
                Console.WriteLine(result.getId());
            }
            else
            {
                Console.WriteLine("No such Vegetables");
            }
        }

        // Returns the lowest-priced vegetable whose rating is strictly
        // greater than the supplied rating. Returns null when none qualifies.
        public static Vegetable findMinimumPriceByRating(
            Vegetable[] vegetables,
            int rating)
        {
            if (vegetables == null || vegetables.Length == 0)
            {
                return null;
            }

            Vegetable minimumPriceVegetable = null;

            // A single pass is enough: keep the cheapest qualifying object.
            foreach (Vegetable vegetable in vegetables)
            {
                if (vegetable == null || vegetable.getRating() <= rating)
                {
                    continue;
                }

                if (minimumPriceVegetable == null ||
                    vegetable.getPrice() < minimumPriceVegetable.getPrice())
                {
                    minimumPriceVegetable = vegetable;
                }
            }

            return minimumPriceVegetable;
        }

        private static string ReadRequiredLine()
        {
            string value = Console.ReadLine();

            if (value == null)
            {
                throw new InvalidOperationException(
                    "Unexpected end of input.");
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
    }

    public class Vegetable
    {
        private int id;
        private string name;
        private int price;
        private int rating;

        public Vegetable(int id, string name, int price, int rating)
        {
            this.id = id;
            this.name = name;
            this.price = price;
            this.rating = rating;
        }

        public int getId()
        {
            return id;
        }

        public void setId(int value)
        {
            id = value;
        }

        public string getName()
        {
            return name;
        }

        public void setName(string value)
        {
            name = value;
        }

        public int getPrice()
        {
            return price;
        }

        public void setPrice(int value)
        {
            price = value;
        }

        public int getRating()
        {
            return rating;
        }

        public void setRating(int value)
        {
            rating = value;
        }
    }
}
