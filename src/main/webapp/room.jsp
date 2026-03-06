<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.oceanview.model.Room" %>
<%@ page import="java.time.*" %>
<%@ page import="java.time.temporal.ChronoUnit" %>
<%@ page import="java.math.BigDecimal" %>

<html>
<head>
    <title>Available Rooms - Ocean View Resort</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100">

<jsp:include page="header.jsp"/>

<div class="container mx-auto py-24 px-6">

    <h1 class="text-3xl font-bold mb-8 text-center">
        Find Your Perfect Stay
    </h1>

    <!-- DATE SEARCH FORM -->
    <form action="RoomController" method="get"
          class="bg-white p-6 rounded-2xl shadow-lg mb-10 grid md:grid-cols-4 gap-6">

        <div>
            <label class="block mb-2 font-semibold">Check In</label>
            <input type="date" name="checkIn" required
                   class="w-full border p-2 rounded">
        </div>

        <div>
            <label class="block mb-2 font-semibold">Check Out</label>
            <input type="date" name="checkOut" required
                   class="w-full border p-2 rounded">
        </div>

        <div class="flex items-end">
            <button type="submit"
                    class="bg-blue-600 text-white px-6 py-2 rounded-lg hover:bg-blue-700 w-full">
                Search Rooms
            </button>
        </div>

    </form>

    <!-- ROOM CARDS -->
    <div class="grid md:grid-cols-3 gap-8">

        <%
            List<Room> rooms = (List<Room>) request.getAttribute("roomList");

            if (rooms != null && !rooms.isEmpty()) {
                for (Room room : rooms) {
                    LocalDate checkIn = request.getAttribute("checkIn") != null
                            ? LocalDate.parse((String) request.getAttribute("checkIn")) : null;
                    LocalDate checkOut = request.getAttribute("checkOut") != null
                            ? LocalDate.parse((String) request.getAttribute("checkOut")) : null;

                    long nights = (checkIn != null && checkOut != null)
                            ? ChronoUnit.DAYS.between(checkIn, checkOut) : 1;

                    // Convert double to BigDecimal before multiplying
                    BigDecimal price = BigDecimal.valueOf(room.getPrice());
                    BigDecimal totalAmount = price.multiply(BigDecimal.valueOf(nights));
        %>

        <div class="bg-white rounded-2xl shadow-lg overflow-hidden hover:scale-105 transition">

            <img src="<%= room.getImage() %>"
                 class="w-full h-60 object-cover">

            <div class="p-6">
                <h3 class="text-xl font-bold"><%= room.getRoomType() %></h3>
                <p class="text-gray-600 mb-3">
                    <%= room.getDescription() %>
                </p>
                <p class="text-blue-600 font-semibold mb-4">
                    LKR <%= totalAmount %> for <%= nights %> night(s)
                </p>

                <form action="ReservationController" method="post">
                    <input type="hidden" name="roomId"
                           value="<%= room.getId() %>">

                    <input type="hidden" name="checkIn"
                           value="<%= request.getAttribute("checkIn") %>">

                    <input type="hidden" name="checkOut"
                           value="<%= request.getAttribute("checkOut") %>">

                    <button class="bg-green-600 text-white px-4 py-2 rounded-lg hover:bg-green-700 w-full">
                        Book Now
                    </button>
                </form>
            </div>
        </div>

        <%
                }
            } else if (rooms != null) {
        %>
            <p class="text-center text-red-500 col-span-3">
                No rooms available for selected dates.
            </p>
        <%
            }
        %>

    </div>
</div>

<jsp:include page="footer.jsp"/>

</body>
</html>