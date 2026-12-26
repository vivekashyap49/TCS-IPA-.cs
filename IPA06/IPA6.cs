using System;
using System.Globalization;

namespace IPA06
{
    /// <summary>
    /// Represents a rapid-response ticket.
    /// The backing fields are private; public properties provide getters and setters.
    /// </summary>
    public sealed class RRT
    {
        private int _ticketNo;
        private string _raisedBy;
        private string _assignedTo;
        private int _priority;
        private string _project;

        public int TicketNo
        {
            get => _ticketNo;
            set => _ticketNo = value;
        }

        public string RaisedBy
        {
            get => _raisedBy;
            set => _raisedBy = value;
        }

        public string AssignedTo
        {
            get => _assignedTo;
            set => _assignedTo = value;
        }

        public int Priority
        {
            get => _priority;
            set => _priority = value;
        }

        public string Project
        {
            get => _project;
            set => _project = value;
        }

        public RRT(int ticketNo, string raisedBy, string assignedTo, int priority, string project)
        {
            _ticketNo = ticketNo;
            _raisedBy = raisedBy;
            _assignedTo = assignedTo;
            _priority = priority;
            _project = project;
        }
    }

    public static class IPA6
    {
        private const int TicketCount = 4;

        public static void Main()
        {
            RRT[] tickets = new RRT[TicketCount];

            for (int i = 0; i < TicketCount; i++)
            {
                int ticketNo = ReadInt();
                string raisedBy = ReadRequiredLine();
                string assignedTo = ReadRequiredLine();
                int priority = ReadInt();
                string project = ReadRequiredLine();

                tickets[i] = new RRT(ticketNo, raisedBy, assignedTo, priority, project);
            }

            string requestedProject = ReadRequiredLine();
            RRT result = getHighestPriorityTicket(tickets, requestedProject);

            if (result == null)
            {
                Console.WriteLine("No such ticket.");
                return;
            }

            Console.WriteLine(result.TicketNo.ToString(CultureInfo.InvariantCulture));
            Console.WriteLine(result.RaisedBy);
            Console.WriteLine(result.AssignedTo);
        }

        /// <summary>
        /// Returns the matching project's ticket with the smallest priority value.
        /// When multiple matching tickets share the same priority, the first one
        /// in the input array is retained.
        /// </summary>
        public static RRT getHighestPriorityTicket(RRT[] rt, string p)
        {
            if (rt == null || string.IsNullOrWhiteSpace(p))
            {
                return null;
            }

            RRT highestPriorityTicket = null;

            foreach (RRT ticket in rt)
            {
                if (ticket == null)
                {
                    continue;
                }

                bool projectMatches = string.Equals(
                    ticket.Project,
                    p,
                    StringComparison.OrdinalIgnoreCase);

                if (!projectMatches)
                {
                    continue;
                }

                if (highestPriorityTicket == null ||
                    ticket.Priority < highestPriorityTicket.Priority)
                {
                    highestPriorityTicket = ticket;
                }
            }

            return highestPriorityTicket;
        }

        private static string ReadRequiredLine()
        {
            string line = Console.ReadLine();

            if (line == null)
            {
                throw new InvalidOperationException("Unexpected end of input.");
            }

            return line.Trim();
        }

        private static int ReadInt()
        {
            return int.Parse(
                ReadRequiredLine(),
                NumberStyles.Integer,
                CultureInfo.InvariantCulture);
        }
    }
}
