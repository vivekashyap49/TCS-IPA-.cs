using System;
using System.Globalization;

namespace IPA33
{
    public class Solution
    {
        // The supplied IPA33 input format contains four newspaper records.
        private const int NewspaperCount = 4;

        public static void Main(string[] args)
        {
            Newspaper[] newspapers = new Newspaper[NewspaperCount];

            for (int i = 0; i < newspapers.Length; i++)
            {
                int registrationNumber = ReadInt();
                string name = ReadRequiredLine();
                int publicationYear = ReadInt();
                int price = ReadInt();

                newspapers[i] = new Newspaper(
                    registrationNumber,
                    name,
                    publicationYear,
                    price);
            }

            int requestedYear = ReadInt();
            string requestedName = ReadRequiredLine();

            int totalPrice = findTotalPriceByPublicationYear(
                newspapers,
                requestedYear);

            if (totalPrice > 0)
            {
                Console.WriteLine(totalPrice);
            }
            else
            {
                Console.WriteLine(
                    "No Newspaper found with the mentioned attribute");
            }

            Newspaper matchingNewspaper = searchNewspaperByName(
                newspapers,
                requestedName);

            if (matchingNewspaper == null)
            {
                Console.WriteLine(
                    "No Newspaper found with the given name");
            }
            else
            {
                Console.WriteLine(
                    "regNo-" + matchingNewspaper.getRegNo());

                Console.WriteLine(
                    "name-" + matchingNewspaper.getName());

                Console.WriteLine(
                    "publicationYear-" +
                    matchingNewspaper.getPublicationYear());

                Console.WriteLine(
                    "price-" + matchingNewspaper.getPrice());
            }
        }

        // Returns the sum of prices of all newspapers published in the
        // requested year. Returns 0 when the array is null, empty, or has
        // no matching newspaper records.
        public static int findTotalPriceByPublicationYear(
            Newspaper[] newspapers,
            int publicationYear)
        {
            if (newspapers == null || newspapers.Length == 0)
            {
                return 0;
            }

            int totalPrice = 0;

            foreach (Newspaper newspaper in newspapers)
            {
                if (newspaper != null &&
                    newspaper.getPublicationYear() == publicationYear)
                {
                    totalPrice += newspaper.getPrice();
                }
            }

            return totalPrice;
        }

        // Returns the first newspaper whose name matches the requested name.
        // Matching is case-insensitive, consistent with the supplied Java
        // implementation. Returns null when no match exists.
        public static Newspaper searchNewspaperByName(
            Newspaper[] newspapers,
            string name)
        {
            if (newspapers == null || name == null)
            {
                return null;
            }

            foreach (Newspaper newspaper in newspapers)
            {
                if (newspaper != null &&
                    string.Equals(
                        newspaper.getName(),
                        name,
                        StringComparison.OrdinalIgnoreCase))
                {
                    return newspaper;
                }
            }

            return null;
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

    public class Newspaper
    {
        private int regNo;
        private string name;
        private int publicationYear;
        private int price;

        public Newspaper(
            int regNo,
            string name,
            int publicationYear,
            int price)
        {
            this.regNo = regNo;
            this.name = name;
            this.publicationYear = publicationYear;
            this.price = price;
        }

        public int getRegNo()
        {
            return regNo;
        }

        public void setRegNo(int value)
        {
            regNo = value;
        }

        public string getName()
        {
            return name;
        }

        public void setName(string value)
        {
            name = value;
        }

        public int getPublicationYear()
        {
            return publicationYear;
        }

        public void setPublicationYear(int value)
        {
            publicationYear = value;
        }

        public int getPrice()
        {
            return price;
        }

        public void setPrice(int value)
        {
            price = value;
        }
    }
}
