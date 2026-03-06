<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.oceanview.model.Room" %>

<html>
<head>
    <title>Available Rooms - Ocean View Resort</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 min-h-screen">

<!-- Header Include -->
<jsp:include page="header.jsp" />

<div class="container mx-auto py-10">

    <h1 class="text-4xl font-bold text-gray-700 mb-8 text-center">
        Available Rooms
    </h1>

    <div class="grid grid-cols-1 md:grid-cols-3 gap-8">
        <%
            List<Room> availableRooms = (List<Room>) request.getAttribute("availableRooms");

            if (availableRooms != null && !availableRooms.isEmpty()) {
                for (Room room : availableRooms) {
        %>
        <!-- Room Card -->
        <div class="bg-white rounded-2xl shadow-lg overflow-hidden hover:scale-105 transform transition duration-300">
            <img src="<%= room.getImage() %>" class="w-full h-48 object-cover">
            <div class="p-6">
                <h3 class="text-2xl font-semibold mb-2 text-gray-800"><%= room.getRoomType() %></h3>
                <p class="text-gray-600 mb-2">Room Number: <%= room.getRoomNumber() %></p>
                <p class="text-gray-800 font-bold mb-4">LKR <%= room.getPrice() %> / night</p>
                <p class="text-gray-600 mb-4"><%= room.getDescription() %></p>

                <!-- Book Now Form -->
                <form action="book-room" method="post">
                    <input type="hidden" name="roomId" value="<%= room.getId() %>">
                    <input type="hidden" name="price" value="<%= room.getPrice() %>">
                    <input type="hidden" name="roomType" value="<%= room.getRoomType() %>">
                    <input type="hidden" name="roomNumber" value="<%= room.getRoomNumber() %>">

                    <button type="submit"
                            class="bg-green-600 text-white w-full py-2 rounded-lg hover:bg-green-700 transition">
                        Book Now
                    </button>
                </form>
            </div>
        </div>
        <%
                }
            } else {
        %>
        <p class="text-center col-span-3 text-gray-700 text-lg">
            No rooms available at the moment. Please check back later.
        </p>
        <%
            }
        %>
    </div>
</div>

<!-- Footer Include -->
<jsp:include page="footer.jsp" />

</body>
</html>