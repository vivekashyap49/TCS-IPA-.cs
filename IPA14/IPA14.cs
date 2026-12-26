using System;
using System.Collections.Generic;
using System.Globalization;

namespace IPA14
{
    public class Solution
    {
        private const int MovieCount = 4;
        private const int HighBudgetThreshold = 80000000;

        public static void Main(string[] args)
        {
            Movie[] movies = new Movie[MovieCount];

            for (int i = 0; i < movies.Length; i++)
            {
                string movieName = ReadRequiredLine();
                string company = ReadRequiredLine();
                string genre = ReadRequiredLine();
                int budget = ReadInt();

                movies[i] = new Movie(movieName, company, genre, budget);
            }

            string searchGenre = ReadRequiredLine();
            Movie[] matchingMovies = getMovieByGenre(movies, searchGenre);

            foreach (Movie movie in matchingMovies)
            {
                string budgetCategory = movie.Budget > HighBudgetThreshold
                    ? "High Budget Movie"
                    : "Low Budget Movie";

                Console.WriteLine(budgetCategory);
            }
        }

        /// <summary>
        /// Returns all movies whose genre matches the requested genre.
        /// Matching is case-insensitive and the original input order is preserved.
        /// Returns an empty array when there are no matches.
        /// </summary>
        public static Movie[] getMovieByGenre(Movie[] movies, string searchGenre)
        {
            if (movies == null || string.IsNullOrWhiteSpace(searchGenre))
            {
                return Array.Empty<Movie>();
            }

            List<Movie> matchingMovies = new List<Movie>();

            foreach (Movie movie in movies)
            {
                if (movie != null &&
                    string.Equals(
                        movie.Genre,
                        searchGenre,
                        StringComparison.OrdinalIgnoreCase))
                {
                    matchingMovies.Add(movie);
                }
            }

            return matchingMovies.ToArray();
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
    }

    public class Movie
    {
        public string MovieName { get; set; }
        public string Company { get; set; }
        public string Genre { get; set; }
        public int Budget { get; set; }

        public Movie(string movieName, string company, string genre, int budget)
        {
            MovieName = movieName;
            Company = company;
            Genre = genre;
            Budget = budget;
        }
    }
}
