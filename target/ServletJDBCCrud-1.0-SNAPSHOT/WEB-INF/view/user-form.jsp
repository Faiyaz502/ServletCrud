<%@ page contentType="text/html;charset=UTF-8" %>
<html>
<head>
    <title>User Form</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100 min-h-screen flex items-center justify-center p-6">

  <div class="bg-white shadow-lg rounded-lg max-w-md w-full p-8">
    <h2 class="text-2xl font-semibold text-center mb-6 text-sky-600">
      ${user != null ? 'Edit User' : 'Add User'}
    </h2>

    <form action="${user != null ? 'update' : 'insert'}" method="post" class="space-y-6">
      <input type="hidden" name="id" value="${user != null ? user.id : ''}" />
      
      <div>
        <label for="name" class="block mb-2 font-medium text-gray-700">Name</label>
        <input 
          type="text" 
          name="name" 
          id="name" 
          value="${user != null ? user.name : ''}" 
          required 
          class="w-full px-4 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-sky-500" 
          placeholder="Enter name"
        />
      </div>

      <div>
        <label for="email" class="block mb-2 font-medium text-gray-700">Email</label>
        <input 
          type="email" 
          name="email" 
          id="email" 
          value="${user != null ? user.email : ''}" 
          required 
          class="w-full px-4 py-2 border border-gray-300 rounded-md focus:outline-none focus:ring-2 focus:ring-sky-500" 
          placeholder="Enter email"
        />
      </div>

      <button 
        type="submit" 
        class="w-full bg-sky-600 hover:bg-sky-700 text-white font-semibold py-3 rounded-md transition duration-300"
      >
        Save
      </button>
    </form>

    <div class="text-center mt-4">
      <a href="list" class="text-sky-600 hover:underline font-medium">Back to List</a>
    </div>
  </div>

</body>
</html>