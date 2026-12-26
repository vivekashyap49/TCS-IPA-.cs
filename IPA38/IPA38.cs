using System;
using System.Collections.Generic;
using System.Globalization;

namespace IPA38
{
    public class Solution
    {
        private const int HeadsetCount = 4;

        public static void Main(string[] args)
        {
            HeadSets[] headsets = new HeadSets[HeadsetCount];

            for (int i = 0; i < headsets.Length; i++)
            {
                string headsetName = ReadRequiredLine();
                string brand = ReadRequiredLine();
                int price = ReadInt();
                bool available = ReadBoolean();

                headsets[i] = new HeadSets(
                    headsetName,
                    brand,
                    price,
                    available);
            }

            string requestedBrand = ReadRequiredLine();

            int totalPrice = findTotalPriceForGivenBrand(
                headsets,
                requestedBrand);

            if (totalPrice > 0)
            {
                Console.WriteLine(totalPrice);
            }
            else
            {
                Console.WriteLine(
                    "No Headsets available with the given brand");
            }

            HeadSets secondMinimumAvailable =
                findAvailableHeadsetWithSecondMinPrice(headsets);

            if (secondMinimumAvailable == null)
            {
                Console.WriteLine("No Headsets available");
            }
            else
            {
                Console.WriteLine(secondMinimumAvailable.getHname());
                Console.WriteLine(secondMinimumAvailable.getPrice());
            }
        }

        // Returns the total price of all headsets belonging to the brand.
        // Brand matching is case-insensitive.
        public static int findTotalPriceForGivenBrand(
            HeadSets[] headsets,
            string brand)
        {
            if (headsets == null || brand == null)
            {
                return 0;
            }

            int totalPrice = 0;

            foreach (HeadSets headset in headsets)
            {
                if (headset != null &&
                    string.Equals(
                        headset.getBrand(),
                        brand,
                        StringComparison.OrdinalIgnoreCase))
                {
                    totalPrice += headset.getPrice();
                }
            }

            return totalPrice;
        }

        // Finds the second-lowest-priced headset among ALL headsets.
        // It returns that headset only if it is available. It does not skip
        // an unavailable second-lowest headset to choose a more expensive one.
        // The question guarantees that no two headsets have the same price.
        public static HeadSets findAvailableHeadsetWithSecondMinPrice(
            HeadSets[] headsets)
        {
            if (headsets == null || headsets.Length < 2)
            {
                return null;
            }

            HeadSets minimum = null;
            HeadSets secondMinimum = null;

            foreach (HeadSets headset in headsets)
            {
                if (headset == null)
                {
                    continue;
                }

                if (minimum == null ||
                    headset.getPrice() < minimum.getPrice())
                {
                    secondMinimum = minimum;
                    minimum = headset;
                }
                else if (secondMinimum == null ||
                         headset.getPrice() < secondMinimum.getPrice())
                {
                    secondMinimum = headset;
                }
            }

            if (secondMinimum == null || !secondMinimum.getAvailable())
            {
                return null;
            }

            return secondMinimum;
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

        private static bool ReadBoolean()
        {
            return bool.Parse(ReadRequiredLine().Trim());
        }
    }

    public class HeadSets
    {
        private string hname;
        private string brand;
        private int price;
        private bool available;

        public HeadSets(
            string hname,
            string brand,
            int price,
            bool available)
        {
            this.hname = hname;
            this.brand = brand;
            this.price = price;
            this.available = available;
        }

        public string getHname()
        {
            return hname;
        }

        public void setHname(string value)
        {
            hname = value;
        }

        public string getBrand()
        {
            return brand;
        }

        public void setBrand(string value)
        {
            brand = value;
        }

        public int getPrice()
        {
            return price;
        }

        public void setPrice(int value)
        {
            price = value;
        }

        public bool getAvailable()
        {
            return available;
        }

        public void setAvailable(bool value)
        {
            available = value;
        }
    }
}
