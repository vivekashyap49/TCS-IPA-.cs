using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;

namespace IPA37
{
    public class MyClass
    {
        private const int SongCount = 5;

        public static void Main(string[] args)
        {
            Song[] songs = new Song[SongCount];

            for (int i = 0; i < songs.Length; i++)
            {
                int id = ReadInt();
                string title = ReadRequiredLine();
                string artist = ReadRequiredLine();
                double duration = ReadDouble();

                songs[i] = new Song(id, title, artist, duration);
            }

            string artistForTotal = ReadRequiredLine();
            string artistForListing = ReadRequiredLine();

            double totalDuration = findSongDurationForArtist(
                songs,
                artistForTotal);

            if (totalDuration > 0)
            {
                Console.WriteLine(
                    totalDuration.ToString(
                        "0.0################",
                        CultureInfo.InvariantCulture));
            }
            else
            {
                Console.WriteLine(
                    "There are no songs with given artist");
            }

            Song[] matchingSongs = getSongsInAscendingOrder(
                songs,
                artistForListing);

            if (matchingSongs == null)
            {
                Console.WriteLine(
                    "There are no songs with given artist");
                return;
            }

            foreach (Song song in matchingSongs)
            {
                Console.WriteLine(song.getId());
                Console.WriteLine(song.getTitle());
            }
        }

        // Returns the total duration of all songs by the requested artist.
        // Artist matching is case-insensitive.
        public static double findSongDurationForArtist(
            Song[] songs,
            string artist)
        {
            if (songs == null || artist == null)
            {
                return 0;
            }

            double totalDuration = 0;

            foreach (Song song in songs)
            {
                if (song != null &&
                    string.Equals(
                        song.getArtist(),
                        artist,
                        StringComparison.OrdinalIgnoreCase))
                {
                    totalDuration += song.getDuration();
                }
            }

            return totalDuration;
        }

        // Returns all songs by the requested artist in ascending duration
        // order. LINQ OrderBy is stable, so equal durations retain input order.
        public static Song[] getSongsInAscendingOrder(
            Song[] songs,
            string artist)
        {
            if (songs == null || artist == null)
            {
                return null;
            }

            List<Song> matchingSongs = new List<Song>();

            foreach (Song song in songs)
            {
                if (song != null &&
                    string.Equals(
                        song.getArtist(),
                        artist,
                        StringComparison.OrdinalIgnoreCase))
                {
                    matchingSongs.Add(song);
                }
            }

            if (matchingSongs.Count == 0)
            {
                return null;
            }

            return matchingSongs
                .OrderBy(song => song.getDuration())
                .ToArray();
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

        private static double ReadDouble()
        {
            return double.Parse(
                ReadRequiredLine().Trim(),
                NumberStyles.Float,
                CultureInfo.InvariantCulture);
        }
    }

    public class Song
    {
        private int id;
        private string title;
        private string artist;
        private double duration;

        public Song(int id, string title, string artist, double duration)
        {
            this.id = id;
            this.title = title;
            this.artist = artist;
            this.duration = duration;
        }

        public int getId()
        {
            return id;
        }

        public void setId(int value)
        {
            id = value;
        }

        public string getTitle()
        {
            return title;
        }

        public void setTitle(string value)
        {
            title = value;
        }

        public string getArtist()
        {
            return artist;
        }

        public void setArtist(string value)
        {
            artist = value;
        }

        public double getDuration()
        {
            return duration;
        }

        public void setDuration(double value)
        {
            duration = value;
        }
    }
}
