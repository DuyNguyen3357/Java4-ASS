<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Video Insights</title>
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
  <h2 class="mb-4">📊 Thống Kê</h2>

  <!-- Tabs -->
  <ul class="nav nav-tabs" id="videoTabs" role="tablist">
    <li class="nav-item">
      <button class="nav-link active" data-bs-toggle="tab" data-bs-target="#favorites" type="button">Favorites</button>
    </li>
    <li class="nav-item">
      <button class="nav-link" data-bs-toggle="tab" data-bs-target="#favoriteUsers" type="button">Favorite Users</button>
    </li>
    <li class="nav-item">
      <button class="nav-link" data-bs-toggle="tab" data-bs-target="#sharedFriends" type="button">Shared Friends</button>
    </li>
  </ul>

  <!-- Tab Content -->
  <div class="tab-content pt-3">
    <!-- Favorites Tab -->
    <div class="tab-pane fade show active" id="favorites">
      <table class="table table-bordered">
       <thead class="table-light">
          <tr>
            <th>Video Title</th>
            <th>Favorite Count</th>
            <th>Date</th>
            <th></th>
          </tr>
        </thead>
        <tbody>
         <c:forEach var="ct" items="${favorites}" >
				<tr>
					<td>${ct.video.title}</td>
					<td>${ct.video.views}</td>
					<td>${ct.likeDate}</td>
					<td><a href="#" class="btn btn-sm btn-outline-primary">Edit</a></td>
				</tr>
			</c:forEach>
        </tbody>
      </table>
    </div>

    <!-- Favorite Users Tab -->
    <div class="tab-pane fade" id="favoriteUsers">
      <table class="table table-bordered">
        <thead class="table-light">
          <tr>
            <th>Username</th>
            <th>Fullname</th>
            <th>Email</th>
            <th>Favorite Date</th>
          </tr>
        </thead>
        <tbody>
          <c:forEach var="ct" items="${favorites}" >
				<tr>
					<td>${ct.user.id}</td>
					<td>${ct.user.fullname}</td>
					<td>${ct.user.email}</td>
					<td>${ct.likeDate}</td>
					<td><a href="#" class="btn btn-sm btn-outline-primary">Edit</a></td>
				</tr>
			</c:forEach>
        </tbody>
      </table>
    </div>

    <!-- Shared Friends Tab -->
    <div class="tab-pane fade" id="sharedFriends">
      <table class="table table-bordered">
        <thead class="table-light">
          <tr>
            <th>Sender Name</th>
            <th>Sender Email</th>
            <th>Receiver Email</th>
            <th>Sent Date</th>
          </tr>
        </thead>
        <tbody>
        <tr>
        <td>Hướng dẫn Java cơ bản</td>	<td>duynguyen@</td> <td>nn43ahh@</td>	<td>2025-11-01 00:00:00.0</td>
        </tr>
        </tbody>
      </table>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>