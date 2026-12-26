using System;
using System.Globalization;

namespace IPA8
{
    public class Solution
    {
        private const int HotelCount = 4;

        public static void Main(string[] args)
        {
            Hotel[] hotels = new Hotel[HotelCount];

            for (int i = 0; i < hotels.Length; i++)
            {
                int hotelId = ReadInt();
                string hotelName = ReadRequiredLine();
                string dateOfBooking = ReadRequiredLine();
                int noOfRoomsBooked = ReadInt();
                string wifiFacility = ReadRequiredLine();
                double totalBill = ReadDouble();

                hotels[i] = new Hotel(
                    hotelId,
                    hotelName,
                    dateOfBooking,
                    noOfRoomsBooked,
                    wifiFacility,
                    totalBill);
            }

            string month = ReadRequiredLine();
            string wifiOption = ReadRequiredLine();

            int roomsBooked = noOfRoomsBookedInGivenMonth(hotels, month);

            if (roomsBooked > 0)
            {
                Console.WriteLine(roomsBooked);
            }
            else
            {
                Console.WriteLine("No rooms booked in the given month");
            }

            Hotel secondHighestBillHotel = searchHotelByWifiOption(hotels, wifiOption);

            if (secondHighestBillHotel != null)
            {
                Console.WriteLine(secondHighestBillHotel.HotelId);
            }
            else
            {
                Console.WriteLine("No such option available");
            }
        }

        /// <summary>
        /// Returns the total rooms booked in the requested month.
        /// The month is compared with the month token in dd-mon-yyyy.
        /// </summary>
        public static int noOfRoomsBookedInGivenMonth(Hotel[] hotels, string month)
        {
            if (hotels == null || string.IsNullOrWhiteSpace(month))
            {
                return 0;
            }

            int totalRooms = 0;

            foreach (Hotel hotel in hotels)
            {
                if (hotel == null || !IsBookingInMonth(hotel.DateOfBooking, month))
                {
                    continue;
                }

                totalRooms += hotel.NoOfRoomsBooked;
            }

            return totalRooms;
        }

        /// <summary>
        /// Returns the Hotel with the second-highest total bill among
        /// hotels whose Wi-Fi option matches the requested option.
        /// Returns null when fewer than two hotels match.
        /// </summary>
        public static Hotel searchHotelByWifiOption(Hotel[] hotels, string wifiOption)
        {
            if (hotels == null || string.IsNullOrWhiteSpace(wifiOption))
            {
                return null;
            }

            Hotel highestBillHotel = null;
            Hotel secondHighestBillHotel = null;

            foreach (Hotel hotel in hotels)
            {
                if (hotel == null ||
                    !string.Equals(
                        hotel.WifiFacility?.Trim(),
                        wifiOption.Trim(),
                        StringComparison.OrdinalIgnoreCase))
                {
                    continue;
                }

                if (highestBillHotel == null || hotel.TotalBill > highestBillHotel.TotalBill)
                {
                    secondHighestBillHotel = highestBillHotel;
                    highestBillHotel = hotel;
                }
                else if (secondHighestBillHotel == null ||
                         hotel.TotalBill > secondHighestBillHotel.TotalBill)
                {
                    secondHighestBillHotel = hotel;
                }
            }

            return secondHighestBillHotel;
        }

        private static bool IsBookingInMonth(string dateOfBooking, string month)
        {
            if (string.IsNullOrWhiteSpace(dateOfBooking))
            {
                return false;
            }

            string[] dateParts = dateOfBooking.Split('-');

            return dateParts.Length == 3 &&
                   string.Equals(
                       dateParts[1].Trim(),
                       month.Trim(),
                       StringComparison.OrdinalIgnoreCase);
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
                NumberStyles.Float | NumberStyles.AllowThousands,
                CultureInfo.InvariantCulture);
        }
    }

    public class Hotel
    {
        private int hotelId;
        private string hotelName;
        private string dateOfBooking;
        private int noOfRoomsBooked;
        private string wifiFacility;
        private double totalBill;

        public Hotel(
            int hotelId,
            string hotelName,
            string dateOfBooking,
            int noOfRoomsBooked,
            string wifiFacility,
            double totalBill)
        {
            this.hotelId = hotelId;
            this.hotelName = hotelName;
            this.dateOfBooking = dateOfBooking;
            this.noOfRoomsBooked = noOfRoomsBooked;
            this.wifiFacility = wifiFacility;
            this.totalBill = totalBill;
        }

        public int HotelId
        {
            get { return hotelId; }
            set { hotelId = value; }
        }

        public string HotelName
        {
            get { return hotelName; }
            set { hotelName = value; }
        }

        public string DateOfBooking
        {
            get { return dateOfBooking; }
            set { dateOfBooking = value; }
        }

        public int NoOfRoomsBooked
        {
            get { return noOfRoomsBooked; }
            set { noOfRoomsBooked = value; }
        }

        public string WifiFacility
        {
            get { return wifiFacility; }
            set { wifiFacility = value; }
        }

        public double TotalBill
        {
            get { return totalBill; }
            set { totalBill = value; }
        }
    }
}