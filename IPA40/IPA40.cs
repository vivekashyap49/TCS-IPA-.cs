using System;
using System.Globalization;

namespace IPA40_IPA40
{
    public class IPA40
    {
        private const int CarCount = 4;
        private const string NoCarMessage = "Sorry - No car is available";

        public static void Main(string[] args)
        {
            Car[] cars = new Car[CarCount];

            for (int i = 0; i < cars.Length; i++)
            {
                string make = ReadRequiredLine();
                string model = ReadRequiredLine();
                int year = ReadInt();
                double price = ReadDouble();

                cars[i] = new Car(make, model, year, price);
            }

            string searchMake = ReadRequiredLine();
            string searchModel = ReadRequiredLine();

            Car mostExpensiveCar = findMostExpensiveCar(cars);

            if (mostExpensiveCar != null)
            {
                Console.WriteLine(mostExpensiveCar.getMake());
                Console.WriteLine(mostExpensiveCar.getModel());

                // Preserve the order used by the original Java program and sample:
                // price first, then year (the prose description reverses these two).
                Console.WriteLine(FormatPrice(mostExpensiveCar.getPrice()));
                Console.WriteLine(mostExpensiveCar.getYear());
            }
            else
            {
                Console.WriteLine(NoCarMessage);
            }

            Car matchingCar = getCarByMakeAndModel(
                cars,
                searchMake,
                searchModel);

            if (matchingCar != null)
            {
                Console.WriteLine(matchingCar.getYear());
                Console.WriteLine(FormatPrice(matchingCar.getPrice()));
            }
            else
            {
                Console.WriteLine(NoCarMessage);
            }
        }

        // Returns the highest-priced car without changing the input array.
        // If multiple cars share the highest price, the first one is retained.
        public static Car findMostExpensiveCar(Car[] cars)
        {
            if (cars == null || cars.Length == 0)
            {
                return null;
            }

            Car mostExpensiveCar = null;

            foreach (Car car in cars)
            {
                if (car == null)
                {
                    continue;
                }

                if (mostExpensiveCar == null ||
                    car.getPrice() > mostExpensiveCar.getPrice())
                {
                    mostExpensiveCar = car;
                }
            }

            return mostExpensiveCar;
        }

        // Returns the first car matching both make and model, ignoring case.
        public static Car getCarByMakeAndModel(
            Car[] cars,
            string make,
            string model)
        {
            if (cars == null || make == null || model == null)
            {
                return null;
            }

            foreach (Car car in cars)
            {
                if (car == null)
                {
                    continue;
                }

                bool makeMatches = string.Equals(
                    car.getMake(),
                    make,
                    StringComparison.OrdinalIgnoreCase);

                bool modelMatches = string.Equals(
                    car.getModel(),
                    model,
                    StringComparison.OrdinalIgnoreCase);

                if (makeMatches && modelMatches)
                {
                    return car;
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

        private static double ReadDouble()
        {
            return double.Parse(
                ReadRequiredLine().Trim(),
                NumberStyles.Float,
                CultureInfo.InvariantCulture);
        }

        // Match the sample's decimal representation for whole-number prices:
        // 1250000 becomes 1250000.0 rather than 1250000.
        private static string FormatPrice(double price)
        {
            return price.ToString(
                "0.0################",
                CultureInfo.InvariantCulture);
        }
    }

    public class Car
    {
        private string make;
        private string model;
        private int year;
        private double price;

        public Car(string make, string model, int year, double price)
        {
            this.make = make;
            this.model = model;
            this.year = year;
            this.price = price;
        }

        public string getMake()
        {
            return make;
        }

        public void setMake(string make)
        {
            this.make = make;
        }

        public string getModel()
        {
            return model;
        }

        public void setModel(string model)
        {
            this.model = model;
        }

        public int getYear()
        {
            return year;
        }

        public void setYear(int year)
        {
            this.year = year;
        }

        public double getPrice()
        {
            return price;
        }

        public void setPrice(double price)
        {
            this.price = price;
        }
    }
}
