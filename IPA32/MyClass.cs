using System;
using System.Globalization;

namespace IPA32
{
    public class MyClass
    {
        // The supplied question's sample contains four agency records.
        // The original Java main method accidentally reads only three.
        private const int AgencyCount = 4;

        public static void Main(string[] args)
        {
            TravelAgencies[] agencies = new TravelAgencies[AgencyCount];

            for (int i = 0; i < agencies.Length; i++)
            {
                int registrationNumber = ReadInt();
                string agencyName = ReadRequiredLine();
                string packageType = ReadRequiredLine();
                int price = ReadInt();
                bool flightFacility = ReadBool();

                agencies[i] = new TravelAgencies(
                    registrationNumber,
                    agencyName,
                    packageType,
                    price,
                    flightFacility);
            }

            int highestPackagePrice =
                findAgencyWithHighestPackagePrice(agencies);

            Console.WriteLine(highestPackagePrice);

            int searchRegistrationNumber = ReadInt();
            string searchPackageType = ReadRequiredLine();

            TravelAgencies matchingAgency =
                agencyDetailsForGivenIdAndType(
                    agencies,
                    searchRegistrationNumber,
                    searchPackageType);

            // The question does not specify a message when no agency matches.
            // Therefore, print agency details only when a result is returned.
            if (matchingAgency != null)
            {
                Console.WriteLine(
                    matchingAgency.getAgencyName() + ":" +
                    matchingAgency.getPrice());
            }
        }

        // Returns the greatest package price in the supplied array.
        // Returns 0 for a null or empty array.
        public static int findAgencyWithHighestPackagePrice(
            TravelAgencies[] agencies)
        {
            if (agencies == null || agencies.Length == 0)
            {
                return 0;
            }

            int highestPrice = int.MinValue;
            bool foundAgency = false;

            foreach (TravelAgencies agency in agencies)
            {
                if (agency == null)
                {
                    continue;
                }

                if (!foundAgency || agency.getPrice() > highestPrice)
                {
                    highestPrice = agency.getPrice();
                    foundAgency = true;
                }
            }

            return foundAgency ? highestPrice : 0;
        }

        // Returns the first agency that has flight facility, the requested
        // registration number, and the requested package type.
        // Package-type matching is case-insensitive.
        public static TravelAgencies agencyDetailsForGivenIdAndType(
            TravelAgencies[] agencies,
            int registrationNumber,
            string packageType)
        {
            if (agencies == null || packageType == null)
            {
                return null;
            }

            foreach (TravelAgencies agency in agencies)
            {
                if (agency == null)
                {
                    continue;
                }

                bool flightAvailable = agency.getFlightFacility();
                bool registrationMatches =
                    agency.getRegno() == registrationNumber;
                bool packageTypeMatches = string.Equals(
                    agency.getPackageType(),
                    packageType,
                    StringComparison.OrdinalIgnoreCase);

                if (flightAvailable &&
                    registrationMatches &&
                    packageTypeMatches)
                {
                    return agency;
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

            return value.Trim();
        }

        private static int ReadInt()
        {
            return int.Parse(
                ReadRequiredLine(),
                NumberStyles.Integer,
                CultureInfo.InvariantCulture);
        }

        private static bool ReadBool()
        {
            return bool.Parse(ReadRequiredLine());
        }
    }

    public class TravelAgencies
    {
        private int regno;
        private string agencyName;
        private string packageType;
        private int price;
        private bool flightFacility;

        public TravelAgencies(
            int regno,
            string agencyName,
            string packageType,
            int price,
            bool flightFacility)
        {
            this.regno = regno;
            this.agencyName = agencyName;
            this.packageType = packageType;
            this.price = price;
            this.flightFacility = flightFacility;
        }

        public int getRegno() { return regno; }
        public void setRegno(int value) { regno = value; }

        public string getAgencyName() { return agencyName; }
        public void setAgencyName(string value) { agencyName = value; }

        public string getPackageType() { return packageType; }
        public void setPackageType(string value) { packageType = value; }

        public int getPrice() { return price; }
        public void setPrice(int value) { price = value; }

        public bool getFlightFacility() { return flightFacility; }
        public void setFlightFacility(bool value) { flightFacility = value; }
    }
}