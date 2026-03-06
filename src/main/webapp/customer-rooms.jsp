<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.oceanview.model.Room" %>

<%
    // Get the room list from request, make null-safe
    List<Room> roomList = (List<Room>) request.getAttribute("roomList");
    if (roomList == null) {
        roomList = new java.util.ArrayList<>();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Available Rooms - Ocean View</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gray-100 flex flex-col min-h-screen">

<!-- ✅ HEADER -->
<jsp:include page="/header.jsp"/>

<div class="container mx-auto px-6 py-10 flex-grow">

    <h1 class="text-3xl font-bold text-center text-gray-700 mb-10">
        Available Rooms
    </h1>

    <div class="grid grid-cols-1 md:grid-cols-3 gap-8">

        <%
            if (!roomList.isEmpty()) {
                for (Room room : roomList) {
        %>
        <!-- Room Card -->
        <div class="bg-white rounded-2xl shadow-lg overflow-hidden hover:shadow-2xl transition">

            <img src="<%= room.getImage() %>"
                 class="w-full h-56 object-cover" alt="Room Image">

            <div class="p-6">

                <h2 class="text-xl font-bold mb-2">
                    Room <%= room.getRoomNumber() %>
                </h2>

                <p>Type: <%= room.getRoomType() %></p>
                <p class="mb-3"><%= room.getDescription() %></p>

                <div class="flex justify-between items-center">
                    <span class="text-lg font-bold text-blue-600">
                        LKR <%= room.getPrice() %> / night
                    </span>

                    <a href="<%= request.getContextPath() %>/ReservationForm?roomId=<%= room.getId() %>"
                       class="bg-blue-600 text-white px-4 py-2 rounded-lg hover:bg-blue-700 transition">
                        Book Now
                    </a>
                </div>

            </div>
        </div>
        <%
                }
            } else {
        %>
        <!-- No Rooms Available -->
        <div class="col-span-3 text-center text-gray-500">
            Oops! No available rooms at the moment.
        </div>
        <%
            }
        %>

    </div>
</div>

<!-- ✅ FOOTER -->
<jsp:include page="/footer.jsp"/>

</body>
</html>