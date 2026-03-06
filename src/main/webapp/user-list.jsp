<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.oceanview.model.User" %>
<%@ page import="com.oceanview.model.Role" %>
<html>
<head>
    <title>All Users - Ocean View</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="flex h-screen bg-gray-100">

<!-- Include Admin Sidebar -->
<jsp:include page="admin-sidebar.jsp"/>

<!-- Main Content -->
<div class="flex-1 p-8 overflow-auto">
    <h1 class="text-3xl font-bold mb-6">All Users</h1>

    <%
        List<User> userList = (List<User>) request.getAttribute("userList");
        if (userList == null || userList.isEmpty()) {
    %>
        <p class="text-red-500 font-semibold">No users found.</p>
    <% } else { %>

    <table class="w-full bg-white rounded shadow overflow-hidden">
        <thead class="bg-blue-500 text-white">
            <tr>
                <th class="p-3 text-left">ID</th>
                <th class="p-3 text-left">Name</th>
                <th class="p-3 text-left">Email</th>
                <th class="p-3 text-left">Phone</th>
                <th class="p-3 text-left">Role</th>
                <th class="p-3 text-left">Actions</th>
            </tr>
        </thead>
        <tbody>
            <% for (User user : userList) { %>
            <tr class="border-b hover:bg-gray-100">
                <td class="p-3"><%=user.getId()%></td>
                <td class="p-3"><%=user.getFullName()%></td>
                <td class="p-3"><%=user.getEmail()%></td>
                <td class="p-3"><%=user.getPhone()%></td>
                <td class="p-3"><%=user.getRole()%></td>
                <td class="p-3">
                    <form action="delete-user" method="post" class="inline">
                        <input type="hidden" name="userId" value="<%=user.getId()%>"/>
                        <button type="submit"
                            class="bg-red-500 hover:bg-red-600 text-white px-3 py-1 rounded">
                            Delete
                        </button>
                    </form>
                </td>
            </tr>
            <% } %>
        </tbody>
    </table>
    <% } %>
</div>

</body>
</html>