using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;

namespace IPA49_Answer
{
    public class Answer
    {
        public static void Main(string[] args)
        {
            int billCount = ReadInt();

            if (billCount < 0)
            {
                throw new ArgumentOutOfRangeException(
                    nameof(billCount),
                    "The number of bills cannot be negative.");
            }

            Bill[] bills = new Bill[billCount];

            for (int i = 0; i < bills.Length; i++)
            {
                int billNo = ReadInt();
                string name = ReadRequiredLine();
                string typeOfConnection = ReadRequiredLine();
                double billAmount = ReadDouble();
                bool status = ReadBoolean();

                bills[i] = new Bill(
                    billNo,
                    name,
                    typeOfConnection,
                    billAmount,
                    status);
            }

            bool requestedStatus = ReadBoolean();
            string requestedConnectionType = ReadRequiredLine();

            Bill[] maximumBills = findBillWithMaxBillAmountBasedOnStatus(
                bills,
                requestedStatus);

            if (maximumBills == null)
            {
                Console.WriteLine("There are no bill with the given status");
            }
            else
            {
                foreach (Bill bill in maximumBills)
                {
                    Console.WriteLine(
                        bill.getBillNo() + "#" + bill.getName());
                }
            }

            int connectionCount = getCountWithTypeOfConnection(
                bills,
                requestedConnectionType);

            if (connectionCount > 0)
            {
                Console.WriteLine(connectionCount);
            }
            else
            {
                Console.WriteLine(
                    "There are no bills with given type of connection");
            }
        }

        // Finds the maximum bill amount only among bills with the requested
        // payment status. Every tie is returned, sorted by bill number.
        public static Bill[] findBillWithMaxBillAmountBasedOnStatus(
            Bill[] bills,
            bool requestedStatus)
        {
            if (bills == null || bills.Length == 0)
            {
                return null;
            }

            bool foundMatchingBill = false;
            double maximumAmount = double.NegativeInfinity;

            foreach (Bill bill in bills)
            {
                if (bill == null || bill.getStatus() != requestedStatus)
                {
                    continue;
                }

                double amount = bill.getBillAmount();

                if (double.IsNaN(amount))
                {
                    continue;
                }

                if (!foundMatchingBill || amount > maximumAmount)
                {
                    maximumAmount = amount;
                    foundMatchingBill = true;
                }
            }

            if (!foundMatchingBill)
            {
                return null;
            }

            List<Bill> maximumBills = new List<Bill>();

            foreach (Bill bill in bills)
            {
                if (bill != null &&
                    bill.getStatus() == requestedStatus &&
                    bill.getBillAmount() == maximumAmount)
                {
                    maximumBills.Add(bill);
                }
            }

            return maximumBills
                .OrderBy(bill => bill.getBillNo())
                .ToArray();
        }

        // Counts exact connection-type matches without considering letter case.
        public static int getCountWithTypeOfConnection(
            Bill[] bills,
            string requestedConnectionType)
        {
            if (bills == null ||
                bills.Length == 0 ||
                requestedConnectionType == null)
            {
                return 0;
            }

            int count = 0;

            foreach (Bill bill in bills)
            {
                if (bill != null &&
                    string.Equals(
                        bill.getTypeOfConnection(),
                        requestedConnectionType,
                        StringComparison.OrdinalIgnoreCase))
                {
                    count++;
                }
            }

            return count;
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

    public class Bill
    {
        private int billNo;
        private string name;
        private string typeOfConnection;
        private double billAmount;
        private bool status;

        public Bill(
            int billNo,
            string name,
            string typeOfConnection,
            double billAmount,
            bool status)
        {
            this.billNo = billNo;
            this.name = name;
            this.typeOfConnection = typeOfConnection;
            this.billAmount = billAmount;
            this.status = status;
        }

        public int getBillNo()
        {
            return billNo;
        }

        public void setBillNo(int billNo)
        {
            this.billNo = billNo;
        }

        public string getName()
        {
            return name;
        }

        public void setName(string name)
        {
            this.name = name;
        }

        public string getTypeOfConnection()
        {
            return typeOfConnection;
        }

        public void setTypeOfConnection(string typeOfConnection)
        {
            this.typeOfConnection = typeOfConnection;
        }

        public double getBillAmount()
        {
            return billAmount;
        }

        public void setBillAmount(double billAmount)
        {
            this.billAmount = billAmount;
        }

        public bool getStatus()
        {
            return status;
        }

        public void setStatus(bool status)
        {
            this.status = status;
        }
    }
}
