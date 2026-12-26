using System;
using System.Globalization;

namespace IPA05
{
    /// <summary>
    /// Represents one motel booking record.
    /// Public properties expose the values while their backing fields remain private.
    /// </summary>
    public sealed class Motel
    {
        public int MotelId { get; set; }
        public string MotelName { get; set; }
        public string DateOfBooking { get; set; }
        public int NoOfRoomsBooked { get; set; }
        public string CabFacility { get; set; }
        public double TotalBill { get; set; }

        public Motel(
            int motelId,
            string motelName,
            string dateOfBooking,
            int noOfRoomsBooked,
            string cabFacility,
            double totalBill)
        {
            MotelId = motelId;
            MotelName = motelName;
            DateOfBooking = dateOfBooking;
            NoOfRoomsBooked = noOfRoomsBooked;
            CabFacility = cabFacility;
            TotalBill = totalBill;
        }
    }

    public static class IPA5
    {
        private const int MotelCount = 4;

        public static void Main()
        {
            Motel[] motels = new Motel[MotelCount];

            // Read each motel in the exact attribute order given in the question.
            for (int i = 0; i < MotelCount; i++)
            {
                int motelId = ReadInt();
                string motelName = ReadRequiredLine();
                string dateOfBooking = ReadRequiredLine();
                int noOfRoomsBooked = ReadInt();
                string cabFacility = ReadRequiredLine();
                double totalBill = ReadDouble();

                motels[i] = new Motel(
                    motelId,
                    motelName,
                    dateOfBooking,
                    noOfRoomsBooked,
                    cabFacility,
                    totalBill);
            }

            string requestedCabFacility = ReadRequiredLine();

            int totalRooms = totalNoOfRoomsBooked(motels, requestedCabFacility);

            if (totalRooms > 0)
            {
                Console.WriteLine(totalRooms.ToString(CultureInfo.InvariantCulture));
            }
            else
            {
                Console.WriteLine("No such rooms booked");
            }
        }

        /// <summary>
        /// Adds the room counts for motels that offer the requested cab facility
        /// and have booked strictly more than five rooms.
        /// Returns zero when no motel satisfies both conditions.
        /// </summary>
        public static int totalNoOfRoomsBooked(Motel[] motels, string check)
        {
            if (motels == null || string.IsNullOrWhiteSpace(check))
            {
                return 0;
            }

            int totalRooms = 0;

            foreach (Motel motel in motels)
            {
                if (motel == null)
                {
                    continue;
                }

                bool cabFacilityMatches = string.Equals(
                    motel.CabFacility,
                    check,
                    StringComparison.OrdinalIgnoreCase);

                if (cabFacilityMatches && motel.NoOfRoomsBooked > 5)
                {
                    totalRooms += motel.NoOfRoomsBooked;
                }
            }

            return totalRooms;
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
            return int.Parse(
                ReadRequiredLine(),
                NumberStyles.Integer,
                CultureInfo.InvariantCulture);
        }

        private static double ReadDouble()
        {
            return double.Parse(
                ReadRequiredLine(),
                NumberStyles.Float,
                CultureInfo.InvariantCulture);
        }
    }
}
