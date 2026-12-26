using System;
using System.Collections.Generic;
using System.Globalization;

namespace Practice_Company_Employee_Answer
{
    public class Answer
    {
        public static void Main(string[] args)
        {
            Console.Write("Enter company name: ");
            string companyName = ReadRequiredLine();

            Console.Write("Enter number of employees: ");
            if (!int.TryParse(
                ReadRequiredLine().Trim(),
                NumberStyles.Integer,
                CultureInfo.InvariantCulture,
                out int employeeCount) ||
                employeeCount < 0)
            {
                Console.WriteLine("Invalid employee count");
                return;
            }

            Employee[] employees = new Employee[employeeCount];

            Console.WriteLine("Enter employee details: ");
            for (int i = 0; i < employeeCount; i++)
            {
                Console.WriteLine("Employee " + (i + 1) + ":");

                Console.Write("Enter id: ");
                int id = ReadIntLine();

                Console.Write("Enter name: ");
                string name = ReadRequiredLine();

                Console.Write("Enter designation: ");
                string designation = ReadRequiredLine();

                Console.Write("Enter salary: ");
                double salary = ReadDoubleLine();

                employees[i] = new Employee(id, name, designation, salary);
            }

            Company company = new Company(companyName, employees, employeeCount);

            Console.WriteLine(
                "Average salary: " + FormatDouble(company.getAverageSalary()));
            Console.WriteLine(
                "Max salary: " + FormatDouble(company.getMaxSalary()));

            Console.Write("Employees with designation: ");
            string requestedDesignation = ReadRequiredLine();

            Employee[] matchingEmployees =
                company.getEmployeesByDesignation(requestedDesignation);

            if (matchingEmployees != null)
            {
                foreach (Employee employee in matchingEmployees)
                {
                    Console.WriteLine(
                        "ID: " + employee.getId() +
                        ", Name: " + employee.getName() +
                        ", Designation: " + employee.getDesignation() +
                        ", Salary: " + FormatDouble(employee.getSalary()));
                }
            }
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

        private static int ReadIntLine()
        {
            return int.Parse(
                ReadRequiredLine().Trim(),
                NumberStyles.Integer,
                CultureInfo.InvariantCulture);
        }

        private static double ReadDoubleLine()
        {
            return double.Parse(
                ReadRequiredLine().Trim(),
                NumberStyles.Float,
                CultureInfo.InvariantCulture);
        }

        private static string FormatDouble(double value)
        {
            return value.ToString("0.0################", CultureInfo.InvariantCulture);
        }
    }

    public class Employee
    {
        private int id;
        private string name;
        private string designation;
        private double salary;

        public Employee(int id, string name, string designation, double salary)
        {
            this.id = id;
            this.name = name;
            this.designation = designation;
            this.salary = salary;
        }

        public int getId() { return id; }
        public void setId(int value) { id = value; }

        public string getName() { return name; }
        public void setName(string value) { name = value; }

        public string getDesignation() { return designation; }
        public void setDesignation(string value) { designation = value; }

        public double getSalary() { return salary; }
        public void setSalary(double value) { salary = value; }
    }

    public class Company
    {
        private string companyName;
        private Employee[] employees;
        private int numEmployees;

        public Company(string companyName, Employee[] employees, int numEmployees)
        {
            this.companyName = companyName;
            this.employees = employees ?? Array.Empty<Employee>();
            this.numEmployees = Math.Max(0, Math.Min(numEmployees, this.employees.Length));
        }

        public double getAverageSalary()
        {
            double total = 0;
            int count = 0;

            for (int i = 0; i < numEmployees; i++)
            {
                if (employees[i] == null)
                {
                    continue;
                }

                total += employees[i].getSalary();
                count++;
            }

            return count == 0 ? 0 : total / count;
        }

        public double getMaxSalary()
        {
            bool found = false;
            double maximum = double.NegativeInfinity;

            for (int i = 0; i < numEmployees; i++)
            {
                if (employees[i] == null)
                {
                    continue;
                }

                if (!found || employees[i].getSalary() > maximum)
                {
                    maximum = employees[i].getSalary();
                    found = true;
                }
            }

            return found ? maximum : 0;
        }

        public Employee[] getEmployeesByDesignation(string requestedDesignation)
        {
            if (string.IsNullOrEmpty(requestedDesignation))
            {
                return null;
            }

            List<Employee> matching = new List<Employee>();

            for (int i = 0; i < numEmployees; i++)
            {
                Employee employee = employees[i];

                if (employee != null &&
                    string.Equals(
                        employee.getDesignation(),
                        requestedDesignation,
                        StringComparison.OrdinalIgnoreCase))
                {
                    matching.Add(employee);
                }
            }

            return matching.Count == 0 ? null : matching.ToArray();
        }
    }
}