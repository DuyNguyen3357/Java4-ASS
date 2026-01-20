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

<title>Đổi mật khẩu</title>
</head>
<body>
	<div class="container mt-5 p-5">
		<div class=" card ">
			<div class="card-header">
				<h3 class="mb-3">Đổi mật khẩu</h3>
			</div>
			<div class="card-body">
				<form>
					<div class="mb-3">
						<label for="username" class="form-label">USERNAME</label> <input
							type="text" class="form-control" id="username"
							placeholder="Enter username">
					</div>

					<div class="mb-3">
						<label for="password" class="form-label">CURRENT PASSWORD</label> <input
							type="password" class="form-control" id="password"
							placeholder="Enter password">
					</div>

					<div class="mb-3">
						<label for="password1" class="form-label">NEW PASSWORD</label> <input
							type="password" class="form-control" id="password1"
							placeholder="Enter NEW PASSWORD">
					</div>
					<div class="mb-3">
						<label for="password2" class="form-label">CONFIRM NEW PASSWORD </label> <input
							type="password" class="form-control" id="password2"
							placeholder="Email CONFIRM NEW PASSWORD">
					</div>
					<div class="card-footer ">
						<div class="d-flex justify-content-end">
							<button type="submit" class="btn btn-primary ">Thay đổi</button>
						</div>
					</div>

				</form>
			</div>
		</div>
	</div>
</body>
</html>