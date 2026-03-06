<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<jsp:include page="header.jsp"/>
<jsp:include page="footer.jsp"/>

<div class="max-w-4xl mx-auto p-8 bg-white rounded-2xl shadow-lg mt-12 animate__animated animate__fadeIn">
    <h1 class="text-3xl font-bold mb-6 text-gray-700 text-center">Book Your Stay</h1>

    <form action="search-rooms" method="get" class="grid grid-cols-1 md:grid-cols-2 gap-6">

        <div>
            <label class="block mb-2 font-semibold text-gray-600">Check-In Date</label>
            <input type="date" name="checkIn" required
                   class="w-full p-3 border rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-400">
        </div>

        <div>
            <label class="block mb-2 font-semibold text-gray-600">Check-Out Date</label>
            <input type="date" name="checkOut" required
                   class="w-full p-3 border rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-400">
        </div>

        <div class="md:col-span-2">
            <label class="block mb-2 font-semibold text-gray-600">Number of Guests</label>
            <input type="number" name="guests" min="1" max="10" required
                   class="w-full p-3 border rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-400">
        </div>

        <div class="md:col-span-2 text-center">
            <button type="submit"
                    class="bg-blue-600 text-white px-6 py-3 rounded-lg font-semibold hover:bg-blue-700 transition">
                Search Rooms
            </button>
        </div>
    </form>

    <c:if test="${not empty error}">
        <p class="text-red-500 mt-4 text-center font-semibold">${error}</p>
    </c:if>
</div>