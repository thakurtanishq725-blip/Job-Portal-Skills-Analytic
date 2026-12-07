<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Job Portal | Find Your Next Opportunity</title>
<%@include file="all_component/all_css.jsp"%>
<style type="text/css">
body {
	font-family: "Segoe UI", system-ui, -apple-system, Roboto, Arial, sans-serif;
}
.footerImg {
	width: 100%;
}
.lp-nav {
	background: #12304f;
	padding: 22px 0;
}
.lp-nav .lp-wrap {
	display: flex;
	flex-wrap: wrap;
	align-items: center;
	gap: 28px;
}
.lp-nav a {
	color: #fff;
	text-decoration: none;
	font-weight: 600;
}
.lp-brand {
	display: flex;
	align-items: center;
	gap: 12px;
	font-size: 1.6rem;
	font-weight: 700;
}
.lp-logo {
	background: #2f8f6b;
	border-radius: 10px;
	width: 44px;
	height: 44px;
	display: inline-flex;
	align-items: center;
	justify-content: center;
	font-size: 1.2rem;
}
.lp-nav .lp-link {
	font-size: 1.1rem;
	opacity: .95;
}
.lp-nav .lp-link:hover {
	opacity: 1;
	text-decoration: underline;
}
.lp-right {
	margin-left: auto;
	display: flex;
	gap: 10px;
}
.lp-outline {
	border: 1px solid #fff;
	border-radius: 6px;
	padding: 8px 14px;
}
.lp-white {
	background: #fff;
	color: #12304f !important;
	border-radius: 6px;
	padding: 8px 14px;
}
.lp-hero {
	background: linear-gradient(rgba(14, 40, 66, .55), rgba(14, 40, 66, .55)),
		url("img/Home_page.jpg") center/cover no-repeat;
	padding: 110px 0 170px;
}
.lp-card {
	background: rgba(255, 255, 255, .95);
	border-radius: 22px;
	padding: 56px;
	max-width: 880px;
}
.lp-eyebrow {
	color: #2f7d5b;
	font-weight: 700;
	letter-spacing: 2px;
	font-size: .9rem;
	margin-bottom: 18px;
}
.lp-card h1 {
	font-size: clamp(2.2rem, 5vw, 4.2rem);
	font-weight: 800;
	color: #12304f;
	line-height: 1.1;
	letter-spacing: -1.5px;
	margin-bottom: 22px;
}
.lp-card p {
	font-size: 1.25rem;
	color: #4a5b6c;
	margin-bottom: 30px;
}
.lp-btn {
	display: inline-block;
	border-radius: 8px;
	padding: 13px 28px;
	font-size: 1.25rem;
	font-weight: 600;
	text-decoration: none;
	margin: 0 10px 10px 0;
}
.lp-btn-green {
	background: #2f7d5b;
	color: #fff;
}
.lp-btn-green:hover {
	background: #286b4e;
	color: #fff;
}
.lp-btn-light {
	background: #fff;
	color: #12304f;
	border: 1px solid #dfe5ea;
}
.lp-btn-light:hover {
	background: #f1f4f7;
	color: #12304f;
}
.lp-features {
	margin-top: -90px;
	position: relative;
	margin-bottom: 40px;
}
.lp-feature {
	background: #fff;
	border-radius: 16px;
	padding: 26px 28px;
	height: 100%;
	box-shadow: 0 10px 30px -14px rgba(18, 48, 79, .5);
	position: relative;
}
.lp-feature h3 {
	color: #12304f;
	font-weight: 800;
	font-size: 2rem;
	margin: 0 0 6px;
}
.lp-feature h3 a {
	color: inherit;
	text-decoration: none;
}
.lp-feature p {
	color: #5d6d7e;
	margin: 0;
	font-size: 1.05rem;
}
.opt-card {
	border: 1px solid #dee2e6;
	border-radius: 12px;
	transition: transform .15s ease, box-shadow .15s ease;
}
.opt-card:hover {
	transform: translateY(-4px);
	box-shadow: 0 10px 24px -10px rgba(33, 37, 41, .55);
}
.opt-card .opt-icon {
	color: #0d6efd;
}
.opt-card a.stretched-link {
	text-decoration: none;
	color: #212529;
}
</style>
</head>

