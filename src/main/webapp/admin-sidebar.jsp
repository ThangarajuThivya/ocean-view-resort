<!-- Sidebar -->
<div class="w-64 bg-gray-800 text-gray-100 flex flex-col min-h-screen">

    <div class="p-6 font-bold text-xl border-b border-gray-700">
        Ocean View Admin
    </div>

    <nav class="flex-1 p-4">
        <a href="admin-dashboard.jsp"
           class="block py-2 px-4 rounded hover:bg-gray-700 mb-2 transition">
            Dashboard
        </a>

        <a href="RoomController?action=view"
           class="block py-2 px-4 rounded hover:bg-gray-700 mb-2 transition">
            All Rooms
        </a>

        <a href="add-room.jsp"
           class="block py-2 px-4 rounded hover:bg-gray-700 mb-2 transition">
            Add Room
        </a>

        <a href="users"
           class="block py-2 px-4 rounded hover:bg-gray-700 mb-2 transition">
            Users
        </a>

        <a href="AdminReservations"
           class="block py-2 px-4 rounded hover:bg-gray-700 mb-2 transition">
            Bookings
        </a>

         <a href="AdminBills"
                   class="block py-2 px-4 rounded hover:bg-gray-700 mb-2 transition">
                    bills
                </a>

        <a href="<%= request.getContextPath() %>/Logout"
           class="block py-2 px-4 rounded hover:bg-red-600 mt-10 transition">
            Logout
        </a>
    </nav>

</div>