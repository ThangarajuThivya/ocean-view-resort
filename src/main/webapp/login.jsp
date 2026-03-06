<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login - Ocean View Room Rent</title>

    <!-- Tailwind CSS CDN -->
    <script src="https://cdn.tailwindcss.com"></script>
</head>

<body class="bg-gradient-to-r from-blue-400 to-blue-600 min-h-screen flex items-center justify-center">

<div class="bg-white p-8 rounded-2xl shadow-2xl w-full max-w-md animate-fadeUp">

    <!-- Logo -->
    <div class="text-center mb-6">
        <img src="images/logo.png"
             alt="Ocean View Logo"
             class="h-16 w-16 mx-auto mb-3 animate-bounce">
        <h2 class="text-3xl font-bold text-gray-800">Ocean View</h2>
        <p class="text-gray-500">Room Rent System</p>
    </div>

    <!-- Error Message -->
    <% if (request.getAttribute("error") != null) { %>
        <div class="bg-red-100 text-red-600 p-3 rounded mb-4 text-sm">
            <%= request.getAttribute("error") %>
        </div>
    <% } %>

    <!-- ✅ FIXED FORM ACTION -->
    <form action="login" method="post" class="space-y-4">

        <div>
            <label class="block text-gray-700 mb-1 font-semibold">Email</label>
            <input type="email" name="email" required
                   class="w-full px-4 py-2 border rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-400 transition">
        </div>

        <div>
            <label class="block text-gray-700 mb-1 font-semibold">Password</label>
            <input type="password" name="password" required
                   class="w-full px-4 py-2 border rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-400 transition">
        </div>

        <button type="submit"
                class="w-full bg-blue-500 text-white py-2 rounded-lg font-semibold hover:bg-blue-600 transition duration-300 transform hover:scale-105">
            Login
        </button>
    </form>

    <!-- ✅ FIXED REGISTER LINK -->
    <div class="text-center mt-6">
        <p class="text-gray-600 text-sm">
            Don't have an account?
            <a href="register"
               class="text-blue-500 font-semibold hover:underline">
                Register here
            </a>
        </p>
    </div>

</div>

<style>
@keyframes fadeUp {
    from { opacity: 0; transform: translateY(20px); }
    to { opacity: 1; transform: translateY(0); }
}
.animate-fadeUp {
    animation: fadeUp 0.8s ease-out forwards;
}
</style>

</body>
</html>