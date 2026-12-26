using System;
using System.Collections.Generic;
using System.Globalization;

namespace IPA12
{
    public class Solution
    {
        private const int MedicineCount = 4;

        public static void Main(string[] args)
        {
            Medicine[] medicines = new Medicine[MedicineCount];

            for (int i = 0; i < medicines.Length; i++)
            {
                string medicineName = ReadRequiredLine();
                string batch = ReadRequiredLine();
                string disease = ReadRequiredLine();
                int price = ReadInt();

                medicines[i] = new Medicine(
                    medicineName,
                    batch,
                    disease,
                    price);
            }

            string requestedDisease = ReadRequiredLine();

            int[] prices = getPriceByDisease(medicines, requestedDisease);

            if (prices == null)
            {
                Console.WriteLine("No medicine found");
                return;
            }

            foreach (int price in prices)
            {
                Console.WriteLine(price);
            }
        }

        /// <summary>
        /// Returns the prices of all medicines matching the requested disease,
        /// sorted in ascending order. Disease matching is case-insensitive.
        /// Returns null when no medicine matches.
        /// </summary>
        public static int[] getPriceByDisease(
            Medicine[] medicines,
            string disease)
        {
            if (medicines == null || string.IsNullOrWhiteSpace(disease))
            {
                return null;
            }

            List<int> matchingPrices = new List<int>();

            foreach (Medicine medicine in medicines)
            {
                if (medicine != null &&
                    string.Equals(
                        medicine.Disease,
                        disease,
                        StringComparison.OrdinalIgnoreCase))
                {
                    matchingPrices.Add(medicine.Price);
                }
            }

            if (matchingPrices.Count == 0)
            {
                return null;
            }

            matchingPrices.Sort();
            return matchingPrices.ToArray();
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

    public class Medicine
    {
        public string MedicineName { get; set; }
        public string Batch { get; set; }
        public string Disease { get; set; }
        public int Price { get; set; }

        public Medicine(
            string medicineName,
            string batch,
            string disease,
            int price)
        {
            MedicineName = medicineName;
            Batch = batch;
            Disease = disease;
            Price = price;
        }
    }
}
