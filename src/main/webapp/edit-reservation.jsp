<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.oceanview.model.Reservation" %>
<%
Reservation res = (Reservation) request.getAttribute("reservation");
%>
<html>
<head>
    <title>Edit Reservation</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 p-10">

<div class="max-w-lg mx-auto bg-white p-6 rounded shadow">
    <h2 class="text-2xl font-bold mb-4">Edit Reservation</h2>

    <form action="EditReservation" method="post" class="space-y-4">
        <input type="hidden" name="id" value="<%= res.getId() %>" />

        <label>Check-In</label>
        <input type="date" name="checkIn" value="<%= res.getCheckIn() %>" class="w-full border p-2 rounded"/>

        <label>Check-Out</label>
        <input type="date" name="checkOut" value="<%= res.getCheckOut() %>" class="w-full border p-2 rounded"/>

        <label>Guests</label>
        <input type="number" name="guests" value="<%= res.getGuests() %>" class="w-full border p-2 rounded"/>

        <label>Status</label>
        <select name="status" class="w-full border p-2 rounded">
            <option value="PENDING" <%= res.getStatus() == com.oceanview.model.ReservationStatus.PENDING ? "selected" : "" %>>PENDING</option>
            <option value="CONFIRMED" <%= res.getStatus() == com.oceanview.model.ReservationStatus.CONFIRMED ? "selected" : "" %>>CONFIRMED</option>
            <option value="CANCELLED" <%= res.getStatus() == com.oceanview.model.ReservationStatus.CANCELLED ? "selected" : "" %>>CANCELLED</option>
        </select>

        <label>Payment Status</label>
        <select name="paymentStatus" class="w-full border p-2 rounded">
            <option value="UNPAID" <%= res.getPaymentStatus() == com.oceanview.model.PaymentStatus.UNPAID ? "selected" : "" %>>UNPAID</option>
            <option value="PAID" <%= res.getPaymentStatus() == com.oceanview.model.PaymentStatus.PAID ? "selected" : "" %>>PAID</option>
        </select>

        <button type="submit" class="bg-blue-600 text-white px-4 py-2 rounded">Update</button>
    </form>

</div>
</body>
</html>