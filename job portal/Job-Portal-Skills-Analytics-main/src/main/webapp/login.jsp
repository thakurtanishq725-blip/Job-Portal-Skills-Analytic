<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Page</title>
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
							<h3 class="fw-bold mb-1">Sign in</h3>
							<div class="text-muted">Welcome back to Job Portal</div>
						</div>
						<c:if test="${not empty succMsg }">
							<div class="alert alert-warning text-center" role="alert">${succMsg }</div>
							<c:remove var="succMsg" />
						</c:if>
						<form action="login" method="post">
							<div class="mb-3">
								<label for="exampleInputEmail1">Email</label> <input
									type="email" required="required" placeholder="Email"
									class="form-control" id="exampleInputEmail1" name="email">
							</div>
							<div class="mb-3">
								<label for="exampleInputPassword1">Password</label> <input
									required="required" placeholder="Password" type="password"
									class="form-control" id="exampleInputPassword1" name="password">
							</div>
							<button type="submit" class="btn btn-primary w-100 mt-2">Login</button>
						</form>
						<p class="text-center text-muted mt-3 mb-0">
							New here? <a href="signup.jsp">Create an account</a>
						</p>
					</div>
				</div>
			</div>
		</div>
	</div>
</body>
</html>
