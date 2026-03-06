<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List"%>
<%@ page import="com.oceanview.model.Room"%>
<html>
<head>
    <title>Room List - Ocean View Admin</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="flex h-screen bg-gray-100">

    <!-- Sidebar -->
    <div class="w-64 bg-blue-800 text-white flex-shrink-0">
        <jsp:include page="admin-sidebar.jsp"/>
    </div>

    <!-- Main Content -->
    <div class="flex-1 p-8 overflow-auto">
        <h1 class="text-3xl font-bold mb-6 text-gray-800">All Rooms</h1>

        <%
            List<Room> roomList = (List<Room>) request.getAttribute("roomList");
            if (roomList == null || roomList.isEmpty()) {
        %>
            <p class="text-red-500 font-semibold">No rooms available</p>
        <%
            } else {
        %>
        <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-6">
            <%
                for (Room room : roomList) {
            %>
            <div class="bg-white p-4 rounded-lg shadow-lg transform transition duration-300 hover:-translate-y-2 hover:shadow-2xl flex flex-col">
                <img src="<%=room.getImage()%>" class="w-full h-48 object-cover rounded-md mb-4"/>
                <h2 class="text-xl font-bold mb-2"><%=room.getRoomType()%> (#<%=room.getRoomNumber()%>)</h2>
                <p class="text-gray-600 mb-1">Price: $<%=room.getPrice()%></p>
                <p class="text-gray-500 mb-1"><%=room.getDescription()%></p>
                <p class="mb-4 font-semibold text-green-600"><%=room.isAvailable() ? "Available" : "Not Available"%></p>

                <div class="mt-auto flex space-x-2">
                    <!-- Edit Button -->
                    <form action="edit-room.jsp" method="get" class="inline">
                        <input type="hidden" name="roomNumber" value="<%=room.getRoomNumber()%>"/>
                        <button type="submit" class="bg-blue-500 hover:bg-blue-600 text-white px-4 py-2 rounded w-full">Edit</button>
                    </form>

                    <!-- Delete Button -->
                    <form action="RoomController" method="post" class="inline">
                        <input type="hidden" name="action" value="delete"/>
                        <input type="hidden" name="roomNumber" value="<%=room.getRoomNumber()%>"/>
                        <button type="submit" class="bg-red-500 hover:bg-red-600 text-white px-4 py-2 rounded w-full">Delete</button>
                    </form>
                </div>
            </div>
            <%
                }
            %>
        </div>
        <%
            }
        %>
    </div>

</body>
</html>