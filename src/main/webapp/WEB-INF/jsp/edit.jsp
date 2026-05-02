<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<html>
<head>
<title>Edit Patient</title>

<style>
body {
    font-family: 'Segoe UI', sans-serif;
    background: #eef7f2;
    padding: 20px;
}

.card {
    max-width: 500px;
    margin: auto;
    background: white;
    padding: 20px;
    border-radius: 12px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
}

input, select {
    width: 100%;
    padding: 8px;
    margin: 10px 0;
    border-radius: 6px;
    border: 1px solid #ccc;
}

button {
    background: #ff7043;
    color: white;
    border: none;
    padding: 10px;
    width: 100%;
    border-radius: 6px;
    cursor: pointer;
}

button:hover {
    background: #e65c2f;
}
</style>
</head>

<body>

<div class="card">
<h2>Edit Patient</h2>

<form action="/update" method="post">
    <input type="hidden" name="id" value="${patient.id}">

    Name:
    <input name="name" value="${patient.name}" required>

    Disease:
    <input name="disease" value="${patient.disease}" required>

    Doctor:
    <select name="doctor.id">
        <c:forEach var="d" items="${doctors}">
            <option value="${d.id}"
                <c:if test="${patient.doctor.id == d.id}">selected</c:if>>
                ${d.name}
            </option>
        </c:forEach>
    </select>

    <button>Update Patient</button>
</form>
</div>

</body>
</html>