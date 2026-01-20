<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

<title>Yêu thích</title>
</head>
<body>
	<div class="container">
		<c:url value="/page" var="url" />
		<c:url value="/admin" var="adminUrl" />

		<nav class="navbar navbar-expand-sm bg-dark-subtle sticky-top shadow-sm mb-4">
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

									<c:if test="${sessionScope.user.admin}">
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
			<div class="row  mt-4">
				<c:forEach items="${fa}" var="d">
					<div class="col-4 mt-5">
						<div class="card h-100">
							<a href="${url}/chitiet?Id=${d.video.id}"><img
								src="../images/${d.video.poster}" class="card-img-top p-4 "></a>
							<div class="card-header bg-dark-subtle fw-bold ">${d.video.title}</div>
							<div class="card-body">
								<div class=" d-flex justify-content-end">
									<!--mb: margin bottom -->
									<button class="btn  shadow text-dark me-2">UNLIKE</button>
									<button class="btn  shadow text-dark " data-bs-toggle="modal"
										data-bs-target="#myModal">SHARE</button>
								</div>
							</div>
						</div>
					</div>
				</c:forEach>
			</div>

			<div class="modal" id="myModal">
				<div class="modal-dialog">
					<div class="modal-content">
						<div class="modal-header">
							<h4 class="modal-title">Send video to your friend</h4>
							<button type="button" class="btn-close" data-bs-dismiss="modal"></button>

						</div>

						<div class="modal-body">
							<div class="card">
								<div class="card-body">
									<laBel class="form-label">YOUR FRIEND'S EMAIL?</laBel>
									<form action="">
										<input type="email" class="form-control">
									</form>
								</div>
								<div class="card-footer">
									<div class=" d-flex justify-content-end">
										<!--mb: margin bottom -->
										<button class="btn  shadow text-dark me-2">Send</button>
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>
		</section>
		<footer class="row bg-dark p-3 mt-5">
			<p class="text-center text-light">©Copyright by FPT Polytechnic</p>
		</footer>
	</div>
</body>
</html>