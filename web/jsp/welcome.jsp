<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Welcome - AAMart</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        body {
            font-family: 'Inter', sans-serif;
        }
        .btn-danger {
            background-color: #000000;
            color: #FFE8DB;
        }
        .btn-danger:hover {
            background-color: #333333;
        }
    </style>
    <script>
        function toggleSidebar() {
            document.getElementById('sidebar').classList.toggle('sidebar-hidden');
        }
    </script>
</head>
<body class="bg-gray-50 min-h-screen flex">
    <jsp:include page="/jsp/navbar.jsp" />
    <main class="flex-1 p-4 md:p-6 md:ml-64 max-w-screen-xl mx-auto flex items-center justify-center">
        <button class="md:hidden fixed top-4 right-4 z-50 text-black focus:outline-none" onclick="toggleSidebar()">
            <i class="fas fa-bars text-2xl"></i>
        </button>
        <div class="bg-white rounded-xl shadow-md p-6 max-w-md mx-auto">
            <h2 class="text-3xl font-bold text-black mb-4">
                <i class="fas fa-user-check mr-2"></i> Welcome, <%= ((com.ecommerce.model.User) session.getAttribute("user")).getName() %>!
            </h2>
            <p class="text-lg text-black mb-6">You are now logged in.</p>
            <a href="<%=request.getContextPath()%>/user/logout"
               class="btn-danger px-4 py-2 rounded-lg hover:scale-105 transition-transform inline-block">
                <i class="fas fa-sign-out-alt mr-2"></i> Logout
            </a>
        </div>
    </main>
</body>
</html>