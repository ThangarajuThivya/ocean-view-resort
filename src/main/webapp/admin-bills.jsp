<%@ page import="java.util.List" %>
<%@ page import="com.oceanview.model.Bill" %>

<%
List<Bill> bills = (List<Bill>) request.getAttribute("bills");
%>

<html>
<head>

<title>Admin Bills</title>

<script src="https://cdn.tailwindcss.com"></script>

</head>

<body class="bg-gray-100">

<div class="flex">

    <!-- Sidebar -->
    <jsp:include page="admin-sidebar.jsp"/>

    <!-- Main Content -->
    <div class="ml-64 w-full p-10">

        <h1 class="text-3xl font-bold mb-6">
        All Bills
        </h1>

        <table class="w-full bg-white shadow rounded">

        <tr class="bg-blue-600 text-white">

        <th class="p-3">Bill ID</th>
        <th class="p-3">Reservation ID</th>
        <th class="p-3">Amount</th>
        <th class="p-3">Action</th>

        </tr>

        <%
        if(bills != null){
            for(Bill bill : bills){
        %>

        <tr class="border-b">

        <td class="p-3"><%= bill.getId() %></td>

        <td class="p-3"><%= bill.getReservationId() %></td>

        <td class="p-3">LKR <%= bill.getAmount() %></td>

        <td class="p-3">

        <a href="DeleteBill?id=<%= bill.getId() %>"
        onclick="return confirm('Delete this bill?')"
        class="bg-red-600 text-white px-3 py-1 rounded">

        Delete

        </a>

        </td>

        </tr>

        <%
            }
        }
        %>

        </table>

    </div>

</div>

</body>
</html>