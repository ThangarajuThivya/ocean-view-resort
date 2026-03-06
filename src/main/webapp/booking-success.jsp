<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String message = (String) request.getAttribute("message");
    if (message == null) {
        message = "Your reservation has been successfully confirmed!";
    }

    // Get the reservation ID from request attribute (set in ReservationController)
    Integer reservationId = (Integer) request.getAttribute("reservationId");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Booking Confirmed - Ocean View</title>
    <script src="https://cdn.tailwindcss.com"></script>

    <style>
        @keyframes pop {
            0% { transform: scale(0.5); opacity: 0; }
            80% { transform: scale(1.1); opacity: 1; }
            100% { transform: scale(1); }
        }

        .animate-pop {
            animation: pop 0.6s ease-out forwards;
        }
    </style>
</head>

<body class="bg-gray-100 min-h-screen flex flex-col">

<jsp:include page="/header.jsp"/>

<div class="flex-grow flex items-center justify-center">

    <div class="bg-white shadow-2xl rounded-2xl p-10 text-center w-full max-w-lg animate-pop">

        <div class="flex justify-center mb-6">
            <div class="bg-green-100 p-5 rounded-full">
                <svg class="w-16 h-16 text-green-600" fill="none" stroke="currentColor"
                     stroke-width="3" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round"
                          d="M5 13l4 4L19 7"/>
                </svg>
            </div>
        </div>

        <h1 class="text-3xl font-bold text-gray-800 mb-4">
            Booking Successful!
        </h1>

        <p class="text-gray-600 mb-8">
            <%= message %>
        </p>

        <div class="flex flex-col gap-4">

            <a href="<%= request.getContextPath() %>/CustomerRooms"
               class="bg-blue-600 text-white py-2 rounded-lg hover:bg-blue-700 transition">
                Book Another Room
            </a>

            <a href="<%= request.getContextPath() %>/"
               class="bg-gray-200 text-gray-700 py-2 rounded-lg hover:bg-gray-300 transition">
                Go to Home
            </a>

            <% if (reservationId != null) { %>
                <a href="<%= request.getContextPath() %>/Billing?reservationId=<%= reservationId %>"
                   class="bg-green-600 text-white py-2 rounded-lg hover:bg-green-700 transition">
                    Go to Bill
                </a>
            <% } %>

        </div>

    </div>

</div>

<jsp:include page="/footer.jsp"/>

</body>
</html>