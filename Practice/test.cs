using System;

namespace Practice_FootwearSecondHighest
{
    public class Test
    {
        private const int FootwearCount = 5;

        public static void Main(string[] args)
        {
            Footwear[] footwear = new Footwear[FootwearCount];

            for (int i = 0; i < footwear.Length; i++)
            {
                if (!int.TryParse(Console.ReadLine(), out int id))
                {
                    Console.WriteLine("Invalid footwear ID");
                    return;
                }

                string name = Console.ReadLine() ?? string.Empty;
                string type = Console.ReadLine() ?? string.Empty;

                if (!int.TryParse(Console.ReadLine(), out int price))
                {
                    Console.WriteLine("Invalid footwear price");
                    return;
                }

                footwear[i] = new Footwear(id, name, type, price);
            }

            string typeInput = Console.ReadLine() ?? string.Empty;
            string brandInput = Console.ReadLine() ?? string.Empty;

            int count = GetCountByType(footwear, typeInput);
            Console.WriteLine(
                count > 0 ? count.ToString() : "Footwear not available");

            Footwear second = GetSecondHighestPriceByBrand(footwear, brandInput);

            if (second != null)
            {
                Console.WriteLine(second.Price);
            }
            else
            {
                Console.WriteLine("Brand not available");
            }
        }

        public static int GetCountByType(Footwear[] footwear, string type)
        {
            if (footwear == null || type == null)
            {
                return 0;
            }

            int count = 0;

            foreach (Footwear item in footwear)
            {
                if (item != null &&
                    string.Equals(
                        item.Type,
                        type,
                        StringComparison.OrdinalIgnoreCase))
                {
                    count++;
                }
            }

            return count;
        }

        public static Footwear GetSecondHighestPriceByBrand(
            Footwear[] footwear,
            string brand)
        {
            if (footwear == null || brand == null)
            {
                return null;
            }

            Footwear[] matching = Array.FindAll(
                footwear,
                item => item != null &&
                    string.Equals(
                        item.Name,
                        brand,
                        StringComparison.OrdinalIgnoreCase));

            // The original exercise treats duplicate prices as separate
            // footwear records; retain that ranking interpretation.
            Array.Sort(
                matching,
                (first, second) => second.Price.CompareTo(first.Price));

            return matching.Length >= 2 ? matching[1] : null;
        }
    }

    public class Footwear
    {
        public Footwear(int id, string name, string type, int price)
        {
            Id = id;
            Name = name;
            Type = type;
            Price = price;
        }

        public int Id { get; set; }
        public string Name { get; set; }
        public string Type { get; set; }
        public int Price { get; set; }
    }
}