<body>
	<c:choose>
		<c:when test="${empty userobj}">
			<header class="lp-nav">
				<div class="container lp-wrap">
					<a href="index.jsp" class="lp-brand"><span class="lp-logo"><i
							class="fa-solid fa-briefcase"></i></span> Job Portal</a> <a
						href="index.jsp" class="lp-link"><i class="fa-solid fa-house"></i>
						Home</a> <a href="#about" class="lp-link">About</a> <a
						href="#contact" class="lp-link">Contact</a>
					<div class="lp-right">
						<a href="login.jsp" class="lp-outline"><i
							class="fa-solid fa-right-to-bracket"></i> Login</a> <a
							href="signup.jsp" class="lp-white"><i
							class="fa-solid fa-user-plus"></i> Sign Up</a>
					</div>
				</div>
			</header>
		</c:when>
		<c:otherwise>
			<%@include file="all_component/navbar.jsp"%>
		</c:otherwise>
	</c:choose>

	<section class="lp-hero">
		<div class="container">
			<div class="lp-card">
				<div class="lp-eyebrow">ONLINE JOB PORTAL</div>
				<h1>Find work that fits your next move.</h1>
				<p>Search available roles by location and category, see how well
					your skills match, upload your resume and keep track of your
					applications.</p>
				<c:choose>
					<c:when test="${empty userobj}">
						<a href="login.jsp" class="lp-btn lp-btn-green">Sign In</a>
						<a href="signup.jsp" class="lp-btn lp-btn-light">Create Account</a>
					</c:when>
					<c:when test="${userobj.role eq 'admin'}">
						<a href="admin.jsp" class="lp-btn lp-btn-green">Admin Dashboard</a>
						<a href="applications.jsp" class="lp-btn lp-btn-light">Applications</a>
					</c:when>
					<c:otherwise>
						<a href="home.jsp" class="lp-btn lp-btn-green">Browse Jobs</a>
						<a href="my_applications.jsp" class="lp-btn lp-btn-light">My
							Applications</a>
					</c:otherwise>
				</c:choose>
			</div>
		</div>
	</section>

	<div id="about" class="container lp-features">
		<div class="row g-4">
			<div class="col-lg-3 col-md-6">
				<div class="lp-feature">
					<h3>
						<i class="fa-solid fa-magnifying-glass"></i> <a href="home.jsp"
							class="stretched-link">Search</a>
					</h3>
					<p>Filter openings by location and category.</p>
				</div>
			</div>
			<div class="col-lg-3 col-md-6">
				<div class="lp-feature">
					<h3>
						<i class="fa-solid fa-paper-plane"></i> <a href="resume.jsp"
							class="stretched-link">Apply</a>
					</h3>
					<p>Upload your resume and apply in one click.</p>
				</div>
			</div>
			<div class="col-lg-3 col-md-6">
				<div class="lp-feature">
					<h3>
						<i class="fa-solid fa-star"></i> <a href="my_skills.jsp"
							class="stretched-link">Match</a>
					</h3>
					<p>See how well your skills fit each job.</p>
				</div>
			</div>
			<div class="col-lg-3 col-md-6">
				<div class="lp-feature">
					<h3>
						<i class="fa-solid fa-list-check"></i> <a
							href="my_applications.jsp" class="stretched-link">Track</a>
					</h3>
					<p>Follow your applications and their status.</p>
				</div>
			</div>
		</div>
	</div>

	<section id="contact" class="py-4 bg-dark text-white text-center">
		<div class="container">
			<b>Online Job Portal</b> - Alard University, Pune
		</div>
	</section>

	<img class="footerImg" alt="" src="img/footer.png">
</body>
</html>
