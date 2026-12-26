using System;
using System.Globalization;

namespace IPA19
{
    public class MyClass
    {
        private const int FlowerCount = 4;

        public static void Main(string[] args)
        {
            Flower[] flowers = new Flower[FlowerCount];

            for (int i = 0; i < flowers.Length; i++)
            {
                int id = ReadInt();
                string name = ReadRequiredLine();
                int price = ReadInt();
                int rating = ReadInt();
                string type = ReadRequiredLine();

                flowers[i] = new Flower(id, name, price, rating, type);
            }

            string requestedType = ReadRequiredLine();
            Flower minimumPricedFlower =
                findMinPriceByType(flowers, requestedType);

            if (minimumPricedFlower == null)
            {
                Console.WriteLine("There is no flower with given type.");
            }
            else
            {
                Console.WriteLine(minimumPricedFlower.FlowerId);
            }
        }

        // Returns the cheapest flower of the requested type with rating > 3.
        // If prices tie, the first flower in the input array is retained.
        public static Flower findMinPriceByType(Flower[] flowers, string type)
        {
            if (flowers == null || type == null)
            {
                return null;
            }

            Flower cheapestFlower = null;

            foreach (Flower flower in flowers)
            {
                if (flower == null ||
                    flower.Rating <= 3 ||
                    !string.Equals(
                        flower.Type,
                        type,
                        StringComparison.OrdinalIgnoreCase))
                {
                    continue;
                }

                if (cheapestFlower == null ||
                    flower.Price < cheapestFlower.Price)
                {
                    cheapestFlower = flower;
                }
            }

            return cheapestFlower;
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

    public class Flower
    {
        public int FlowerId { get; private set; }
        public string FlowerName { get; private set; }
        public int Price { get; private set; }
        public int Rating { get; private set; }
        public string Type { get; private set; }

        public Flower(
            int flowerId, string flowerName, int price, int rating, string type)
        {
            FlowerId = flowerId;
            FlowerName = flowerName;
            Price = price;
            Rating = rating;
            Type = type;
        }

        public int getFlowerId() { return FlowerId; }
        public void setFlowerId(int value) { FlowerId = value; }

        public string getFlowerName() { return FlowerName; }
        public void setFlowerName(string value) { FlowerName = value; }

        public int getPrice() { return Price; }
        public void setPrice(int value) { Price = value; }

        public int getRating() { return Rating; }
        public void setRating(int value) { Rating = value; }

        public string getType() { return Type; }
        public void setType(string value) { Type = value; }
    }
}