using System;
using System.Globalization;

namespace IPA04
{
    /// <summary>
    /// Represents one college record.
    /// Auto-properties provide private backing fields with public getters/setters.
    /// </summary>
    internal sealed class College
    {
        public int Id { get; set; }
        public string Name { get; set; }
        public int ContactNo { get; set; }
        public string Address { get; set; }
        public int PinCode { get; set; }

        public College(int id, string name, int contactNo, string address, int pinCode)
        {
            Id = id;
            Name = name;
            ContactNo = contactNo;
            Address = address;
            PinCode = pinCode;
        }
    }

    internal static class CollegeProgram
    {
        public static void Main()
        {
            int collegeCount = ReadInt();
            College[] colleges = new College[collegeCount];

            for (int i = 0; i < collegeCount; i++)
            {
                int id = ReadInt();
                string name = ReadRequiredLine();
                int contactNo = ReadInt();
                string address = ReadRequiredLine();
                int pinCode = ReadInt();

                colleges[i] = new College(id, name, contactNo, address, pinCode);
            }

            string requestedAddress = ReadRequiredLine();

            College collegeWithMaximumPin = FindCollegeWithMaximumPincode(colleges);
            PrintCollegeOrNotFound(collegeWithMaximumPin);

            College collegeAtAddress = SearchCollegeByAddress(colleges, requestedAddress);
            PrintCollegeOrNotFound(collegeAtAddress);
        }

        /// <summary>
        /// Returns the college with the greatest pincode.
        /// If multiple colleges share the maximum pincode, returns the first one
        /// in the input array. Returns null for an empty array.
        /// </summary>
        public static College FindCollegeWithMaximumPincode(College[] colleges)
        {
            if (colleges == null || colleges.Length == 0)
            {
                return null;
            }

            College maximumCollege = colleges[0];

            for (int i = 1; i < colleges.Length; i++)
            {
                if (colleges[i].PinCode > maximumCollege.PinCode)
                {
                    maximumCollege = colleges[i];
                }
            }

            return maximumCollege;
        }

        /// <summary>
        /// Returns the first college whose address matches the requested address.
        /// The comparison is case-insensitive. Returns null when no address matches.
        /// </summary>
        public static College SearchCollegeByAddress(College[] colleges, string requestedAddress)
        {
            foreach (College college in colleges)
            {
                if (string.Equals(
                    college.Address,
                    requestedAddress,
                    StringComparison.OrdinalIgnoreCase))
                {
                    return college;
                }
            }

            return null;
        }

        private static void PrintCollegeOrNotFound(College college)
        {
            if (college == null)
            {
                Console.WriteLine("No college found with mentioned attribute");
                return;
            }

            Console.WriteLine("id-" + college.Id);
            Console.WriteLine("name-" + college.Name);
            Console.WriteLine("contactNo-" + college.ContactNo);
            Console.WriteLine("address-" + college.Address);
            Console.WriteLine("pincode-" + college.PinCode);
        }

        private static string ReadRequiredLine()
        {
            string line = Console.ReadLine();

            if (line == null)
            {
                throw new InvalidOperationException("Unexpected end of input.");
            }

            return line.Trim();
        }

        private static int ReadInt()
        {
            return int.Parse(ReadRequiredLine(), CultureInfo.InvariantCulture);
        }
    }
}
