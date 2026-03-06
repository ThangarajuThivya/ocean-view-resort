<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.oceanview.model.Bill" %>

<%
    List<Bill> bills = (List<Bill>) request.getAttribute("bills");
    String error = (String) request.getAttribute("error");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Your Bills - Ocean View</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 min-h-screen flex flex-col">

<jsp:include page="/header.jsp"/>

<div class="flex-grow container mx-auto px-6 py-10">
    <h1 class="text-3xl font-bold mb-6">Your Bills</h1>

    <% if (error != null) { %>
        <p class="text-red-600 mb-4"><%= error %></p>
    <% } %>

    <% if (bills != null && !bills.isEmpty()) { %>
        <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
            <% for (Bill bill : bills) { %>
                <div class="bg-white p-6 rounded-lg shadow-lg">
                    <h2 class="text-xl font-bold mb-2">Reservation #<%= bill.getReservationId() %></h2>
                    <p><strong>Room ID:</strong> <%= bill.getRoomId() %></p>
                    <p><strong>Check In:</strong> <%= bill.getCheckIn() %></p>
                    <p><strong>Check Out:</strong> <%= bill.getCheckOut() %></p>
                    <p><strong>Total Amount:</strong> LKR <%= bill.getTotalAmount() %></p>
                </div>
            <% } %>
        </div>
    <% } else { %>
        <p class="text-gray-600">You have no bills yet.</p>
    <% } %>
</div>

<jsp:include page="/footer.jsp"/>

</body>
</html>