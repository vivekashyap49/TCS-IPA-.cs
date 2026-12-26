using System;
using System.Collections.Generic;
using System.Globalization;

namespace IPA35
{
    public class RemoveCar
    {
        private const int CarCount = 5;

        public static void Main(string[] args)
        {
            Car[] cars = new Car[CarCount];

            for (int i = 0; i < cars.Length; i++)
            {
                int id = ReadInt();
                string name = ReadRequiredLine();
                string fuelType = ReadRequiredLine();

                cars[i] = new Car(id, name, fuelType);
            }

            int idToRemove = ReadInt();

            Car[] updatedCars = RemoveAndRearrange(cars, idToRemove);

            if (updatedCars == null)
            {
                Console.WriteLine("There are no car with given id");
                return;
            }

            foreach (Car car in updatedCars)
            {
                Console.WriteLine(
                    car.getId() + " : " + car.getName());
            }
        }

        // Removes the car with the requested ID and renumbers the remaining
        // cars continuously, starting from the first car's original ID.
        // Returns null only when the requested ID is not found (or the input
        // array has no usable cars).
        public static Car[] RemoveAndRearrange(Car[] cars, int id)
        {
            if (cars == null || cars.Length == 0)
            {
                return null;
            }

            Car firstCar = null;
            foreach (Car car in cars)
            {
                if (car != null)
                {
                    firstCar = car;
                    break;
                }
            }

            if (firstCar == null)
            {
                return null;
            }

            int firstId = firstCar.getId();
            bool removed = false;
            List<Car> remainingCars = new List<Car>();

            foreach (Car car in cars)
            {
                if (car == null)
                {
                    continue;
                }

                if (car.getId() == id)
                {
                    removed = true;
                    continue;
                }

                // Preserve the original relative order of all retained cars.
                remainingCars.Add(car);
            }

            if (!removed)
            {
                return null;
            }

            // Renumber only after confirming that a matching car was removed.
            // A successful removal may legitimately leave an empty array.
            for (int i = 0; i < remainingCars.Count; i++)
            {
                remainingCars[i].setId(firstId + i);
            }

            return remainingCars.ToArray();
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

    public class Car
    {
        private int id;
        private string name;
        private string type;

        public Car(int id, string name, string type)
        {
            this.id = id;
            this.name = name;
            this.type = type;
        }

        public int getId()
        {
            return id;
        }

        public void setId(int value)
        {
            id = value;
        }

        public string getName()
        {
            return name;
        }

        public void setName(string value)
        {
            name = value;
        }

        public string getType()
        {
            return type;
        }

        public void setType(string value)
        {
            type = value;
        }
    }
}
