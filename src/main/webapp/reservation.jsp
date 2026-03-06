<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.oceanview.model.Room"%>
<jsp:include page="header.jsp" />

<div class="container mx-auto py-8 max-w-lg">
    <h1 class="text-3xl font-bold mb-6 text-center">Book Your Room</h1>

    <%
        Room room = (Room) request.getAttribute("room");
        Integer userId = (Integer) session.getAttribute("userId"); // get from session

        if (room == null || userId == null) {
            response.sendRedirect("CustomerRooms"); // redirect if missing
            return;
        }
    %>

    <form action="ReservationController" method="post" class="bg-white p-6 rounded-lg shadow-lg">
        <input type="hidden" name="userId" value="<%=userId%>"/>
        <input type="hidden" name="roomId" value="<%=room.getId()%>"/>

        <p class="mb-2 font-semibold">Room: <%=room.getRoomType()%> (#<%=room.getRoomNumber()%>)</p>
        <p class="mb-4 font-semibold">Price per Night: $<%=room.getPrice()%></p>

        <label class="block mb-2 font-medium">Check-in Date</label>
        <input type="date" name="checkIn" required class="border p-2 w-full mb-4 rounded">

        <label class="block mb-2 font-medium">Check-out Date</label>
        <input type="date" name="checkOut" required class="border p-2 w-full mb-4 rounded">

        <label class="block mb-2 font-medium">Number of Guests</label>
        <input type="number" name="guests" min="1" value="1" required class="border p-2 w-full mb-4 rounded">

        <label class="block mb-2 font-medium">Special Requests</label>
        <textarea name="specialRequests" class="border p-2 w-full mb-4 rounded"></textarea>

        <p class="mb-4 font-semibold">Total Amount: $<span id="totalAmount"><%=room.getPrice()%></span></p>

        <button type="submit" class="bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded w-full">Confirm Booking</button>
    </form>
</div>

<script>
    const checkInInput = document.querySelector('input[name="checkIn"]');
    const checkOutInput = document.querySelector('input[name="checkOut"]');
    const totalAmountSpan = document.getElementById('totalAmount');
    const pricePerNight = <%=room.getPrice()%>;

    function updateTotal() {
        const checkIn = new Date(checkInInput.value);
        const checkOut = new Date(checkOutInput.value);
        if (checkIn && checkOut && checkOut > checkIn) {
            const diffTime = Math.abs(checkOut - checkIn);
            const diffDays = Math.ceil(diffTime / (1000 * 60 * 60 * 24));
            totalAmountSpan.innerText = (pricePerNight * diffDays).toFixed(2);
        } else {
            totalAmountSpan.innerText = pricePerNight.toFixed(2);
        }
    }

    checkInInput.addEventListener('change', updateTotal);
    checkOutInput.addEventListener('change', updateTotal);
</script>

<jsp:include page="footer.jsp" />