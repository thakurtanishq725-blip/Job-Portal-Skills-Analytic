<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>
<%@page import="com.entity.Jobs"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.dao.JobDAO"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User : Home</title>
<%@include file="all_component/all_css.jsp"%>
</head>

<body>
	<c:if test="${empty userobj }">
		<c:redirect url="login.jsp"></c:redirect>
	</c:if>
	<%@include file="all_component/navbar.jsp"%>

	<div class="container mb-5">
		<div class="pg-head">
			<span class="pg-ico"><i class="fa-solid fa-briefcase"></i></span>
			<div>
				<h2>All Jobs</h2>
				<p>Browse and apply to the latest job opportunities</p>
			</div>
		</div>

		<c:if test="${not empty succMsg }">
			<div class="alert alert-info" role="alert">${succMsg }</div>
			<c:remove var="succMsg" />
		</c:if>

		<%@include file="all_component/job_filter.jsp"%>
		<%
		List<Jobs> list = new JobDAO(DBConnect.getconn()).getAllJobs();
		%>
		<%@include file="all_component/job_rows.jsp"%>
	</div>
	<%@include file="all_component/footer.jsp"%>
</body>
</html>
