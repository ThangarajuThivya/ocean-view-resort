<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<jsp:include page="header.jsp" />

<div class="max-w-lg mx-auto bg-white p-6 mt-10 rounded shadow-lg text-center">
    <h1 class="text-3xl font-bold text-red-600 mb-4">Oops! Something went wrong.</h1>
    <p class="text-gray-700">
        <%= request.getAttribute("error") != null ? request.getAttribute("error") : "Unknown error occurred." %>
    </p>
    <a href="<%=request.getContextPath()%>/CustomerRooms" class="inline-block mt-4 px-4 py-2 bg-blue-600 text-white rounded hover:bg-blue-700">
        Back to Rooms
    </a>
</div>

<jsp:include page="footer.jsp" />