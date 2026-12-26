using System;
using System.Globalization;

namespace IPA21
{
    public class Solution
    {
        private const int FruitCount = 4;

        public static void Main(string[] args)
        {
            Fruits[] fruits = new Fruits[FruitCount];

            for (int i = 0; i < fruits.Length; i++)
            {
                int id = ReadInt();
                string name = ReadRequiredLine();
                int price = ReadInt();
                int rating = ReadInt();

                fruits[i] = new Fruits(id, name, price, rating);
            }

            int minimumRating = ReadInt();

            Fruits maximumPricedFruit =
                findMaximumPriceByRating(fruits, minimumRating);

            if (maximumPricedFruit == null)
            {
                Console.WriteLine("No such Fruit");
            }
            else
            {
                Console.WriteLine(maximumPricedFruit.getId());
            }
        }

        // Returns the complete Fruits object with the highest price
        // among fruits whose rating is strictly greater than the given rating.
        public static Fruits findMaximumPriceByRating(Fruits[] fruits, int rating)
        {
            if (fruits == null)
            {
                return null;
            }

            Fruits maximumPricedFruit = null;

            foreach (Fruits fruit in fruits)
            {
                if (fruit == null || fruit.getRating() <= rating)
                {
                    continue;
                }

                if (maximumPricedFruit == null ||
                    fruit.getPrice() > maximumPricedFruit.getPrice())
                {
                    maximumPricedFruit = fruit;
                }
            }

            return maximumPricedFruit;
        }

        private static string ReadRequiredLine()
        {
            string value = Console.ReadLine();

            if (value == null)
            {
                throw new InvalidOperationException("Unexpected end of input.");
            }

            return value.Trim();
        }

        private static int ReadInt()
        {
            return int.Parse(
                ReadRequiredLine(),
                NumberStyles.Integer,
                CultureInfo.InvariantCulture);
        }
    }

    public class Fruits
    {
        private int id;
        private string name;
        private int price;
        private int rating;

        public Fruits(int id, string name, int price, int rating)
        {
            this.id = id;
            this.name = name;
            this.price = price;
            this.rating = rating;
        }

        public int getId() { return id; }
        public void setId(int value) { id = value; }

        public string getName() { return name; }
        public void setName(string value) { name = value; }

        public int getPrice() { return price; }
        public void setPrice(int value) { price = value; }

        public int getRating() { return rating; }
        public void setRating(int value) { rating = value; }
    }
}