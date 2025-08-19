<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <title>User Management</title>

    <!%-- Tailwind CSS --%>
    <script src="https://cdn.tailwindcss.com"></script>
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" />

    <style>
        body {
            margin: 0;
            font-family: 'Inter', sans-serif;
            background: linear-gradient(270deg, #667eea, #764ba2, #667eea, #764ba2);
            background-size: 800% 800%;
            animation: gradientAnimation 20s ease infinite;
        }

    </style>
</head>
<body class="min-h-screen flex flex-col items-center p-8 text-gray-900">

    <div class="bg-white/80 dark:bg-gray-900/80 backdrop-blur-md rounded-3xl shadow-xl w-full max-w-5xl p-8">
        <h1 class="text-4xl font-extrabold mb-8 text-center flex items-center justify-center gap-3 text-indigo-700">
            <i class="fa-solid fa-users"></i>
            User Management
        </h1>

        <!-- Buttons -->
        <div class="flex flex-wrap justify-center gap-5 mb-10">
            <a href="new" class="btn-primary flex items-center gap-2 px-6 py-3 rounded-xl shadow hover:shadow-lg transition">
                <i class="fa-solid fa-user-plus"></i> Add User
            </a>
            <a href="insert" class="btn-secondary flex items-center gap-2 px-6 py-3 rounded-xl shadow hover:shadow-lg transition">
                <i class="fa-solid fa-file-import"></i> Insert
            </a>
            <a href="delete" class="btn-danger flex items-center gap-2 px-6 py-3 rounded-xl shadow hover:shadow-lg transition">
                <i class="fa-solid fa-trash-can"></i> Delete
            </a>
            <a href="edit" class="btn-warning flex items-center gap-2 px-6 py-3 rounded-xl shadow hover:shadow-lg transition">
                <i class="fa-solid fa-pen-to-square"></i> Edit
            </a>
            <a href="update" class="btn-info flex items-center gap-2 px-6 py-3 rounded-xl shadow hover:shadow-lg transition">
                <i class="fa-solid fa-rotate"></i> Update
            </a>
            <a href="other" class="btn-muted flex items-center gap-2 px-6 py-3 rounded-xl shadow hover:shadow-lg transition">
                <i class="fa-solid fa-gear"></i> Other
            </a>
        </div>

        <!-- User Cards List -->
        <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
            <c:forEach var="user" items="${listUser}">
                <div class="bg-white rounded-xl shadow-md p-5 hover:shadow-lg transition cursor-pointer flex flex-col justify-between">
                    <div class="mb-4">
                        <h2 class="text-xl font-semibold text-indigo-600 flex items-center gap-2">
                            <i class="fa-solid fa-id-badge"></i> ID: ${user.id}
                        </h2>
                        <p class="text-lg font-medium mt-1 flex items-center gap-2">
                            <i class="fa-solid fa-user"></i> ${user.name}
                        </p>
                        <p class="text-gray-600 mt-1 flex items-center gap-2">
                            <i class="fa-solid fa-envelope"></i> ${user.email}
                        </p>
                    </div>
                    <div class="flex gap-3">
                        <a href="edit?id=${user.id}" 
                           class="flex-1 bg-indigo-600 text-white rounded-lg py-2 flex items-center justify-center gap-2 hover:bg-indigo-700 transition">
                            <i class="fa-solid fa-pen"></i> Edit
                        </a>
                        <a href="delete?id=${user.id}" 
                           onclick="return confirm('Are you sure you want to delete this user?');"
                           class="flex-1 bg-red-600 text-white rounded-lg py-2 flex items-center justify-center gap-2 hover:bg-red-700 transition">
                            <i class="fa-solid fa-trash"></i> Delete
                        </a>
                    </div>
                </div>
            </c:forEach>
            <c:if test="${empty listUser}">
                <p class="col-span-full text-center text-gray-500 italic">No users found.</p>
            </c:if>
        </div>

    </div>

</body>
</html>