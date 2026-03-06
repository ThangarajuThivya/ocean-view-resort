<%@ page import="com.oceanview.model.Room" %>
<%@ page import="com.oceanview.service.RoomService" %>
<%@ page import="com.oceanview.config.DBConnection" %>
<%@ page import="java.sql.Connection" %>
<%
    String roomNumber = request.getParameter("roomNumber");
    Room room = null;

    if (roomNumber != null && !roomNumber.isEmpty()) {
        Connection conn = DBConnection.getConnection();
        RoomService roomService = new RoomService(conn);

        for (Room r : roomService.getAllRooms()) {
            if (r.getRoomNumber().equals(roomNumber)) {
                room = r;
                break;
            }
        }
    }

    if (room == null) {
        response.sendRedirect("RoomController?action=view");
        return;
    }
%>

<html>
<head>
    <title>Edit Room - Ocean View Admin</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="flex h-screen bg-gray-100">

    <!-- Sidebar -->
    <div class="w-64 bg-blue-800 text-white flex-shrink-0">
        <jsp:include page="admin-sidebar.jsp"/>
    </div>

    <!-- Main Content -->
    <div class="flex-1 overflow-auto p-8">
        <h1 class="text-3xl font-bold mb-6 text-gray-800">Edit Room (#<%=room.getRoomNumber()%>)</h1>

        <form action="RoomController" method="post" enctype="multipart/form-data"
              class="bg-white p-6 rounded-lg shadow-md w-full max-w-2xl mx-auto grid grid-cols-1 gap-4">

            <input type="hidden" name="action" value="update"/>
            <input type="hidden" name="roomNumber" value="<%=room.getRoomNumber()%>"/>
            <input type="hidden" name="existingImage" value="<%=room.getImage()%>"/>

            <!-- Room Type -->
            <div>
                <label class="block mb-2 font-semibold text-gray-700">Room Type</label>
                <input type="text" name="roomType" value="<%=room.getRoomType()%>"
                       class="border p-2 w-full rounded focus:ring-2 focus:ring-blue-400 focus:outline-none"/>
            </div>

            <!-- Price -->
            <div>
                <label class="block mb-2 font-semibold text-gray-700">Price</label>
                <input type="number" name="price" value="<%=room.getPrice()%>"
                       class="border p-2 w-full rounded focus:ring-2 focus:ring-blue-400 focus:outline-none"/>
            </div>

            <!-- Description -->
            <div>
                <label class="block mb-2 font-semibold text-gray-700">Description</label>
                <textarea name="description" rows="4"
                          class="border p-2 w-full rounded focus:ring-2 focus:ring-blue-400 focus:outline-none"><%=room.getDescription()%></textarea>
            </div>

            <!-- Available -->
            <div class="flex items-center space-x-2">
                <input type="checkbox" name="available" <%=room.isAvailable() ? "checked" : "" %>
                       class="w-4 h-4 text-blue-600"/>
                <label class="font-medium text-gray-700">Available</label>
            </div>

            <!-- Image Upload -->
            <div>
                <label class="block mb-2 font-semibold text-gray-700">Room Image</label>
                <input type="file" name="imageFile"
                       class="w-full border p-2 rounded focus:ring-2 focus:ring-blue-400 focus:outline-none"/>
                <img src="<%=room.getImage()%>" class="w-48 mt-2 rounded"/>
            </div>

            <!-- Submit Button -->
            <div>
                <button type="submit"
                        class="w-full bg-green-500 hover:bg-green-600 text-white py-2 rounded-lg font-semibold transition duration-300 transform hover:scale-105">
                    Update Room
                </button>
            </div>
        </form>
    </div>

</body>
</html>