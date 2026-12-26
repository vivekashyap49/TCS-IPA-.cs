using System;
using System.Collections.Generic;
using System.Globalization;

namespace IPA24
{
    public class Solution
    {
        private const int InventoryCount = 4;

        public static void Main(string[] args)
        {
            Inventory[] inventory = new Inventory[InventoryCount];

            for (int i = 0; i < inventory.Length; i++)
            {
                string id = ReadRequiredLine();
                int maximumQuantity = ReadInt();
                int currentQuantity = ReadInt();
                int threshold = ReadInt();

                inventory[i] = new Inventory(
                    id, maximumQuantity, currentQuantity, threshold);
            }

            int limit = ReadInt();
            Inventory[] replenishmentList = Replenish(inventory, limit);

            if (replenishmentList == null)
            {
                return;
            }

            foreach (Inventory item in replenishmentList)
            {
                string status;

                if (item.getTh() > 75)
                {
                    status = "Critical Filling";
                }
                else if (item.getTh() >= 50)
                {
                    status = "Moderate Filling";
                }
                else
                {
                    status = "Non-Critical Filling";
                }

                Console.WriteLine(item.getId() + " " + status);
            }
        }

        public static Inventory[] Replenish(Inventory[] inventory, int limit)
        {
            if (inventory == null)
            {
                return null;
            }

            List<Inventory> eligibleItems = new List<Inventory>();

            foreach (Inventory item in inventory)
            {
                if (item != null && limit >= item.getTh())
                {
                    eligibleItems.Add(item);
                }
            }

            return eligibleItems.Count == 0 ? null : eligibleItems.ToArray();
        }

        private static string ReadRequiredLine()
        {
            string value = Console.ReadLine();

            if (value == null)
            {
                throw new InvalidOperationException("Unexpected end of input.");
            }

            return value.Trim();
        }

        private static int ReadInt()
        {
            return int.Parse(
                ReadRequiredLine(),
                NumberStyles.Integer,
                CultureInfo.InvariantCulture);
        }
    }

    public class Inventory
    {
        private string id;
        private int max;
        private int cur;
        private int th;

        public Inventory(string id, int max, int cur, int th)
        {
            this.id = id;
            this.max = max;
            this.cur = cur;
            this.th = th;
        }

        public string getId() { return id; }
        public void setId(string value) { id = value; }

        public int getMax() { return max; }
        public void setMax(int value) { max = value; }

        public int getCur() { return cur; }
        public void setCur(int value) { cur = value; }

        public int getTh() { return th; }
        public void setTh(int value) { th = value; }
    }
}