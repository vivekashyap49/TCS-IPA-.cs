using System;
using System.Collections.Generic;
using System.Globalization;

namespace IPA36
{
    public class Mobile
    {
        private const int MobileCount = 5;

        public static void Main(string[] args)
        {
            MobileDetails[] mobiles = new MobileDetails[MobileCount];

            for (int i = 0; i < mobiles.Length; i++)
            {
                int id = ReadInt();
                int price = ReadInt();
                string brand = ReadRequiredLine();
                bool isFlagShip = ReadBoolean();

                mobiles[i] = new MobileDetails(
                    id,
                    price,
                    brand,
                    isFlagShip);
            }

            string requestedBrand = ReadRequiredLine();

            int totalPrice = getTotalPrice(mobiles, requestedBrand);

            if (totalPrice != 0)
            {
                Console.WriteLine(totalPrice);
            }
            else
            {
                Console.WriteLine(
                    "There are no mobile with given brand");
            }

            MobileDetails[] secondMinimumMobiles = getSecondMin(mobiles);

            if (secondMinimumMobiles == null)
            {
                Console.WriteLine("Prices are same");
            }
            else
            {
                foreach (MobileDetails mobile in secondMinimumMobiles)
                {
                    Console.WriteLine(
                        mobile.getBrand() + " : " + mobile.getPrice());
                }
            }
        }

        // Returns the sum of prices for every mobile whose brand matches
        // the requested brand, ignoring letter case. Returns 0 if none match.
        public static int getTotalPrice(
            MobileDetails[] mobiles,
            string brand)
        {
            if (mobiles == null || brand == null)
            {
                return 0;
            }

            int totalPrice = 0;

            foreach (MobileDetails mobile in mobiles)
            {
                if (mobile != null &&
                    string.Equals(
                        mobile.getBrand(),
                        brand,
                        StringComparison.OrdinalIgnoreCase))
                {
                    totalPrice += mobile.getPrice();
                }
            }

            return totalPrice;
        }

        // Returns all mobiles at the second DISTINCT minimum price.
        // If every mobile has the same price (or fewer than two distinct
        // prices exist), returns null.
        public static MobileDetails[] getSecondMin(MobileDetails[] mobiles)
        {
            if (mobiles == null || mobiles.Length == 0)
            {
                return null;
            }

            int? minimumPrice = null;
            int? secondMinimumPrice = null;

            // One pass finds the two smallest distinct prices without
            // sorting or modifying the original array.
            foreach (MobileDetails mobile in mobiles)
            {
                if (mobile == null)
                {
                    continue;
                }

                int price = mobile.getPrice();

                if (!minimumPrice.HasValue || price < minimumPrice.Value)
                {
                    secondMinimumPrice = minimumPrice;
                    minimumPrice = price;
                }
                else if (price > minimumPrice.Value &&
                         (!secondMinimumPrice.HasValue ||
                          price < secondMinimumPrice.Value))
                {
                    secondMinimumPrice = price;
                }
            }

            if (!secondMinimumPrice.HasValue)
            {
                return null;
            }

            List<MobileDetails> result = new List<MobileDetails>();

            // Return every mobile at the second distinct minimum price,
            // preserving its original input order.
            foreach (MobileDetails mobile in mobiles)
            {
                if (mobile != null &&
                    mobile.getPrice() == secondMinimumPrice.Value)
                {
                    result.Add(mobile);
                }
            }

            return result.ToArray();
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

    public class MobileDetails
    {
        private int id;
        private int price;
        private string brand;
        private bool isFlagShip;

        public MobileDetails(
            int id,
            int price,
            string brand,
            bool isFlagShip)
        {
            this.id = id;
            this.price = price;
            this.brand = brand;
            this.isFlagShip = isFlagShip;
        }

        public int getId()
        {
            return id;
        }

        public void setId(int value)
        {
            id = value;
        }

        public int getPrice()
        {
            return price;
        }

        public void setPrice(int value)
        {
            price = value;
        }

        public string getBrand()
        {
            return brand;
        }

        public void setBrand(string value)
        {
            brand = value;
        }

        public bool getIsFlagShip()
        {
            return isFlagShip;
        }

        public void setFlagShip(bool value)
        {
            isFlagShip = value;
        }
    }
}
