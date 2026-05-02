<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<html>
<head>
<title>Hospital Management</title>

<style>
body {
    font-family: 'Segoe UI', sans-serif;
    background: #eef7f2;
    margin: 0;
    padding: 20px;
}

h2 {
    color: #2e7d32;
}

.container {
    max-width: 900px;
    margin: auto;
}

.card {
    background: white;
    padding: 20px;
    border-radius: 12px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    margin-bottom: 20px;
}

input, select {
    padding: 8px;
    margin: 5px 10px 10px 0;
    border-radius: 6px;
    border: 1px solid #ccc;
}

button {
    background: #2e7d32;
    color: white;
    border: none;
    padding: 10px 15px;
    border-radius: 6px;
    cursor: pointer;
}

button:hover {
    background: #256628;
}

table {
    width: 100%;
    border-collapse: collapse;
}

th {
    background: #2e7d32;
    color: white;
    padding: 10px;
}

td {
    padding: 10px;
    border-bottom: 1px solid #ddd;
}

tr:hover {
    background: #f1f8f4;
}

a {
    text-decoration: none;
    color: #1b5e20;
    font-weight: bold;
}

a:hover {
    color: #0d3d14;
}
</style>
</head>

<body>

<div class="container">

<div class="card">
<h2>Add Patient</h2>

<form action="/add" method="post">
    Name: <input name="name" required>
    Disease: <input name="disease" required>

    Doctor:
    <select name="doctor.id" required>
        <option value="">Select Doctor</option>
        <c:forEach var="d" items="${doctors}">
            <option value="${d.id}">${d.name}</option>
        </c:forEach>
    </select>

    <button>Add Patient</button>
</form>
</div>

<div class="card">
<h2>All Patients</h2>

<table>
<tr>
    <th>Name</th>
    <th>Disease</th>
    <th>Doctor</th>
    <th>Action</th>
</tr>

<c:forEach var="p" items="${patients}">
<tr>
    <td>${p.name}</td>
    <td>${p.disease}</td>
    <td>${p.doctor.name}</td>
    <td><a href="/edit/${p.id}">Edit</a></td>
</tr>
</c:forEach>

</table>
</div>

</div>

</body>
</html>