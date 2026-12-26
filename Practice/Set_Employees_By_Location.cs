using System;
using System.Collections.Generic;

namespace Practice_Set_Employees_By_Location
{
    public class Set_Employees_By_Location
    {
        public static void Main(string[] args)
        {
            Console.Write("Number of Employee: ");

            if (!int.TryParse(Console.ReadLine(), out int count) || count < 0)
            {
                Console.WriteLine("Invalid employee count");
                return;
            }

            Dictionary<string, List<string>> employeesByCity =
                new Dictionary<string, List<string>>(StringComparer.Ordinal);
            List<string> cityOrder = new List<string>();

            for (int i = 0; i < count; i++)
            {
                Console.Write((i + 1) + "> Enter name: ");
                string name = Console.ReadLine() ?? string.Empty;

                Console.Write("Enter city: ");
                string city = Console.ReadLine() ?? string.Empty;

                if (!employeesByCity.TryGetValue(city, out List<string> employees))
                {
                    employees = new List<string>();
                    employeesByCity[city] = employees;
                    cityOrder.Add(city);
                }

                employees.Add(name);
            }

            foreach (string city in cityOrder)
            {
                Console.WriteLine(
                    city + ": " + string.Join(",", employeesByCity[city]));
            }
        }
    }
}