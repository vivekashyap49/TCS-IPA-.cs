using System;
using System.Globalization;

namespace IPA25
{
    public class Solution
    {
        private const int CinemaCount = 4;

        public static void Main(string[] args)
        {
            Cinema[] cinemas = new Cinema[CinemaCount];

            for (int i = 0; i < cinemas.Length; i++)
            {
                int movieId = ReadInt();
                string director = ReadRequiredLine();
                int rating = ReadInt();
                int budget = ReadInt();

                cinemas[i] = new Cinema(movieId, director, rating, budget);
            }

            string searchDirector = ReadRequiredLine();
            int searchRating = ReadInt();
            int searchBudget = ReadInt();

            int averageBudget = findAvgBudgetByDirector(cinemas, searchDirector);

            if (averageBudget > 0)
            {
                Console.WriteLine(averageBudget);
            }
            else
            {
                Console.WriteLine(
                    "Sorry - The given director has not yet directed any movie");
            }

            Cinema matchingMovie =
                getMovieByRatingBudget(cinemas, searchRating, searchBudget);

            if (matchingMovie != null)
            {
                Console.WriteLine(matchingMovie.getId());
            }
            else
            {
                Console.WriteLine(
                    "Sorry - No movie is available with the specified rating and budget requirement");
            }
        }

        // Returns the integer average budget of every movie by the director.
        // Returns 0 when no movie is directed by the requested director.
        public static int findAvgBudgetByDirector(Cinema[] cinemas, string director)
        {
            if (cinemas == null || director == null)
            {
                return 0;
            }

            long totalBudget = 0;
            int movieCount = 0;

            foreach (Cinema cinema in cinemas)
            {
                if (cinema == null ||
                    !string.Equals(
                        cinema.getDirector(),
                        director,
                        StringComparison.OrdinalIgnoreCase))
                {
                    continue;
                }

                totalBudget += cinema.getBudget();
                movieCount++;
            }

            if (movieCount == 0)
            {
                return 0;
            }

            return (int)(totalBudget / movieCount);
        }

        // Returns the matching Cinema object only when rating and budget
        // both match and rating divides budget without a remainder.
        public static Cinema getMovieByRatingBudget(
            Cinema[] cinemas, int rating, int budget)
        {
            if (cinemas == null || rating == 0)
            {
                return null;
            }

            foreach (Cinema cinema in cinemas)
            {
                if (cinema == null)
                {
                    continue;
                }

                bool ratingMatches = cinema.getRating() == rating;
                bool budgetMatches = cinema.getBudget() == budget;
                bool ratingIsFactorOfBudget = budget % rating == 0;

                if (ratingMatches && budgetMatches && ratingIsFactorOfBudget)
                {
                    return cinema;
                }
            }

            return null;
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

    public class Cinema
    {
        private int id;
        private string director;
        private int rating;
        private int budget;

        public Cinema(int id, string director, int rating, int budget)
        {
            this.id = id;
            this.director = director;
            this.rating = rating;
            this.budget = budget;
        }

        public int getId() { return id; }
        public void setId(int value) { id = value; }

        public string getDirector() { return director; }
        public void setDirector(string value) { director = value; }

        public int getRating() { return rating; }
        public void setRating(int value) { rating = value; }

        public int getBudget() { return budget; }
        public void setBudget(int value) { budget = value; }
    }
}