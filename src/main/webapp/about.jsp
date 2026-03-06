<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>About Us - Ocean View Room Rent</title>
    <!-- Tailwind CSS CDN -->
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100">

<!-- Header Include -->
<%@ include file="header.jsp" %>

<!-- Hero Section -->
<section class="bg-blue-500 text-white py-16 animate-fadeUp">
    <div class="container mx-auto text-center">
        <h1 class="text-4xl md:text-5xl font-bold mb-4">About Ocean View Room Rent</h1>
        <p class="text-lg md:text-xl">Providing premium rooms with stunning ocean views since 2026.</p>
    </div>
</section>

<!-- Our Story Section -->
<section class="container mx-auto px-6 py-12 grid grid-cols-1 md:grid-cols-2 gap-12 items-center">

    <div class="animate-fadeUp delay-150">
        <h2 class="text-3xl font-bold mb-4">Our Story</h2>
        <p class="text-gray-700 mb-4">
            Ocean View Room Rent was founded with a mission to provide comfortable, modern rooms by the sea.
            Our goal is to make every guest’s stay memorable with easy booking, excellent service, and breathtaking ocean views.
        </p>
        <p class="text-gray-700">
            We are committed to ensuring top-quality accommodations while maintaining a friendly, welcoming environment for every visitor.
        </p>
    </div>

    <div class="animate-fadeUp delay-300">
        <img src="images/about.jpg"
             alt="Ocean View Rooms"
             class="rounded-lg shadow-lg w-full object-cover h-80 md:h-96">
    </div>
</section>

<!-- Our Vision & Values -->
<section class="bg-white py-12">
    <div class="container mx-auto px-6 text-center animate-fadeUp">
        <h2 class="text-3xl font-bold mb-8">Our Vision & Values</h2>

        <div class="grid grid-cols-1 md:grid-cols-3 gap-8">
            <div class="bg-gray-100 p-6 rounded-lg shadow-lg hover:shadow-xl transition duration-300 transform hover:scale-105">
                <h3 class="text-xl font-semibold mb-2">Comfort</h3>
                <p class="text-gray-700">We ensure all our rooms are modern, clean, and equipped with all essential amenities.</p>
            </div>
            <div class="bg-gray-100 p-6 rounded-lg shadow-lg hover:shadow-xl transition duration-300 transform hover:scale-105">
                <h3 class="text-xl font-semibold mb-2">Service</h3>
                <p class="text-gray-700">Our staff is dedicated to providing excellent service to make your stay hassle-free.</p>
            </div>
            <div class="bg-gray-100 p-6 rounded-lg shadow-lg hover:shadow-xl transition duration-300 transform hover:scale-105">
                <h3 class="text-xl font-semibold mb-2">Experience</h3>
                <p class="text-gray-700">We aim to create memorable experiences with beautiful ocean views and relaxing ambiance.</p>
            </div>
        </div>
    </div>
</section>

<!-- Meet Our Team -->
<section class="container mx-auto px-6 py-12 animate-fadeUp delay-150">
    <h2 class="text-3xl font-bold mb-8 text-center">Meet Our Team</h2>
    <div class="grid grid-cols-1 md:grid-cols-3 gap-8">
        <div class="bg-white p-6 rounded-lg shadow-lg hover:shadow-xl transition duration-300 transform hover:scale-105 text-center">
            <img src="images/team1.jpg" alt="CEO" class="w-32 h-32 mx-auto rounded-full mb-4 object-cover">
            <h3 class="text-xl font-semibold">John Smith</h3>
            <p class="text-gray-500">CEO & Founder</p>
        </div>
        <div class="bg-white p-6 rounded-lg shadow-lg hover:shadow-xl transition duration-300 transform hover:scale-105 text-center">
            <img src="images/team2.jpg" alt="Manager" class="w-32 h-32 mx-auto rounded-full mb-4 object-cover">
            <h3 class="text-xl font-semibold">Jane Doe</h3>
            <p class="text-gray-500">Operations Manager</p>
        </div>
        <div class="bg-white p-6 rounded-lg shadow-lg hover:shadow-xl transition duration-300 transform hover:scale-105 text-center">
            <img src="images/team3.jpg" alt="Support" class="w-32 h-32 mx-auto rounded-full mb-4 object-cover">
            <h3 class="text-xl font-semibold">Alice Lee</h3>
            <p class="text-gray-500">Customer Support</p>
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