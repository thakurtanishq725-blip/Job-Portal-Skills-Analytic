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
<title>Search Jobs</title>
<%@include file="all_component/all_css.jsp"%>
</head>

<body>
	<c:if test="${empty userobj }">
		<c:redirect url="login.jsp"></c:redirect>
	</c:if>
	<%@include file="all_component/navbar.jsp"%>

	<div class="container mb-5">
		<div class="pg-head">
			<span class="pg-ico"><i class="fa-solid fa-magnifying-glass"></i></span>
			<div>
				<h2>Search Results</h2>
				<p>Jobs matching your location and category</p>
			</div>
		</div>

		<%@include file="all_component/job_filter.jsp"%>
		<%
		String loc = request.getParameter("loc");
		String cat = request.getParameter("cat");
		JobDAO dao = new JobDAO(DBConnect.getconn());

		List<Jobs> list = null;
		// "lo" / "ca" are the values of the "Choose..." options (nothing selected)
		boolean noLoc = (loc == null || "lo".equals(loc));
		boolean noCat = (cat == null || "ca".equals(cat));
		if (noLoc && noCat) {
			list = dao.getAllJobs();
		} else if (noLoc || noCat) {
			list = dao.getJobsORLocationAndCate(cat, loc);
		} else {
			list = dao.getJobsAndLocationAndCate(cat, loc);
		}
		%>
		<%@include file="all_component/job_rows.jsp"%>
	</div>
	<%@include file="all_component/footer.jsp"%>
</body>
</html>
