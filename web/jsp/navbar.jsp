<%@ page import="com.ecommerce.model.User" %>
<%
    User loggedUser = (User) session.getAttribute("user");
%>
<!DOCTYPE html>
<html>
<head>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body { font-family: 'Poppins', sans-serif; }
    </style>
</head>
<body class="bg-gray-100 flex">

    <!-- Sidebar -->
    <aside class="w-64 bg-gray-900 text-white flex flex-col p-4 shadow-lg h-screen">
        <!-- Logo -->
        <div class="flex items-center justify-between mb-8">
            <a href="<%=request.getContextPath()%>/" class="text-2xl font-bold hover:text-gray-300 flex items-center">
                <i class="fas fa-store mr-2"></i> AAMart
            </a>
        </div>

        <!-- Menu -->
        <nav class="flex-1 space-y-2">
            <a href="<%=request.getContextPath()%>/" class="flex items-center px-4 py-2 rounded-lg hover:bg-gray-700 hover:text-gray-200">
                <i class="fas fa-home mr-2"></i> Home
            </a>
            <a href="<%=request.getContextPath()%>/products" class="flex items-center px-4 py-2 rounded-lg hover:bg-gray-700 hover:text-gray-200">
                <i class="fas fa-shopping-bag mr-2"></i> Products
            </a>
            <a href="<%=request.getContextPath()%>/cart" class="flex items-center px-4 py-2 rounded-lg hover:bg-gray-700 hover:text-gray-200">
                <i class="fas fa-shopping-cart mr-2"></i> Cart
            </a>
            <a href="<%=request.getContextPath()%>/orders" class="flex items-center px-4 py-2 rounded-lg hover:bg-gray-700 hover:text-gray-200">
                <i class="fas fa-box-open mr-2"></i> Orders
            </a>
        </nav>

        <!-- User section -->
        <div class="mt-auto space-y-2">
            <% if (loggedUser != null) { %>
                <span class="flex items-center px-4 py-2 text-sm text-gray-300">
                    <i class="fas fa-user mr-2"></i> <%= loggedUser.getName() %>
                </span>
                <a href="<%=request.getContextPath()%>/user/logout" class="flex items-center px-4 py-2 bg-white text-black rounded-lg hover:bg-gray-200 transition-transform transform hover:scale-105">
                    <i class="fas fa-sign-out-alt mr-2"></i> Logout
                </a>
            <% } else { %>
                <a href="<%=request.getContextPath()%>/jsp/login.jsp" class="flex items-center px-4 py-2 bg-white text-black rounded-lg hover:bg-gray-200 transition-transform transform hover:scale-105">
                    <i class="fas fa-sign-in-alt mr-2"></i> Login
                </a>
                <a href="<%=request.getContextPath()%>/jsp/register.jsp" class="flex items-center px-4 py-2 bg-white text-black rounded-lg hover:bg-gray-200 transition-transform transform hover:scale-105">
                    <i class="fas fa-user-plus mr-2"></i> Register
                </a>
            <% } %>
        </div>
    </aside>

    <!-- Main content placeholder -->
    <main class="flex-1 p-6">
        <!-- Page content goes here -->
        <h1 class="text-3xl font-bold text-gray-900">Welcome to AAMart!</h1>
    </main>

</body>
</html>
