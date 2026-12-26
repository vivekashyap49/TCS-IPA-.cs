using System;
using System.Globalization;

namespace IPA15
{
    public class Solution
    {
        private const int PhoneCount = 4;
        private const int MinimumEligiblePrice = 50000;

        public static void Main(string[] args)
        {
            Phone[] phones = new Phone[PhoneCount];

            for (int i = 0; i < phones.Length; i++)
            {
                int phoneId = ReadInt();
                string os = ReadRequiredLine();
                string brand = ReadRequiredLine();
                int price = ReadInt();

                phones[i] = new Phone(phoneId, os, brand, price);
            }

            string searchBrand = ReadRequiredLine();
            string searchOs = ReadRequiredLine();

            int totalPrice = findPriceForGivenBrand(phones, searchBrand);

            if (totalPrice > 0)
            {
                Console.WriteLine(totalPrice);
            }
            else
            {
                Console.WriteLine("The given Brand is not available");
            }

            Phone matchingPhone = getPhoneIdBasedOnOs(phones, searchOs);

            if (matchingPhone != null)
            {
                Console.WriteLine(matchingPhone.PhoneId);
            }
            else
            {
                Console.WriteLine("No phones are available with specified os and price range");
            }
        }

        public static int findPriceForGivenBrand(Phone[] phones, string brand)
        {
            if (phones == null || string.IsNullOrWhiteSpace(brand))
            {
                return 0;
            }

            int totalPrice = 0;

            foreach (Phone phone in phones)
            {
                if (phone != null &&
                    string.Equals(phone.Brand, brand, StringComparison.OrdinalIgnoreCase))
                {
                    totalPrice += phone.Price;
                }
            }

            return totalPrice;
        }

        public static Phone getPhoneIdBasedOnOs(Phone[] phones, string os)
        {
            if (phones == null || string.IsNullOrWhiteSpace(os))
            {
                return null;
            }

            foreach (Phone phone in phones)
            {
                if (phone != null &&
                    string.Equals(phone.Os, os, StringComparison.OrdinalIgnoreCase) &&
                    phone.Price >= MinimumEligiblePrice)
                {
                    return phone;
                }
            }

            return null;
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
    }

    public class Phone
    {
        public int PhoneId { get; set; }
        public string Os { get; set; }
        public string Brand { get; set; }
        public int Price { get; set; }

        public Phone(int phoneId, string os, string brand, int price)
        {
            PhoneId = phoneId;
            Os = os;
            Brand = brand;
            Price = price;
        }
    }
}
