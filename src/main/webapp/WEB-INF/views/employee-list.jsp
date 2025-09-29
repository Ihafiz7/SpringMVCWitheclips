<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Employee List</title>
    <style>
        :root {
            --primary-color: #4f46e5;
            --secondary-color: #6366f1;
            --success-color: #22c55e;
            --danger-color: #ef4444;
            --bg-color: #f9fafb;
            --text-color: #111827;
            --table-header-bg: #e5e7eb;
        }

        body {
            margin: 0;
            padding: 40px;
            font-family: 'Inter', sans-serif;
            background-color: var(--bg-color);
            color: var(--text-color);
        }

        h2 {
            text-align: center;
            font-weight: 600;
            margin-bottom: 30px;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
        }

        .top-bar {
            display: flex;
            justify-content: flex-end;
            margin-bottom: 15px;
        }

        .top-bar a {
            background: var(--primary-color);
            color: white;
            padding: 10px 18px;
            border-radius: 6px;
            text-decoration: none;
            font-weight: 500;
            transition: background 0.3s ease;
        }

        .top-bar a:hover {
            background: var(--secondary-color);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: white;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
        }

        th, td {
            padding: 16px 20px;
            text-align: left;
        }

        th {
            background: var(--table-header-bg);
            font-weight: 600;
            font-size: 15px;
        }

        tr:nth-child(even) {
            background-color: #f3f4f6;
        }

        tr:hover {
            background-color: #e0e7ff;
            transition: background-color 0.2s ease;
        }

        .actions a {
            text-decoration: none;
            padding: 8px 12px;
            border-radius: 4px;
            font-size: 14px;
            margin-right: 8px;
            font-weight: 500;
            transition: all 0.3s ease;
        }

        .edit-btn {
            background-color: var(--success-color);
            color: white;
        }

        .edit-btn:hover {
            background-color: #16a34a;
        }

        .delete-btn {
            background-color: var(--danger-color);
            color: white;
        }

        .delete-btn:hover {
            background-color: #dc2626;
        }

        @media (max-width: 768px) {
            table, thead, tbody, th, td, tr {
                display: block;
            }

            thead {
                display: none;
            }

            tr {
                margin-bottom: 15px;
                box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
                border-radius: 6px;
                overflow: hidden;
            }

            td {
                padding: 12px;
                text-align: right;
                position: relative;
            }

            td::before {
                content: attr(data-label);
                position: absolute;
                left: 12px;
                text-align: left;
                font-weight: 600;
            }

            .actions {
                text-align: center;
            }
        }
    </style>
</head>
<body>

<div class="container">
    <h2>Employee List</h2>

    <div class="top-bar">
        <a href="${pageContext.request.contextPath}/employees/new">+ Add Employee</a>
    </div>

    <table>
        <thead>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>DOB</th>
            <th>Department</th>
            <th>Actions</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="emp" items="${employees}">
            <tr>
                <td data-label="ID">${emp.id}</td>
                <td data-label="Name">${emp.name}</td>
                <td data-label="Email">${emp.email}</td>
                <td data-label="DOB">${emp.dob}</td>
                <td data-label="Department">${emp.department}</td>
                <td data-label="Actions" class="actions">
                    <a href="${pageContext.request.contextPath}/employees/edit/${emp.id}" class="edit-btn">Edit</a>
                    <a href="${pageContext.request.contextPath}/employees/delete/${emp.id}" class="delete-btn">Delete</a>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</div>

</body>
</html>
