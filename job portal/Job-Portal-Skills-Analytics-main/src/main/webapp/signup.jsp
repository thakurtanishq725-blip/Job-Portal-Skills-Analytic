<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>SignUp Page</title>
<%@include file="all_component/all_css.jsp"%>
</head>
<body>
	<video autoplay loop muted playsinline class="auth-video">
		<source src="img/video.mp4" type="video/mp4">
	</video>
	<%@include file="all_component/navbar.jsp"%>
	<div class="container-fluid">
		<div class="row auth-wrap">
			<div class="col-md-4 offset-md-4">
				<div class="card glass-card">
					<div class="card-body p-4">
						<div class="text-center mb-3">
							<h3 class="fw-bold mb-1">Create account</h3>
							<div class="text-muted">Join Job Portal to find and apply for jobs</div>
						</div>
						<c:if test="${not empty succMsg }">
							<div class="alert alert-info text-center" role="alert">${succMsg }</div>
							<c:remove var="succMsg" />
						</c:if>
						<form action="add_user" method="post">
							<div class="mb-3">
								<label for="suName">Full name</label> <input type="text"
									placeholder="Name" required="required" class="form-control"
									id="suName" name="name">
							</div>
							<div class="mb-3">
								<label for="suQual">Qualification</label> <input
									required="required" placeholder="Qualification" type="text"
									class="form-control" id="suQual" name="qualification">
							</div>
							<div class="mb-3">
								<label for="suEmail">Email</label> <input type="email"
									placeholder="Email" required="required" class="form-control"
									id="suEmail" name="email">
							</div>
							<div class="mb-3">
								<label for="suPass">Create password</label> <input
									required="required" placeholder="Password" type="password"
									class="form-control" id="suPass" name="password">
							</div>
							<button type="submit" class="btn btn-primary w-100 mt-2">Sign Up</button>
						</form>
						<p class="text-center text-muted mt-3 mb-0">
							Already registered? <a href="login.jsp">Login</a>
						</p>
					</div>
				</div>
			</div>
		</div>
	</div>
</body>
</html>
