using System;
using System.Globalization;

namespace IPA45_Solution
{
    public class Solution
    {
        public static void Main(string[] args)
        {
            string name = ReadRequiredLine();
            int age = ReadInt();
            double monthlySalary = ReadDouble();

            Employee employee = new Employee(name, age, monthlySalary);

            double yearlySalary = calculateYearlySalary(employee);
            double tax = calculateTax(employee);

            // The statement asks to print both returned values. Do not suppress
            // output when the salary or tax is zero.
            Console.WriteLine(
                "Yearly salary of " + employee.getName() + ": " +
                FormatAmount(yearlySalary));

            Console.WriteLine(
                "Tax to be paid by " + employee.getName() + ": " +
                FormatAmount(tax));
        }

        // The employee's salary field represents monthly salary.
        // Returns 12 months of salary when it is positive; otherwise returns 0.
        public static double calculateYearlySalary(Employee emp)
        {
            if (emp == null || emp.getSalary() <= 0)
            {
                return 0;
            }

            return emp.getSalary() * 12;
        }

        // Calculates progressive tax on annual salary:
        // 10% of the first 50,000;
        // 20% of the next 50,000;
        // 30% of the amount above 100,000.
        public static double calculateTax(Employee emp)
        {
            double yearlySalary = calculateYearlySalary(emp);

            if (yearlySalary <= 0)
            {
                return 0;
            }

            if (yearlySalary <= 50000)
            {
                return yearlySalary * 0.10;
            }

            if (yearlySalary <= 100000)
            {
                return (50000 * 0.10) +
                       ((yearlySalary - 50000) * 0.20);
            }

            return (50000 * 0.10) +
                   (50000 * 0.20) +
                   ((yearlySalary - 100000) * 0.30);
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

        private static string FormatAmount(double amount)
        {
            return amount.ToString(
                "0.0################",
                CultureInfo.InvariantCulture);
        }
    }

    public class Employee
    {
        private string name;
        private int age;
        private double salary;

        public Employee(string name, int age, double salary)
        {
            this.name = name;
            this.age = age;
            this.salary = salary;
        }

        public string getName()
        {
            return name;
        }

        public void setName(string name)
        {
            this.name = name;
        }

        public int getAge()
        {
            return age;
        }

        public void setAge(int age)
        {
            this.age = age;
        }

        public double getSalary()
        {
            return salary;
        }

        public void setSalary(double salary)
        {
            this.salary = salary;
        }
    }
}
