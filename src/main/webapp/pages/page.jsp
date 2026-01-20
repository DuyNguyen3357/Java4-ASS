<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Online Entertainment</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
	<div class="container">
		<c:url value="/page" var="url" />
		<c:url value="/admin" var="adminUrl" />

		<nav class="navbar navbar-expand-sm bg-dark-subtle sticky-top shadow-sm mb-4" style=" border-radius: 8px;">
			<div class="container">
				<button class="navbar-toggler" type="button"
					data-bs-toggle="collapse" data-bs-target="#collapsibleNavbar">
					<span class="navbar-toggler-icon"></span>
				</button>
				<div class="collapse navbar-collapse" id="collapsibleNavbar">
					<ul class="navbar-nav me-auto w-100 align-items-center">

						<li class="nav-item">
							<a class="nav-link fw-bold fs-3 text-primary" href="${url}/home">Online Entertainment</a>
						</li>
						<li class="nav-item">
							<a class="nav-link fs-5" href="${url}/favorites">My Favorites</a>
						</li>

						<li class="nav-item dropdown ms-auto">
							<a class="nav-link dropdown-toggle fs-5" href="#" role="button" data-bs-toggle="dropdown">
								<i class="fa-solid fa-user"></i>
								<c:choose>
									<c:when test="${not empty sessionScope.user}">
										Hi, ${sessionScope.user.fullname}
									</c:when>
									<c:otherwise>
										My Account
									</c:otherwise>
								</c:choose>
							</a>

							<ul class="dropdown-menu dropdown-menu-end">
								<c:if test="${empty sessionScope.user}">
									<li><a class="dropdown-item" href="${url}/login">Login</a></li>
									<li><a class="dropdown-item" href="${url}/registration">Registration</a></li>
									<li><a class="dropdown-item" href="${url}/fgpassword">Forgot Password</a></li>
								</c:if>

								<c:if test="${not empty sessionScope.user}">
									<li><a class="dropdown-item" href="${url}/logoff">Logoff</a></li>
									<li><a class="dropdown-item" href="${url}/Change">Change Password</a></li>
									<li><a class="dropdown-item" href="${url}/Edit">Edit Profile</a></li>

									<c:if test="${not empty sessionScope.user}">
										<li><hr class="dropdown-divider"></li>
										<li><a class="dropdown-item text-danger fw-bold" href="${adminUrl}/home">Administration</a></li>
									</c:if>
								</c:if>
							</ul>
						</li>
					</ul>
				</div>
			</div>
		</nav>

		<section class="mt-5">
			<div class="row">
				<c:forEach items="${list}" var="d">
					<div class="col-md-4 col-sm-6 mt-4">
						<div class="card h-100 shadow-sm">
							<a href="${url}/chitiet?Id=${d.id}">
								<img src="${pageContext.request.contextPath}/images/${d.poster}" class="card-img-top p-2" style="height: 300px; object-fit: cover;" alt="${d.title}">
							</a>

							<div class="card-body">
								<h5 class="card-title text-truncate" title="${d.title}">${d.title}</h5>
							</div>

							<div class="card-footer bg-white border-top-0">
								<div class="d-flex justify-content-end gap-2">

									<a href="${url}/like?id=${d.id}" class="btn btn-outline-primary shadow-sm">
										<i class="fa-regular fa-thumbs-up"></i> LIKE
									</a>

									<a href="${url}/share?id=${d.id}" class="btn btn-outline-danger shadow-sm">
										<i class="fa-solid fa-share"></i> SHARE
									</a>

								</div>
							</div>
						</div>
					</div>
				</c:forEach>
			</div>

			<div class="mt-5 d-flex justify-content-center">
				<nav aria-label="Page navigation">
					<ul class="pagination">
						<li class="page-item"><a class="page-link" href="#">|<</a></li>
						<li class="page-item"><a class="page-link" href="#"><<</a></li>
						<li class="page-item"><a class="page-link" href="#">>></a></li>
						<li class="page-item"><a class="page-link" href="#">>|</a></li>
					</ul>
				</nav>
			</div>
		</section>

		<footer class="bg-dark text-light text-center py-4 mt-5">
			<p class="mb-0">© 2023 Copyright by FPT Polytechnic</p>
		</footer>
	</div>
</body>
</html>