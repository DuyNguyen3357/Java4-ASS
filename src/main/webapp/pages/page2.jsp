<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ADMINISTRATION TOOL</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">
<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
	<div class="container">
		<c:url value="/page" var="url" />
		<c:url value="/admin" var="adminUrl" />

		<nav class="navbar navbar-expand-sm bg-dark sticky-top shadow-sm mb-4"
			style="background: linear-gradient(to right, #000000, #333333); border-radius: 8px;">
			<div class="container">
				<a class="navbar-brand fw-bold text-warning fs-4"
					href="${adminUrl}/home">ADMINISTRATION TOOL</a>

				<button class="navbar-toggler" type="button"
					data-bs-toggle="collapse" data-bs-target="#adminNavbar">
					<span class="navbar-toggler-icon"></span>
				</button>

				<div class="collapse navbar-collapse" id="adminNavbar">
					<ul class="navbar-nav ms-auto">
						<li class="nav-item"><a
							class="nav-link text-success fw-semibold" href="${adminUrl}/home">HOME</a>
						</li>
						<li class="nav-item"><a
							class="nav-link text-success fw-semibold"
							href="${adminUrl}/video">VIDEOS</a></li>
						<li class="nav-item"><a
							class="nav-link text-success fw-semibold" href="${adminUrl}/user">USERS</a>
						</li>
						<li class="nav-item"><a
							class="nav-link text-success fw-semibold"
							href="${adminUrl}/favorite">REPORT</a></li>
						<li class="nav-item"><a
							class="nav-link text-success fw-semibold" href="${url}/logoff">LOGOFF</a></li>
						<c:if test="${not empty sessionScope.user}">
							<li class="nav-item"><hr class="dropdown-divider"></li>
							<li class="nav-item"><a class="nav-link text-danger fw-bold"
								href="${url}/home">BACK ONLINE</a></li>
						</c:if>
					</ul>
				</div>
			</div>
		</nav>

		<section class="mt-5">
			<c:if test="${not empty message}">
				<div class="alert alert-info text-center">${message}</div>
			</c:if>

			<div class="row">
				<c:forEach items="${list}" var="d">
					<div class="col-md-4 col-sm-6 mt-4">
						<div class="card h-100 shadow-sm">
							<a href="${url}/chitiet?Id=${d.id}"> <img
								src="${pageContext.request.contextPath}/images/${d.poster}"
								class="card-img-top p-2"
								style="height: 300px; object-fit: cover;" alt="${d.title}">
							</a>

							<div class="card-body">
								<h5 class="card-title text-truncate" title="${d.title}">${d.title}</h5>
							</div>

							<div class="card-footer bg-white border-top-0">
								<div class="d-flex justify-content-end gap-2">

									<a href="${url}/like?id=${d.id}"
										class="btn btn-outline-primary shadow-sm"> <i
										class="fa-regular fa-thumbs-up"></i> LIKE
									</a> <a href="${url}/share?id=${d.id}"
										class="btn btn-outline-danger shadow-sm"> <i
										class="fa-solid fa-share"></i> SHARE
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