<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.oceanview.model.Bill" %>

<%
    Bill bill = (Bill) request.getAttribute("bill");
    if (bill == null) {
        response.sendRedirect("CustomerRooms");
        return;
    }
%>

<html>
<head>
    <title>Bill Details - Ocean View</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 min-h-screen flex flex-col">

<jsp:include page="/header.jsp"/>

<div class="flex-grow flex items-center justify-center py-10">
    <div class="bg-white p-8 rounded-2xl shadow-lg w-full max-w-md text-center">

        <h2 class="text-2xl font-bold mb-6">Your Bill</h2>

        <p><strong>Bill ID:</strong> <%= bill.getId() %></p>
        <p><strong>Reservation ID:</strong> <%= bill.getReservationId() %></p>
        <p><strong>Total Amount:</strong> LKR <%= bill.getAmount() %></p>
        <p><strong>Generated At:</strong> <%= bill.getCreatedAt() %></p>

        <a href="CustomerRooms"
           class="mt-6 inline-block bg-blue-600 text-white py-2 px-6 rounded hover:bg-blue-700 transition">
            Back to Rooms
        </a>

    </div>
</div>

<jsp:include page="/footer.jsp"/>

</body>
</html>