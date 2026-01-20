<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Video Manager</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container">
    <c:url value="/video" var="videoUrl" />
    <c:url value="/admin" var="adminUrl" />

    <!-- Navbar -->
    <nav class="navbar navbar-expand-sm bg-dark sticky-top shadow-sm mb-4"
         style="background: linear-gradient(to right, #000000, #333333); border-radius: 8px;">
      <div class="container">
        <a class="navbar-brand fw-bold text-warning fs-4" href="${adminUrl}/home">ADMINISTRATION TOOL</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#adminNavbar">
          <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="adminNavbar">
          <ul class="navbar-nav ms-auto">
            <li class="nav-item"><a class="nav-link text-success fw-semibold" href="${adminUrl}/home">HOME</a></li>
            <li class="nav-item"><a class="nav-link text-success fw-semibold" href="${adminUrl}/video">VIDEOS</a></li>
            <li class="nav-item"><a class="nav-link text-success fw-semibold" href="${adminUrl}/user">USERS</a></li>
            <li class="nav-item"><a class="nav-link text-success fw-semibold" href="${adminUrl}/favorite">REPORT</a></li>
          </ul>
        </div>
      </div>
    </nav>

    <h2 class="mb-4">🎬 Quản Lí Video</h2>

    <!-- Tabs -->
    <ul class="nav nav-tabs" id="videoTabs" role="tablist">
      <li class="nav-item" role="presentation">
        <button class="nav-link  <c:if test="${!editMode}">active</c:if>" id="list-tab" data-bs-toggle="tab" data-bs-target="#list" type="button" role="tab">Video List</button>
      </li>
      <li class="nav-item" role="presentation">
        <button class="nav-link  <c:if test="${editMode}">active</c:if>" id="edit-tab" data-bs-toggle="tab" data-bs-target="#edit" type="button" role="tab">Video Edition</button>
      </li>
    </ul>

    <div class="tab-content pt-3" id="videoTabsContent">
      <!-- Danh sách video -->
      <div class="tab-pane fade <c:if test="${!editMode}">show active</c:if>" " id="list" role="tabpanel">
        <table class="table table-bordered">
          <thead class="table-light">
            <tr>
              <th>YouTube ID</th>
              <th>Video Title</th>
              <th>View Count</th>
              <th>Status</th>
              <th></th>
            </tr>
          </thead>
          <tbody>
            <c:forEach var="ct" items="${list}">
              <tr>
                <td>${ct.id}</td>
                <td>${ct.title}</td>
                <td>${ct.views}</td>
                <td>
                  <c:choose>
                    <c:when test="${ct.active}">Active</c:when>
                    <c:otherwise>Inactive</c:otherwise>
                  </c:choose>
                </td>
                <td>
                  <a href="${videoUrl}/edit/${ct.id}" class="btn btn-sm btn-outline-primary">Edit</a>
                </td>
              </tr>
            </c:forEach>
          </tbody>
        </table>
      </div>

      <!-- Form chỉnh sửa / thêm video -->
      <div class="tab-pane fade <c:if test="${editMode}">show active</c:if>" " id="edit" role="tabpanel">
        <form method="post" enctype="multipart/form-data">
          <div class="mb-3">
            <label for="poster" class="form-label">Poster</label>
            <input type="file" class="form-control" id="poster" name="poster">
          </div>

          <div class="mb-3">
            <label for="youtubeId" class="form-label">YouTube ID</label>
            <input type="text" class="form-control" id="youtubeId" name="id" value="${item.id}">
          </div>

          <div class="mb-3">
            <label for="title" class="form-label">Video Title</label>
            <input type="text" class="form-control" id="title" name="title" value="${item.title}">
          </div>

          <div class="mb-3">
            <label for="views" class="form-label">View Count</label>
            <input type="number" class="form-control" id="views" name="views" value="${item.views}" min="0">
          </div>

          <div class="mb-3">
            <label class="form-label">Status</label><br>
            <div class="form-check form-check-inline">
              <input class="form-check-input" type="radio" name="active" id="active" value="true"
                     <c:if test="${item.active}">checked</c:if>>
              <label class="form-check-label" for="active">Active</label>
            </div>
            <div class="form-check form-check-inline">
              <input class="form-check-input" type="radio" name="active" id="inactive" value="false"
                     <c:if test="${!item.active}">checked</c:if>>
              <label class="form-check-label" for="inactive">Inactive</label>
            </div>
          </div>

          <div class="mb-3">
            <label for="description" class="form-label">Description</label>
            <textarea class="form-control" id="description" name="description" rows="4">${item.description}</textarea>
          </div>

          <div class="d-flex gap-2">
            <button formaction="${videoUrl}/create" type="submit" class="btn btn-primary">Create</button>
            <button formaction="${videoUrl}/update" type="submit" class="btn btn-success">Update</button>
            <button formaction="${videoUrl}/delete" type="submit" class="btn btn-danger">Delete</button>
            <button formaction="${videoUrl}/reset" type="submit" class="btn btn-secondary">Reset</button>
          </div>
        </form>
      </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>