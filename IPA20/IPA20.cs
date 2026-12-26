using System;
using System.Globalization;
using System.Linq;

namespace IPA20
{
    public class MyClass
    {
        private const int EngineCount = 4;

        public static void Main(string[] args)
        {
            Engine[] engines = new Engine[EngineCount];

            for (int i = 0; i < engines.Length; i++)
            {
                int id = ReadInt();
                string name = ReadRequiredLine();
                string type = ReadRequiredLine();
                double price = ReadDouble();

                engines[i] = new Engine(id, name, type, price);
            }

            string requestedType = ReadRequiredLine();
            string requestedName = ReadRequiredLine();

            double averagePrice =
                findAvgEnginePriceByType(engines, requestedType);

            if (averagePrice > 0)
            {
                Console.WriteLine(averagePrice.ToString("G", CultureInfo.InvariantCulture));
            }
            else
            {
                Console.WriteLine("There are no engine with given type");
            }

            Engine[] matchingEngines = searchEngineByName(engines, requestedName);

            if (matchingEngines == null)
            {
                Console.WriteLine("There are no engine with the given name");
                return;
            }

            foreach (Engine engine in matchingEngines)
            {
                Console.WriteLine(engine.EngineId);
            }
        }

        public static double findAvgEnginePriceByType(Engine[] engines, string type)
        {
            if (engines == null || type == null)
            {
                return 0;
            }

            double totalPrice = 0;
            int matchingCount = 0;

            foreach (Engine engine in engines)
            {
                if (engine != null &&
                    string.Equals(
                        engine.EngineType,
                        type,
                        StringComparison.OrdinalIgnoreCase))
                {
                    totalPrice += engine.EnginePrice;
                    matchingCount++;
                }
            }

            return matchingCount == 0 ? 0 : totalPrice / matchingCount;
        }

        public static Engine[] searchEngineByName(Engine[] engines, string name)
        {
            if (engines == null || name == null)
            {
                return null;
            }

            Engine[] matches = engines
                .Where(engine =>
                    engine != null &&
                    string.Equals(
                        engine.EngineName,
                        name,
                        StringComparison.OrdinalIgnoreCase))
                .OrderBy(engine => engine.EngineId)
                .ToArray();

            return matches.Length == 0 ? null : matches;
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

        private static double ReadDouble()
        {
            return double.Parse(
                ReadRequiredLine(),
                NumberStyles.Float,
                CultureInfo.InvariantCulture);
        }
    }

    public class Engine
    {
        public int EngineId { get; private set; }
        public string EngineName { get; private set; }
        public string EngineType { get; private set; }
        public double EnginePrice { get; private set; }

        public Engine(int engineId, string engineName, string engineType, double enginePrice)
        {
            EngineId = engineId;
            EngineName = engineName;
            EngineType = engineType;
            EnginePrice = enginePrice;
        }

        public int getId() { return EngineId; }
        public void setId(int value) { EngineId = value; }

        public string getName() { return EngineName; }
        public void setName(string value) { EngineName = value; }

        public string getType() { return EngineType; }
        public void setType(string value) { EngineType = value; }

        public double getPrice() { return EnginePrice; }
        public void setPrice(double value) { EnginePrice = value; }
    }
}