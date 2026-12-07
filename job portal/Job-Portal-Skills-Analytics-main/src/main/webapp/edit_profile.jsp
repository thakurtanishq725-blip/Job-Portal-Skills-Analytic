<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Profile</title>
<%@include file="all_component/all_css.jsp"%>
<style>
.back-img {
	background: linear-gradient(rgba(8, 20, 40, .18), rgba(8, 20, 40, .18)),
		url("img/editProfile.jpg");
	min-height: 100vh;
	background-repeat: no-repeat;
	background-size: cover;
}
</style>
</head>
<body>
	<c:if test="${empty userobj }">
		<c:redirect url="login.jsp"></c:redirect>
	</c:if>
	<%@include file="all_component/navbar.jsp"%>

	<div class="container-fluid back-img">
		<div class="row auth-wrap">
			<div class="col-md-4 offset-md-4">
				<div class="card glass-card">
					<div class="card-body p-4">
						<div class="text-center mb-3">
							<h3 class="fw-bold mb-1">Edit Profile</h3>
							<div class="text-muted">Keep your details up to date</div>
						</div>
						<form action="update_profile" method="post">
							<input type="hidden" name="id" value="${userobj.id }">
							<div class="mb-3">
								<label for="epName">Full name</label> <input type="text"
									placeholder="Name" required="required" class="form-control"
									id="epName" name="name" value="${userobj.name }">
							</div>
							<div class="mb-3">
								<label for="epQual">Qualification</label> <input
									required="required" placeholder="Qualification" type="text"
									class="form-control" id="epQual" name="qualification"
									value="${userobj.qualification }">
							</div>
							<div class="mb-3">
								<label for="epEmail">Email</label> <input type="text"
									placeholder="Email" required="required" class="form-control"
									id="epEmail" name="email" value="${userobj.email}">
							</div>
							<div class="mb-3">
								<label for="epPass">New password</label> <input
									required="required" placeholder="Password" type="password"
									class="form-control" id="epPass" name="password"
									value="${userobj.password }">
							</div>
							<button type="submit" class="btn btn-primary w-100 mt-2">Save
								Changes</button>
						</form>
						<p class="text-center text-muted mt-3 mb-0">Your skills are
							managed on the My Skills page.</p>
					</div>
				</div>
			</div>
		</div>
	</div>
	<%@include file="all_component/footer.jsp"%>
</body>
</html>
