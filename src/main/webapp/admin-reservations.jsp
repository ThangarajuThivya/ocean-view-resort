<%@ page import="java.util.List" %>
<%@ page import="com.oceanview.model.Reservation" %>

<%
    List<Reservation> reservations = (List<Reservation>) request.getAttribute("reservations");
%>

<html>
<head>
    <title>Admin - Reservations</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100">

<div class="flex">

    <!-- Sidebar -->
    <jsp:include page="admin-sidebar.jsp"/>

    <!-- Main Content -->
    <div class="ml-64 w-full p-10">
        <h1 class="text-3xl font-bold mb-6">All Reservations</h1>

        <table class="w-full bg-white shadow rounded">
            <tr class="bg-blue-600 text-white">
                <th class="p-3">ID</th>
                <th class="p-3">User ID</th>
                <th class="p-3">Room ID</th>
                <th class="p-3">Check-In</th>
                <th class="p-3">Check-Out</th>
                <th class="p-3">Guests</th>
                <th class="p-3">Amount</th>
                <th class="p-3">Status</th>
                <th class="p-3">Payment</th>
                <th class="p-3">Requests</th>
                <th class="p-3">Action</th>
                <th class="p-3">Edit</th>
            </tr>

            <%
                if (reservations != null && !reservations.isEmpty()) {
                    for (Reservation res : reservations) {
            %>
            <tr class="border-b hover:bg-gray-100">
                <td class="p-3"><%= res.getId() %></td>
                <td class="p-3"><%= res.getUserId() %></td>
                <td class="p-3"><%= res.getRoomId() %></td>
                <td class="p-3"><%= res.getCheckIn() %></td>
                <td class="p-3"><%= res.getCheckOut() %></td>
                <td class="p-3"><%= res.getGuests() %></td>
                <td class="p-3">LKR <%= res.getTotalAmount() %></td>
                <td class="p-3"><%= res.getStatus() %></td>
                <td class="p-3"><%= res.getPaymentStatus() %></td>
                <td class="p-3"><%= res.getSpecialRequests() %></td>
                <td class="p-3">
                    <a href="DeleteReservation?id=<%= res.getId() %>"
                       onclick="return confirm('Are you sure you want to delete this reservation?')"
                       class="bg-red-600 text-white px-3 py-1 rounded">
                       Delete
                    </a>
                </td>
                <td class="p-3">
                    <a href="EditReservation?id=<%= res.getId() %>"
                       class="bg-yellow-500 text-white px-3 py-1 rounded">
                       Edit
                    </a>
                </td>
            </tr>
            <%
                    }
                } else {
            %>
            <tr>
                <td colspan="10" class="text-center p-4 text-gray-500">No reservations found.</td>
            </tr>
            <%
                }
            %>
        </table>

    </div>
</div>
</body>
</html>