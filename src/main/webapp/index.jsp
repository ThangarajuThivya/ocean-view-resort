<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Ocean View Resort</title>

    <script src="https://cdn.tailwindcss.com"></script>

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css"/>

</head>

<body class="bg-gray-100">

<!-- Include Header -->
<jsp:include page="header.jsp"/>

<!-- HERO SECTION -->
<section class="h-screen bg-cover bg-center flex items-center justify-center text-white"
         style="background-image: url('https://images.unsplash.com/photo-1507525428034-b723cf961d3e');">

    <div class="text-center bg-black bg-opacity-50 p-10 rounded-xl animate__animated animate__fadeInDown">
        <h1 class="text-5xl font-bold mb-6">
            Welcome to Ocean View Resort
        </h1>
        <p class="text-xl mb-6">
            Discover luxury, comfort, and breathtaking ocean sunsets.
        </p>
        <a href="rooms.jsp"
           class="bg-blue-600 px-6 py-3 rounded-lg text-lg hover:bg-blue-700 transition">
            Explore Rooms
        </a>
    </div>
</section>

<!-- ABOUT SECTION -->
<section class="container mx-auto py-20 px-6 text-center">
    <h2 class="text-3xl font-bold mb-8 text-gray-800">Why Choose Us?</h2>

    <div class="grid md:grid-cols-3 gap-10">

        <div class="bg-white p-8 rounded-2xl shadow-lg hover:shadow-xl transition">
            <h3 class="text-xl font-semibold mb-4">Luxury Rooms</h3>
            <p>Elegant rooms with sea views and premium comfort.</p>
        </div>

        <div class="bg-white p-8 rounded-2xl shadow-lg hover:shadow-xl transition">
            <h3 class="text-xl font-semibold mb-4">Infinity Pool</h3>
            <p>Relax in our oceanfront infinity pool.</p>
        </div>

        <div class="bg-white p-8 rounded-2xl shadow-lg hover:shadow-xl transition">
            <h3 class="text-xl font-semibold mb-4">Fine Dining</h3>
            <p>Enjoy world-class cuisine prepared by top chefs.</p>
        </div>

    </div>
</section>

<!-- ROOM SHOWCASE -->
<section class="bg-gray-200 py-20">
    <div class="container mx-auto px-6 text-center">

        <h2 class="text-3xl font-bold mb-10 text-gray-800">Featured Rooms</h2>

        <div class="grid md:grid-cols-3 gap-8">

            <div class="bg-white rounded-2xl shadow-lg overflow-hidden hover:scale-105 transition">
                <img src="https://images.unsplash.com/photo-1618773928121-c32242e63f39"
                     class="w-full h-60 object-cover">
                <div class="p-6">
                    <h3 class="text-xl font-semibold">Deluxe Room</h3>
                    <p class="text-gray-600">Starting from LKR 15,000</p>
                </div>
            </div>

            <div class="bg-white rounded-2xl shadow-lg overflow-hidden hover:scale-105 transition">
                <img src="https://images.unsplash.com/photo-1582719478250-c89cae4dc85b"
                     class="w-full h-60 object-cover">
                <div class="p-6">
                    <h3 class="text-xl font-semibold">Ocean Suite</h3>
                    <p class="text-gray-600">Starting from LKR 25,000</p>
                </div>
            </div>

            <div class="bg-white rounded-2xl shadow-lg overflow-hidden hover:scale-105 transition">
                <img src="https://images.unsplash.com/photo-1584132915807-fd1f5fbc078f?auto=format&fit=crop&w=1200&q=80"
                     class="w-full h-60 object-cover"
                     alt="Family Villa">
                <div class="p-6">
                    <h3 class="text-xl font-semibold">Family Villa</h3>
                    <p class="text-gray-600">Starting from LKR 40,000</p>
                </div>
            </div>

        </div>
    </div>
</section>

<!-- CALL TO ACTION -->
<section class="bg-blue-700 text-white text-center py-20">
    <h2 class="text-3xl font-bold mb-6">Ready for Your Dream Vacation?</h2>
    <a href="login.jsp"
       class="bg-white text-blue-700 px-8 py-3 rounded-lg text-lg font-semibold hover:bg-gray-200 transition">
        Book Your Stay Now
    </a>
</section>

<!-- Include Footer -->
<jsp:include page="footer.jsp"/>

</body>
</html>