using System;
using System.Globalization;
using System.Linq;

namespace IPA31
{
    public class Music_IPA
    {
        private const int MusicCount = 4;

        public static void Main(string[] args)
        {
            Music[] music = new Music[MusicCount];

            for (int i = 0; i < music.Length; i++)
            {
                int playlistNo = ReadInt();
                string type = ReadRequiredLine();
                int count = ReadInt();
                double duration = ReadDouble();

                music[i] = new Music(playlistNo, type, count, duration);
            }

            int minimumCount = ReadInt();
            double minimumDuration = ReadDouble();

            int averageCount = findAvgOfCount(music, minimumCount);

            if (averageCount != 0)
            {
                Console.WriteLine(averageCount);
            }
            else
            {
                Console.WriteLine("No playlist found.");
            }

            Music[] sortedMusic = sortTypeByDuration(music, minimumDuration);

            if (sortedMusic == null)
            {
                Console.WriteLine("No playlist found with mentioned attribute.");
                return;
            }

            foreach (Music item in sortedMusic)
            {
                Console.WriteLine(item.getType());
            }
        }

        // Returns the integer average of count values strictly above minimumCount.
        // Returns 0 when no playlist satisfies the condition.
        public static int findAvgOfCount(Music[] music, int minimumCount)
        {
            if (music == null)
            {
                return 0;
            }

            long totalCount = 0;
            int matchingPlaylists = 0;

            foreach (Music item in music)
            {
                if (item != null && item.getCount() > minimumCount)
                {
                    totalCount += item.getCount();
                    matchingPlaylists++;
                }
            }

            if (matchingPlaylists == 0)
            {
                return 0;
            }

            // Integer division is intentional: the question asks for an int average.
            return (int)(totalCount / matchingPlaylists);
        }

        // Returns Music objects with duration strictly above minimumDuration,
        // sorted in ascending duration order. Returns null when none qualify.
        public static Music[] sortTypeByDuration(
            Music[] music, double minimumDuration)
        {
            if (music == null)
            {
                return null;
            }

            Music[] result = music
                .Where(item => item != null &&
                               item.getDuration() > minimumDuration)
                .OrderBy(item => item.getDuration())
                .ToArray();

            return result.Length == 0 ? null : result;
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

    public class Music
    {
        private int playListNo;
        private string type;
        private int count;
        private double duration;

        public Music(int playListNo, string type, int count, double duration)
        {
            this.playListNo = playListNo;
            this.type = type;
            this.count = count;
            this.duration = duration;
        }

        public int getPNo() { return playListNo; }
        public void setPNo(int value) { playListNo = value; }

        public string getType() { return type; }
        public void setType(string value) { type = value; }

        public int getCount() { return count; }
        public void setCount(int value) { count = value; }

        public double getDuration() { return duration; }
        public void setDuration(double value) { duration = value; }
    }
}