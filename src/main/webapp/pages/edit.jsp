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

<title>Cập nhật tài khoản</title>
</head>
<body>
	<div class="container mt-5 p-5">
		<div class=" card ">
			<div class="card-header">
				<h3 class="mb-3">Cập nhật tài khoản</h3>
			</div>
			<div class="card-body">
				<form>
					<div class="mb-3">
						<label for="username" class="form-label">Username</label> <input
							type="text" class="form-control" id="username"
							placeholder="Enter username">
					</div>

					<div class="mb-3">
						<label for="password" class="form-label">Password</label> <input
							type="password" class="form-control" id="password"
							placeholder="Enter password">
					</div>

					<div class="mb-3">
						<label for="FullName" class="form-label">FullName</label> <input
							type="text" class="form-control" id="FullName"
							placeholder="Enter FullName">
					</div>
					<div class="mb-3">
						<label for="Email Address" class="form-label">Email Address</label> <input
							type="text" class="form-control" id="Email Address"
							placeholder="Email Address">
					</div>
					<div class="card-footer ">
						<div class="d-flex justify-content-end">
							<button type="submit" class="btn btn-primary ">Cập nhật</button>
						</div>
					</div>

				</form>
			</div>
		</div>
	</div>
</body>
</html>