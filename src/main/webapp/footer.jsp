<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Ocean View Room Rent</title>
    <!-- Tailwind CSS CDN -->
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<footer class="bg-gray-800 text-gray-200 mt-12">
    <div class="container mx-auto px-6 py-12 flex flex-col md:flex-row justify-between">

        <!-- Logo & Brand -->
        <div class="mb-6 md:mb-0 animate-fadeUp">
            <div class="flex items-center space-x-2">
                 <img id="logo-img" src="images/logo.png" alt="Ocean View Logo"
                     class="h-12 w-12 object-contain animate-bounce">
                <span class="text-2xl font-bold text-blue-400">Ocean View</span>
            </div>
            <p class="mt-4 text-gray-400 max-w-sm">
                Premium rooms with ocean view. Book your stay easily and enjoy the comfort of modern rooms by the sea.
            </p>
        </div>

        <!-- Quick Links -->
        <div class="mb-6 md:mb-0 animate-fadeUp delay-150">
            <h3 class="text-lg font-semibold text-white mb-4">Quick Links</h3>
            <ul>
                <li><a href="index.jsp" class="hover:text-blue-400 transition duration-300">Home</a></li>
                <li><a href="rooms.jsp" class="hover:text-blue-400 transition duration-300">Rooms</a></li>
                <li><a href="about.jsp" class="hover:text-blue-400 transition duration-300">About</a></li>
                <li><a href="contact.jsp" class="hover:text-blue-400 transition duration-300">Contact</a></li>
            </ul>
        </div>

        <!-- Contact Info -->
        <div class="mb-6 md:mb-0 animate-fadeUp delay-300">
            <h3 class="text-lg font-semibold text-white mb-4">Contact Us</h3>
            <p class="text-gray-400">123 Ocean View Street, Negombo, Sri Lanka</p>
            <p class="text-gray-400">Phone: +94 77 123 4567</p>
            <p class="text-gray-400">Email: info@oceanview.com</p>

            <!-- Social Icons -->
            <div class="flex space-x-4 mt-4">
                <a href="#" class="hover:text-blue-400 transition transform hover:scale-110">
                    <!-- Facebook Icon -->
                    <svg class="h-6 w-6" fill="currentColor" viewBox="0 0 24 24">
                        <path d="M22.675 0h-21.35C.594 0 0 .592 0 1.326v21.348C0 23.406.594 24 1.325 24h11.495v-9.294H9.692v-3.622h3.128V8.414c0-3.1 1.894-4.788 4.659-4.788 1.325 0 2.463.099 2.794.143v3.24l-1.918.001c-1.504 0-1.794.715-1.794 1.762v2.31h3.587l-.467 3.622h-3.12V24h6.116c.73 0 1.324-.594 1.324-1.326V1.326C24 .592 23.406 0 22.675 0z"/>
                    </svg>
                </a>
                <a href="#" class="hover:text-blue-400 transition transform hover:scale-110">
                    <!-- Twitter Icon -->
                    <svg class="h-6 w-6" fill="currentColor" viewBox="0 0 24 24">
                        <path d="M24 4.557a9.83 9.83 0 01-2.828.775A4.932 4.932 0 0023.337 3.1a9.864 9.864 0 01-3.127 1.196 4.924 4.924 0 00-8.39 4.49A13.978 13.978 0 011.671 3.149a4.924 4.924 0 001.523 6.573 4.897 4.897 0 01-2.23-.616c-.054 2.281 1.581 4.415 3.949 4.89a4.935 4.935 0 01-2.224.084 4.928 4.928 0 004.6 3.417A9.867 9.867 0 010 19.54a13.94 13.94 0 007.548 2.212c9.142 0 14.307-7.721 13.995-14.646A10.025 10.025 0 0024 4.557z"/>
                    </svg>
                </a>
            </div>
        </div>

    </div>

    <div class="border-t border-gray-700 mt-6 pt-4 text-center text-gray-500 animate-fadeUp delay-500">
        &copy; 2026 Ocean View Room Rent. All Rights Reserved.
    </div>
</footer>

<!-- Tailwind Animations -->
<style>
@keyframes fadeUp {
    from { opacity: 0; transform: translateY(20px); }
    to { opacity: 1; transform: translateY(0); }
}
.animate-fadeUp { animation: fadeUp 0.8s ease-out forwards; }
.delay-150 { animation-delay: 0.15s; }
.delay-300 { animation-delay: 0.3s; }
.delay-500 { animation-delay: 0.5s; }
</style>

<html/>