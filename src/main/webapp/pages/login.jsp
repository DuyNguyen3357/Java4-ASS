<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
	rel="stylesheet">

<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

<title>Login</title>
</head>
<body>
	<div class="container mt-5 p-5">
		<div class=" card ">
			<div class="card-header">
				<h3 class="mb-3">Đăng Nhập</h3>
			</div>
			<div class="card-body">
				<form action="${pageContext.request.contextPath}/loginServlet" method="get">
					<div class="mb-3">
						<label for="username" class="form-label">Username</label> <input
							type="text" name="username" class="form-control" id="username"
							placeholder="Enter username">
					</div>

					<div class="mb-3">
						<label for="password" class="form-label">Password</label> <input
							type="password" name="password" class="form-control" id="password"
							placeholder="Enter password">
					</div>

					<div class="mb-3 form-check">
						<input type="checkbox" class="form-check-input" id="remember">
						<label class="form-check-label" for="remember">Remember me</label>
					</div>
					<div class="card-footer ">
					<p>${error}</p>
					<div class="d-flex justify-content-end">
						<button type="submit" class="btn btn-primary ">Đăng
							nhập</button></div>
					</div>

				</form>
			</div>
		</div>
	</div>
</body>
</html>