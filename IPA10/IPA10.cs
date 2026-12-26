using System;
using System.Globalization;

namespace IPA10
{
    public class MyClass
    {
        private const int EmployeeCount = 4;

        public static void Main(string[] args)
        {
            Employee[] employees = new Employee[EmployeeCount];

            for (int i = 0; i < employees.Length; i++)
            {
                int employeeId = ReadInt();
                string name = ReadRequiredLine();
                string branch = ReadRequiredLine();
                double rating = ReadDouble();
                bool companyTransport = ReadBoolean();

                employees[i] = new Employee(
                    employeeId,
                    name,
                    branch,
                    rating,
                    companyTransport);
            }

            string requestedBranch = ReadRequiredLine();

            int transportCount =
                findCountOfEmployeesUsingCompTransport(employees, requestedBranch);

            if (transportCount > 0)
            {
                Console.WriteLine(transportCount);
            }
            else
            {
                Console.WriteLine("No such Employees");
            }

            Employee secondHighest =
                findEmployeeWithSecondHighestRating(employees);

            if (secondHighest != null)
            {
                Console.WriteLine(secondHighest.EmployeeId);
                Console.WriteLine(secondHighest.Name);
            }
            else
            {
                Console.WriteLine("All Employees using company transport");
            }
        }

        /// <summary>
        /// Counts employees in the requested branch who use company transport.
        /// Branch comparison is case-sensitive, as required by the question.
        /// </summary>
        public static int findCountOfEmployeesUsingCompTransport(
            Employee[] employees,
            string branch)
        {
            if (employees == null || string.IsNullOrEmpty(branch))
            {
                return 0;
            }

            int count = 0;

            foreach (Employee employee in employees)
            {
                if (employee != null &&
                    employee.CompanyTransport &&
                    string.Equals(
                        employee.Branch,
                        branch,
                        StringComparison.Ordinal))
                {
                    count++;
                }
            }

            return count;
        }

        /// <summary>
        /// Returns the employee with the second-highest rating among employees
        /// who do not use company transport. Returns null if fewer than two
        /// eligible employees exist.
        /// </summary>
        public static Employee findEmployeeWithSecondHighestRating(
            Employee[] employees)
        {
            if (employees == null || employees.Length == 0)
            {
                return null;
            }

            Employee highest = null;
            Employee secondHighest = null;

            foreach (Employee employee in employees)
            {
                if (employee == null || employee.CompanyTransport)
                {
                    continue;
                }

                if (highest == null || employee.Rating > highest.Rating)
                {
                    secondHighest = highest;
                    highest = employee;
                }
                else if (secondHighest == null ||
                         employee.Rating > secondHighest.Rating)
                {
                    secondHighest = employee;
                }
            }

            return secondHighest;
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

        private static double ReadDouble()
        {
            return double.Parse(
                ReadRequiredLine().Trim(),
                NumberStyles.Float,
                CultureInfo.InvariantCulture);
        }

        private static bool ReadBoolean()
        {
            return bool.Parse(ReadRequiredLine().Trim());
        }
    }

    public class Employee
    {
        private int employeeId;
        private string name;
        private string branch;
        private double rating;
        private bool companyTransport;

        public Employee(
            int employeeId,
            string name,
            string branch,
            double rating,
            bool companyTransport)
        {
            this.employeeId = employeeId;
            this.name = name;
            this.branch = branch;
            this.rating = rating;
            this.companyTransport = companyTransport;
        }

        public int EmployeeId
        {
            get { return employeeId; }
            set { employeeId = value; }
        }

        public string Name
        {
            get { return name; }
            set { name = value; }
        }

        public string Branch
        {
            get { return branch; }
            set { branch = value; }
        }

        public double Rating
        {
            get { return rating; }
            set { rating = value; }
        }

        public bool CompanyTransport
        {
            get { return companyTransport; }
            set { companyTransport = value; }
        }
    }
}
