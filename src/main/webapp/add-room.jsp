<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Add Room - Ocean View Admin</title>

    <!-- Tailwind CSS CDN -->
    <script src="https://cdn.tailwindcss.com"></script>

    <!-- Image Preview Script -->
    <script>
        function previewImage(input) {
            const preview = document.getElementById('imgPreview');
            if (input.files && input.files[0]) {
                const reader = new FileReader();
                reader.onload = function (e) {
                    preview.src = e.target.result;
                    preview.classList.remove('hidden');
                }
                reader.readAsDataURL(input.files[0]);
            }
        }
    </script>
</head>

<body class="flex h-screen bg-gray-100">

    <!-- Sidebar -->
    <div class="w-64 bg-blue-800 text-white flex-shrink-0">
        <jsp:include page="admin-sidebar.jsp"/>
    </div>

    <!-- Main Content -->
    <div class="flex-1 overflow-auto p-8">
        <div class="w-full max-w-4xl bg-white shadow-2xl rounded-2xl p-8 mx-auto animate-fadeIn">

            <!-- Header -->
            <div class="text-center mb-8">
                <h1 class="text-3xl font-bold text-blue-600">Ocean View</h1>
                <p class="text-gray-500">Admin - Add New Room</p>
            </div>

            <!-- Success Message -->
            <% if (request.getAttribute("message") != null) { %>
                <div class="bg-green-100 text-green-700 p-3 rounded mb-4">
                    <%= request.getAttribute("message") %>
                </div>
            <% } %>

            <!-- Error Message -->
            <% if (request.getAttribute("error") != null) { %>
                <div class="bg-red-100 text-red-700 p-3 rounded mb-4">
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>

            <!-- Form -->
            <form action="RoomController" method="post" enctype="multipart/form-data" class="grid grid-cols-1 md:grid-cols-2 gap-6">

                <!-- Room Type -->
                <div>
                    <label class="block text-gray-700 font-semibold mb-2">Room Type</label>
                    <select name="roomType" class="w-full px-4 py-2 border rounded-lg focus:ring-2 focus:ring-blue-400 focus:outline-none">
                        <option value="Single">Single</option>
                        <option value="Double">Double</option>
                        <option value="Deluxe">Deluxe</option>
                        <option value="Suite">Suite</option>
                    </select>
                </div>

                <!-- Price -->
                <div>
                    <label class="block text-gray-700 font-semibold mb-2">Price (LKR)</label>
                    <input type="number" name="price" step="0.01" required
                           class="w-full px-4 py-2 border rounded-lg focus:ring-2 focus:ring-blue-400 focus:outline-none"/>
                </div>

                <!-- Image Upload -->
                <div class="md:col-span-2">
                    <label class="block text-gray-700 font-semibold mb-2">Room Image</label>
                    <input type="file" name="imageFile" accept="image/*" required onchange="previewImage(this)"
                           class="w-full px-4 py-2 border rounded-lg bg-white"/>
                    <img id="imgPreview" src="#" alt="Image Preview" class="mt-4 w-48 h-48 object-cover rounded hidden"/>
                </div>

                <!-- Description -->
                <div class="md:col-span-2">
                    <label class="block text-gray-700 font-semibold mb-2">Description</label>
                    <textarea name="description" rows="4"
                              class="w-full px-4 py-2 border rounded-lg focus:ring-2 focus:ring-blue-400 focus:outline-none"></textarea>
                </div>

                <!-- Availability -->
                <div class="flex items-center space-x-2">
                    <input type="checkbox" name="available" checked class="w-4 h-4 text-blue-600"/>
                    <label class="text-gray-700 font-medium">Available</label>
                </div>

                <!-- Submit Button -->
                <div class="md:col-span-2">
                    <button type="submit"
                            class="w-full bg-blue-500 text-white py-3 rounded-lg font-semibold hover:bg-blue-600 transition duration-300 transform hover:scale-105">
                        Add Room
                    </button>
                </div>

            </form>
        </div>
    </div>

    <!-- Animation -->
    <style>
    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(40px); }
        to { opacity: 1; transform: translateY(0); }
    }
    .animate-fadeIn { animation: fadeIn 0.8s ease-out forwards; }
    </style>

</body>
</html>