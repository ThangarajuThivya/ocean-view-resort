<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.oceanview.model.Room" %>

<%
    Room room = (Room) request.getAttribute("room");

    if (room == null) {
        response.sendRedirect("CustomerRooms");
        return;
    }
%>

<html>
<head>
    <title>Book Room - Ocean View</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100 flex flex-col min-h-screen">

    <!-- ✅ HEADER -->
    <jsp:include page="/header.jsp"/>

    <div class="flex justify-center py-10 flex-grow">

        <div class="bg-white p-8 rounded-2xl shadow-lg w-full max-w-lg">

            <h2 class="text-2xl font-bold mb-6 text-center">
                Book Room <%= room.getRoomNumber() %>
            </h2>

            <img src="<%= room.getImage() %>"
                 class="w-full h-56 object-cover rounded mb-4">

            <p><strong>Type:</strong> <%= room.getRoomType() %></p>
            <p><strong>Price:</strong> LKR <%= room.getPrice() %> / night</p>

            <form action="<%= request.getContextPath() %>/BookRoom" method="post">

                <input type="hidden" name="roomId" value="<%= room.getId() %>"/>

                <div class="mb-4">
                    <label>Check In</label>
                    <input type="date" name="checkIn" required class="w-full border p-2 rounded"/>
                </div>

                <div class="mb-4">
                    <label>Check Out</label>
                    <input type="date" name="checkOut" required class="w-full border p-2 rounded"/>
                </div>

                <div class="mb-4">
                    <label>Guests</label>
                    <input type="number" name="guests" min="1" value="1" class="w-full border p-2 rounded"/>
                </div>

                <div class="mb-4">
                    <label>Special Requests</label>
                    <textarea name="specialRequests" class="w-full border p-2 rounded"></textarea>
                </div>

                <button type="submit"
                        class="w-full bg-blue-600 text-white py-2 rounded hover:bg-blue-700">
                    Confirm Booking
                </button>

            </form>

        </div>
    </div>

    <!-- ✅ FOOTER -->
    <jsp:include page="/footer.jsp"/>

</body>
</html>