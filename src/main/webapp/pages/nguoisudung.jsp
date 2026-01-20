<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>User Management</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container">
<c:url value="/page" var="url" />
		<c:url value="/admin" var="adminUrl" />

		<nav class="navbar navbar-expand-sm bg-dark sticky-top shadow-sm mb-4" style="background: linear-gradient(to right, #000000, #333333); border-radius: 8px;">
  <div class="container">
    <a class="navbar-brand fw-bold text-warning fs-4" href="${adminUrl}/home">ADMINISTRATION TOOL</a>

    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#adminNavbar">
      <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse" id="adminNavbar">
      <ul class="navbar-nav ms-auto">
        <li class="nav-item">
          <a class="nav-link text-success fw-semibold" href="${adminUrl}/home">HOME</a>
        </li>
        <li class="nav-item">
          <a class="nav-link text-success fw-semibold" href="${adminUrl}/video">VIDEOS</a>
        </li>
        <li class="nav-item">
          <a class="nav-link text-success fw-semibold" href="${adminUrl}/user">USERS</a>
        </li>
        <li class="nav-item">
          <a class="nav-link text-success fw-semibold" href="${adminUrl}/favorite">REPORT</a>
        </li>
      </ul>
    </div>
  </div>
</nav>
  <h2 class="mb-4">👤 QUẢN LÍ NGƯỜI DÙNG</h2>

  <!-- Tabs -->
  <ul class="nav nav-tabs" id="userTabs" role="tablist">
    <li class="nav-item" role="presentation">
      <button class="nav-link active" id="list-tab" data-bs-toggle="tab" data-bs-target="#list" type="button" role="tab">USER LIST</button>
    </li>
    <li class="nav-item" role="presentation">
      <button class="nav-link" id="edit-tab" data-bs-toggle="tab" data-bs-target="#edit" type="button" role="tab">USER EDITION</button>
    </li>
  </ul>

  <!-- Tab Content -->
  <div class="tab-content pt-3" id="userTabsContent">
    <!-- USER LIST -->
    <!-- USER LIST -->
<div class="tab-pane fade <c:if test="${!editMode}">show active</c:if>" id="list" role="tabpanel">
  <table class="table table-bordered">
    <thead class="table-light">
      <tr>
        <th>Username</th>
        <th>Password</th>
        <th>Fullname</th>
        <th>Email</th>
        <th>Role</th>
        <th></th>
      </tr>
    </thead>
    <tbody>
       <c:forEach var="ct" items="${us}" >
        <tr>
          <td>${ct.id}</td>
          <td>${ct.password}</td>
          <td>${ct.fullname}</td>
          <td>${ct.email}</td>
          <td>${ct.admin ? 'Admin' : 'User'}</td>
          <td><a href="${pageContext.request.contextPath}/user/edit/${ct.id}" class="btn btn-sm btn-outline-primary">Edit</a></td>
        </tr>
      </c:forEach>
    </tbody>
  </table>
</div>

<!-- USER EDITION -->
<div class="tab-pane fade <c:if test="${editMode}">show active</c:if>" id="edit" role="tabpanel">
  <form method="post">
    <div class="mb-3">
      <label for="username" class="form-label">Username</label>
      <input type="text" class="form-control" id="username" name="id" value="${item.id}">
    </div>

    <div class="mb-3">
      <label for="password" class="form-label">Password</label>
      <input type="password" class="form-control" id="password" name="password" value="${item.password}">
    </div>

    <div class="mb-3">
      <label for="fullname" class="form-label">Fullname</label>
      <input type="text" class="form-control" id="fullname" name="fullname" value="${item.fullname}">
    </div>

    <div class="mb-3">
      <label for="email" class="form-label">Email Address</label>
      <input type="email" class="form-control" id="email" name="email" value="${item.email}">
    </div>

    <div class="mb-3">
      <label for="role" class="form-label">Role</label>
      <select class="form-select" id="role" name="admin">
        <option value="true" <c:if test="${item.admin}">selected</c:if>>Admin</option>
        <option value="false" <c:if test="${!item.admin}">selected</c:if>>User</option>
      </select>
    </div>

    <div class="d-flex gap-2">
      <button formaction="${pageContext.request.contextPath}/user/create" type="submit" class="btn btn-primary">Create</button>
      <button formaction="${pageContext.request.contextPath}/user/update" type="submit" class="btn btn-success">Update</button>
      <button formaction="${pageContext.request.contextPath}/user/delete" type="submit" class="btn btn-danger">Delete</button>
      <button formaction="${pageContext.request.contextPath}/user/reset" type="submit" class="btn btn-secondary">Reset</button>
    </div>
  </form>
</div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>