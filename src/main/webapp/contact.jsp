<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Contact Us - Ocean View Room Rent</title>
    <!-- Tailwind CSS CDN -->
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100">

<!-- Header Include (Optional) -->
<%@ include file="header.jsp" %>

<!-- Hero Section -->
<section class="bg-blue-500 text-white py-16 animate-fadeUp">
    <div class="container mx-auto text-center">
        <h1 class="text-4xl md:text-5xl font-bold mb-4">Contact Us</h1>
        <p class="text-lg md:text-xl">We are here to assist you. Reach out to us anytime!</p>
    </div>
</section>

<!-- Contact Section -->
<section class="container mx-auto px-6 py-12 grid grid-cols-1 md:grid-cols-2 gap-12">

    <!-- Contact Form -->
    <div class="bg-white p-8 rounded-lg shadow-lg animate-fadeUp delay-150">
        <h2 class="text-2xl font-bold mb-6">Send a Message</h2>
        <form action="#" method="post" class="space-y-4">
            <div>
                <label class="block mb-1 font-semibold" for="name">Full Name</label>
                <input type="text" id="name" name="name" placeholder="Your Name"
                       class="w-full border border-gray-300 rounded px-4 py-2 focus:ring-2 focus:ring-blue-400 focus:outline-none transition duration-300">
            </div>
            <div>
                <label class="block mb-1 font-semibold" for="email">Email</label>
                <input type="email" id="email" name="email" placeholder="Your Email"
                       class="w-full border border-gray-300 rounded px-4 py-2 focus:ring-2 focus:ring-blue-400 focus:outline-none transition duration-300">
            </div>
            <div>
                <label class="block mb-1 font-semibold" for="phone">Phone</label>
                <input type="text" id="phone" name="phone" placeholder="Your Phone"
                       class="w-full border border-gray-300 rounded px-4 py-2 focus:ring-2 focus:ring-blue-400 focus:outline-none transition duration-300">
            </div>
            <div>
                <label class="block mb-1 font-semibold" for="message">Message</label>
                <textarea id="message" name="message" rows="5" placeholder="Your Message"
                          class="w-full border border-gray-300 rounded px-4 py-2 focus:ring-2 focus:ring-blue-400 focus:outline-none transition duration-300"></textarea>
            </div>
            <button type="submit"
                    class="bg-blue-500 text-white px-6 py-2 rounded hover:bg-blue-600 transition duration-300 font-semibold">
                Send Message
            </button>
        </form>
    </div>

    <!-- Company Details -->
    <div class="bg-white p-8 rounded-lg shadow-lg animate-fadeUp delay-300">
        <h2 class="text-2xl font-bold mb-6">Our Office</h2>
        <p class="text-gray-700 mb-4">
            <strong>Address:</strong> 123 Ocean View Street, Negombo, Sri Lanka
        </p>
        <p class="text-gray-700 mb-4">
            <strong>Phone:</strong> +94 77 123 4567
        </p>
        <p class="text-gray-700 mb-4">
            <strong>Email:</strong> info@oceanview.com
        </p>

        <h3 class="text-xl font-semibold mt-6 mb-4">Follow Us</h3>
        <div class="flex space-x-4">
            <a href="#" class="text-blue-600 hover:text-blue-800 transform hover:scale-110 transition duration-300">
                <!-- Facebook Icon -->
                <svg class="h-6 w-6" fill="currentColor" viewBox="0 0 24 24">
                    <path d="M22.675 0h-21.35C.594 0 0 .592 0 1.326v21.348C0 23.406.594 24 1.325 24h11.495v-9.294H9.692v-3.622h3.128V8.414c0-3.1 1.894-4.788 4.659-4.788 1.325 0 2.463.099 2.794.143v3.24l-1.918.001c-1.504 0-1.794.715-1.794 1.762v2.31h3.587l-.467 3.622h-3.12V24h6.116c.73 0 1.324-.594 1.324-1.326V1.326C24 .592 23.406 0 22.675 0z"/>
                </svg>
            </a>
            <a href="#" class="text-blue-400 hover:text-blue-600 transform hover:scale-110 transition duration-300">
                <!-- Twitter Icon -->
                <svg class="h-6 w-6" fill="currentColor" viewBox="0 0 24 24">
                    <path d="M24 4.557a9.83 9.83 0 01-2.828.775A4.932 4.932 0 0023.337 3.1a9.864 9.864 0 01-3.127 1.196 4.924 4.924 0 00-8.39 4.49A13.978 13.978 0 011.671 3.149a4.924 4.924 0 001.523 6.573 4.897 4.897 0 01-2.23-.616c-.054 2.281 1.581 4.415 3.949 4.89a4.935 4.935 0 01-2.224.084 4.928 4.928 0 004.6 3.417A9.867 9.867 0 010 19.54a13.94 13.94 0 007.548 2.212c9.142 0 14.307-7.721 13.995-14.646A10.025 10.025 0 0024 4.557z"/>
                </svg>
            </a>
        </div>
    </div>

</section>

<!-- Footer Include -->
<%@ include file="footer.jsp" %>

<!-- Animations -->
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

</body>
</html>