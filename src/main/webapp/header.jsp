<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Ocean View Room Rent</title>
    <!-- Tailwind CSS CDN -->
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100">

<!-- Header -->
<!-- Header -->
<header class="bg-white shadow-md sticky top-0 z-50">
    <div class="container mx-auto px-6 py-4 flex items-center justify-between">

        <!-- Logo with Click-to-View Modal -->
        <div class="flex items-center space-x-2">
            <img id="logo-img" src="images/logo.png" alt="Ocean View Logo"
                 class="h-12 w-12 object-contain cursor-pointer transition transform hover:scale-110">
            <span class="text-2xl font-bold text-blue-700 tracking-wide">Ocean View</span>
        </div>

        <!-- Navigation -->
        <nav class="hidden md:flex space-x-6">
            <a href="index.jsp" class="text-gray-700 hover:text-blue-600 transition duration-300">Home</a>
            <a href="CustomerRooms" class="text-gray-700 hover:text-blue-600 transition duration-300">Rooms</a>
            <a href="about.jsp" class="text-gray-700 hover:text-blue-600 transition duration-300">About</a>
            <a href="contact.jsp" class="text-gray-700 hover:text-blue-600 transition duration-300">Contact</a>
        </nav>

        <!-- Search + Buttons -->
        <div class="flex items-center space-x-4">

            <!-- Search -->
            <div class="relative">
                <input type="text" placeholder="Search rooms..."
                       class="pl-4 pr-10 py-2 rounded-full border border-gray-300 focus:outline-none focus:ring-2 focus:ring-blue-500 transition duration-300 w-64">
                <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5 absolute right-3 top-2.5 text-gray-400" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-4.35-4.35m0 0A7 7 0 1110 3a7 7 0 016.65 13.65z" />
                </svg>
            </div>

            <!-- View Bill Button -->
            <!-- Bill View Button -->
            <a href="ViewBill"
               class="bg-green-600 text-white px-4 py-2 rounded-full hover:bg-green-700 transition transform hover:-translate-y-1 hover:scale-105 shadow-lg">
                View Bill
            </a>


            <!-- Login Button -->
            <a href="login.jsp"
               class="bg-blue-600 text-white px-4 py-2 rounded-full hover:bg-blue-700 transition transform hover:-translate-y-1 hover:scale-105 shadow-lg">
                Login
            </a>
        </div>

        <!-- Mobile Menu Button -->
        <div class="md:hidden">
            <button id="menu-btn" class="text-gray-700 focus:outline-none">
                <svg class="h-6 w-6" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h16"/>
                </svg>
            </button>
        </div>

    </div>

    <!-- Mobile Menu -->
    <div id="mobile-menu" class="hidden md:hidden px-6 pb-4 space-y-2">
        <a href="index.jsp" class="block text-gray-700 hover:text-blue-600 transition duration-300">Home</a>
        <a href="customer-rooms.jsp" class="block text-gray-700 hover:text-blue-600 transition duration-300">Rooms</a>
        <a href="about.jsp" class="block text-gray-700 hover:text-blue-600 transition duration-300">About</a>
        <a href="contact.jsp" class="block text-gray-700 hover:text-blue-600 transition duration-300">Contact</a>
        <a href="view-bill.jsp" class="block text-green-700 hover:text-green-900 transition duration-300 flex items-center">
            <svg xmlns="http://www.w3.org/2000/svg" class="h-5 w-5 mr-2" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                <path stroke-linecap="round" stroke-linejoin="round" d="M9 17v-2h6v2m-6-4V9h6v4m-7 5h8a2 2 0 002-2V7a2 2 0 00-2-2H8a2 2 0 00-2 2v9a2 2 0 002 2z"/>
            </svg>
            View Bill
        </a>
    </div>
</header>

<!-- Logo Modal -->
<div id="logo-modal" class="fixed inset-0 bg-black bg-opacity-50 flex items-center justify-center hidden z-50">
    <div class="bg-white rounded-lg p-4 relative">
        <button id="close-logo-modal" class="absolute top-2 right-2 text-gray-700 hover:text-red-600 text-xl">&times;</button>
        <img src="images/logo.png" alt="Ocean View Logo" class="h-64 w-64 object-contain">
    </div>
</div>

<!-- Scripts -->
<script>
    // Mobile Menu Toggle
    const btn = document.getElementById('menu-btn');
    const menu = document.getElementById('mobile-menu');

    btn.addEventListener('click', () => {
        menu.classList.toggle('hidden');
        menu.classList.toggle('animate-fadeIn');
    });

    // Logo Modal
    const logo = document.getElementById('logo-img');
    const modal = document.getElementById('logo-modal');
    const closeBtn = document.getElementById('close-logo-modal');

    logo.addEventListener('click', () => {
        modal.classList.remove('hidden');
        modal.classList.add('animate-fadeIn');
    });

    closeBtn.addEventListener('click', () => {
        modal.classList.add('hidden');
    });

    modal.addEventListener('click', (e) => {
        if (e.target === modal) {
            modal.classList.add('hidden');
        }
    });
</script>

<!-- Tailwind Animations -->
<style>
@keyframes fadeIn {
    from { opacity: 0; transform: scale(0.9); }
    to { opacity: 1; transform: scale(1); }
}
.animate-fadeIn {
    animation: fadeIn 0.3s ease-out forwards;
}
</style>

</body>
</html>