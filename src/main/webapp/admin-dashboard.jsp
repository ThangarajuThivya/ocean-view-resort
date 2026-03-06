<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.oceanview.model.User" %>
<%@ page import="com.oceanview.model.Role" %>

<%
    User loggedUser = (User) session.getAttribute("loggedUser");

    // Session Protection
    if (loggedUser == null || loggedUser.getRole() != Role.ADMIN) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard - Ocean View</title>

    <!-- Tailwind CSS -->
    <script src="https://cdn.tailwindcss.com"></script>

    <!-- Chart.js -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

    <!-- Animate.css -->
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>
</head>

<body class="bg-gray-100">

<div class="flex">

    <!-- Sidebar -->
    <jsp:include page="admin-sidebar.jsp"/>

    <!-- Main Content -->
    <div class="flex-1 p-8 overflow-auto">

        <!-- Header -->
        <div class="flex justify-between items-center mb-8">
            <h1 class="text-3xl font-bold text-gray-700 animate__animated animate__fadeInDown">
                Admin Dashboard
            </h1>

            <div class="text-gray-600">
                Welcome,
                <span class="font-semibold text-blue-600">
                    <%= loggedUser.getFullName() %>
                </span>
            </div>
        </div>

        <!-- Statistics Cards -->
        <div class="grid grid-cols-1 md:grid-cols-4 gap-6 mb-10">

            <div class="bg-white p-6 rounded-2xl shadow hover:shadow-xl transition transform hover:-translate-y-2 animate__animated animate__fadeInUp">
                <h2 class="text-gray-500">Total Users</h2>
                <p id="usersCount" class="text-3xl font-bold text-blue-600">0</p>
            </div>

            <div class="bg-white p-6 rounded-2xl shadow hover:shadow-xl transition transform hover:-translate-y-2 animate__animated animate__fadeInUp">
                <h2 class="text-gray-500">Total Rooms</h2>
                <p id="roomsCount" class="text-3xl font-bold text-green-600">0</p>
            </div>

            <div class="bg-white p-6 rounded-2xl shadow hover:shadow-xl transition transform hover:-translate-y-2 animate__animated animate__fadeInUp">
                <h2 class="text-gray-500">Bookings</h2>
                <p id="bookingsCount" class="text-3xl font-bold text-purple-600">0</p>
            </div>

            <div class="bg-white p-6 rounded-2xl shadow hover:shadow-xl transition transform hover:-translate-y-2 animate__animated animate__fadeInUp">
                <h2 class="text-gray-500">Revenue (LKR)</h2>
                <p id="revenueCount" class="text-3xl font-bold text-red-500">0</p>
            </div>

        </div>

        <!-- Charts -->
        <div class="grid grid-cols-1 md:grid-cols-2 gap-8">

            <div class="bg-white p-6 rounded-2xl shadow animate__animated animate__fadeInLeft">
                <h2 class="text-xl font-semibold mb-4">Monthly Bookings</h2>
                <canvas id="bookingChart"></canvas>
            </div>

            <div class="bg-white p-6 rounded-2xl shadow animate__animated animate__fadeInRight">
                <h2 class="text-xl font-semibold mb-4">Room Type Distribution</h2>
                <canvas id="roomChart"></canvas>
            </div>

        </div>

    </div>
</div>

<!-- Counter Animation -->
<script>
    function animateCounter(id, endValue, duration) {
        let start = 0;
        let increment = endValue / (duration / 10);
        let counter = setInterval(() => {
            start += increment;
            if (start >= endValue) {
                start = endValue;
                clearInterval(counter);
            }
            document.getElementById(id).innerText = Math.floor(start);
        }, 10);
    }

    animateCounter("usersCount", 120, 1000);
    animateCounter("roomsCount", 45, 1000);
    animateCounter("bookingsCount", 78, 1000);
    animateCounter("revenueCount", 350000, 1500);
</script>

<!-- Charts -->
<script>
    const bookingCtx = document.getElementById('bookingChart').getContext('2d');
    new Chart(bookingCtx, {
        type: 'line',
        data: {
            labels: ['Jan','Feb','Mar','Apr','May','Jun'],
            datasets: [{
                label: 'Bookings',
                data: [10,20,15,30,25,40],
                borderColor: '#3B82F6',
                backgroundColor: 'rgba(59,130,246,0.2)',
                fill: true,
                tension: 0.4
            }]
        }
    });

    const roomCtx = document.getElementById('roomChart').getContext('2d');
    new Chart(roomCtx, {
        type: 'doughnut',
        data: {
            labels: ['Single','Double','Deluxe','Suite'],
            datasets: [{
                data: [10,15,12,8],
                backgroundColor: ['#3B82F6','#10B981','#8B5CF6','#EF4444']
            }]
        }
    });
</script>

</body>
</html>