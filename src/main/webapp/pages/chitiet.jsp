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

<title>Chi tiết</title>
</head>
<body>
	<div class="container">
	<c:url value="/page" var="url" />
		<nav class="navbar navbar-expand-sm  bg-dark-subtle sticky-top">
			<!-- expand mở rộng phần tử -->
			<div class="container">
				<button class="navbar-toggler" type="button"
					data-bs-toggle="collapse" data-bs-target="#collapsibleNavbar">
					<!--toggler: bật tắt menu-->
					<span class="navbar-toggler-icon"></span>
				</button>
				<div class="collapse navbar-collapse" id="collapsibleNavbar">
					<ul class="navbar-nav me-auto">
						<!-- me-auto: căn trái-->
						<li class="nav-item"><a class="nav-link fw-bold fs-3"
							href="${url}/home">Online Entertainment</a></li>
						<li class="nav-item"><a class="nav-link fs-5" href="${url}/favorites">My
								Favorites</a></li>
						<li class="nav-item dropdown"><a
							class="nav-link dropdown-toggle fs-5" href="#" role="button"
							data-bs-toggle="dropdown"><i class="fa-solid fa-user"></i> My
								Accoun</a>
							<ul class="dropdown-menu">
								<li><a class="dropdown-item" href="${url}/login">Login</a></li>
								<li><a class="dropdown-item" href="${url}/fgpassword">Forgot Password</a></li>
								<li><a class="dropdown-item" href="${url}/registration">Registration</a></li>
								<li><a class="dropdown-item" href="${url}/logoff">Logoff</a></li>
								<li><a class="dropdown-item" href="${url}/Change">Change Password</a></li>
								<li><a class="dropdown-item" href="${url}/Edit">Edit Profile</a></li>
							</ul></li>
					</ul>
				</div>
			</div>
		</nav>
		<section class="mt-5">
			<div class="row">
				<div class="col-8 mb-5">
					<div class="card">
						<img src="../images/${vi.poster}" class="card-img-top p-4">
						<div class="card-header bg-dark-subtle fw-bold ">${vi.title}</div>
						<div class="card-header fw-bold p-5">${vi.description}</div>
						<div class="card-body">
							<div class=" d-flex justify-content-end">
								<!--mb: margin bottom -->
								<button class="btn  shadow text-dark me-2">LIKE</button>
								<button class="btn  shadow text-dark" data-bs-toggle="modal"
									data-bs-target="#myModal">SHARE</button>
							</div>
						</div>
					</div>
				</div>
				<div class="col-4">
					<ul class="list-group">
						<c:forEach var="v" items="${vis}">
							<li
							class="list-group-item  list-group-item-action d-flex justify-content-between align-items-center mb-3">
							<div class="col-md-4 p-1">
								<a href="${url}/chitiet?Id=${v.id}"><img src="../images/${v.poster}"
								class="card-img-top p-4 "></a>
							</div>
							<div class="col-md-8 p-2">
								<h5 class="card-title ">${v.title}</h5>
							</div>
						</li>
						</c:forEach>
					</ul>
				</div>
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