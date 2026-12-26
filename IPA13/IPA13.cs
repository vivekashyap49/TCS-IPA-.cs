using System;
using System.Globalization;

namespace IPA13
{
    public class Solution
    {
        private const int CarCount = 4;

        public static void Main(string[] args)
        {
            AutonomousCar[] cars = new AutonomousCar[CarCount];

            for (int i = 0; i < cars.Length; i++)
            {
                int carId = ReadInt();
                string brand = ReadRequiredLine();
                int testsConducted = ReadInt();
                int testsPassed = ReadInt();
                string environment = ReadRequiredLine();

                cars[i] = new AutonomousCar(
                    carId,
                    brand,
                    testsConducted,
                    testsPassed,
                    environment);
            }

            string requestedEnvironment = ReadRequiredLine();
            string requestedBrand = ReadRequiredLine();

            int totalTestsPassed = findTestPassedByEnv(
                cars,
                requestedEnvironment);

            if (totalTestsPassed > 0)
            {
                Console.WriteLine(totalTestsPassed);
            }
            else
            {
                Console.WriteLine(
                    "There are no tests passed in this particular environment");
            }

            AutonomousCar matchingCar = updateCarGrade(cars, requestedBrand);

            if (matchingCar == null)
            {
                Console.WriteLine(
                    "No Car is available with the specified brand");
            }
            else
            {
                Console.WriteLine(matchingCar.Brand + "::" + matchingCar.Grade);
            }
        }

        /// <summary>
        /// Returns the sum of tests passed by cars in the requested environment.
        /// Environment matching is case-insensitive. Returns zero when no
        /// matching cars are found.
        /// </summary>
        public static int findTestPassedByEnv(
            AutonomousCar[] cars,
            string environment)
        {
            if (cars == null || string.IsNullOrWhiteSpace(environment))
            {
                return 0;
            }

            int totalTestsPassed = 0;

            foreach (AutonomousCar car in cars)
            {
                if (car != null &&
                    string.Equals(
                        car.Environment,
                        environment,
                        StringComparison.OrdinalIgnoreCase))
                {
                    totalTestsPassed += car.NoOfTestsPassed;
                }
            }

            return totalTestsPassed;
        }

        /// <summary>
        /// Finds the first car whose brand matches the requested brand,
        /// assigns its grade, and returns that car. Returns null if no
        /// matching car exists or its rating cannot be calculated.
        /// Brand matching is case-insensitive.
        /// </summary>
        public static AutonomousCar updateCarGrade(
            AutonomousCar[] cars,
            string brand)
        {
            if (cars == null || string.IsNullOrWhiteSpace(brand))
            {
                return null;
            }

            foreach (AutonomousCar car in cars)
            {
                if (car == null ||
                    !string.Equals(
                        car.Brand,
                        brand,
                        StringComparison.OrdinalIgnoreCase))
                {
                    continue;
                }

                // A rating cannot be calculated when no tests were conducted.
                if (car.NoOfTestsConducted <= 0)
                {
                    return null;
                }

                // Use long to prevent overflow during multiplication by 100.
                long rating = (long)car.NoOfTestsPassed * 100 /
                              car.NoOfTestsConducted;

                car.Grade = rating >= 80 ? "A1" : "B2";
                return car;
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

    public class AutonomousCar
    {
        public int CarId { get; set; }
        public string Brand { get; set; }
        public int NoOfTestsConducted { get; set; }
        public int NoOfTestsPassed { get; set; }
        public string Environment { get; set; }
        public string Grade { get; set; }

        public AutonomousCar(
            int carId,
            string brand,
            int noOfTestsConducted,
            int noOfTestsPassed,
            string environment)
        {
            CarId = carId;
            Brand = brand;
            NoOfTestsConducted = noOfTestsConducted;
            NoOfTestsPassed = noOfTestsPassed;
            Environment = environment;
            Grade = string.Empty;
        }
    }
}
