<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>
<%@page import="com.entity.Application"%>
<%@page import="com.entity.User"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.dao.ApplicationDAO"%>
<%@page import="com.util.Html"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Applications</title>
<%@include file="all_component/all_css.jsp"%>
</head>
<body>
	<c:if test="${userobj.role ne 'user'}">
		<c:redirect url="login.jsp"></c:redirect>
	</c:if>
	<%@include file="all_component/navbar.jsp"%>
	<%
	User cu = (User) session.getAttribute("userobj");
	List<Application> list = new ApplicationDAO(DBConnect.getconn()).getByUser(cu.getId());
	int nPending = 0, nShort = 0, nAccepted = 0, nRejected = 0;
	for (Application ap : list) {
		String s = ap.getStatus();
		if ("Shortlisted".equals(s)) {
			nShort++;
		} else if ("Accepted".equals(s)) {
			nAccepted++;
		} else if ("Rejected".equals(s)) {
			nRejected++;
		} else {
			nPending++;
		}
	}
	%>
	<div class="container mb-5">
		<div class="pg-head">
			<span class="pg-ico"><i class="fa-solid fa-file-lines"></i></span>
			<div>
				<h2>My Applications</h2>
				<p>Track the status of your job applications</p>
			</div>
		</div>
		<c:if test="${not empty succMsg }">
			<div class="alert alert-info" role="alert">${succMsg }</div>
			<c:remove var="succMsg" />
		</c:if>

		<div class="row g-3 mb-4">
			<div class="col-lg-3 col-md-6"><div class="stat-card" style="background:#fff7e0"><div><div class="s-lbl">Pending</div><div class="s-num"><%=nPending%></div><div class="s-lbl" style="font-size:.85rem">Waiting for review</div></div></div></div><div class="col-lg-3 col-md-6"><div class="stat-card" style="background:#e8f0ff"><div><div class="s-lbl">Shortlisted</div><div class="s-num"><%=nShort%></div><div class="s-lbl" style="font-size:.85rem">Selected for next step</div></div></div></div><div class="col-lg-3 col-md-6"><div class="stat-card" style="background:#e9f8f0"><div><div class="s-lbl">Accepted</div><div class="s-num"><%=nAccepted%></div><div class="s-lbl" style="font-size:.85rem">Congratulations</div></div></div></div><div class="col-lg-3 col-md-6"><div class="stat-card" style="background:#fdecec"><div><div class="s-lbl">Rejected</div><div class="s-num"><%=nRejected%></div><div class="s-lbl" style="font-size:.85rem">Not selected</div></div></div></div>
		</div>

		<%
		if (list.isEmpty()) {
		%>
		<div class="filter-card text-center">
			<h6 class="text-danger">You have not applied for any job yet.</h6>
			<a href="home.jsp" class="btn btn-primary mt-2">Browse Jobs</a>
		</div>
		<%
		} else {
		%>
		<div class="card">
			<div class="table-responsive">
				<table class="table mb-0 align-middle">
					<thead class="table-dark">
						<tr>
							<th>#</th>
							<th>Job</th>
							<th>Location</th>
							<th>Category</th>
							<th>Applied On</th>
							<th>Status</th>
						</tr>
					</thead>
					<tbody>
						<%
						int n = 1;
						for (Application a : list) {
							String st = a.getStatus();
							String cls = "bg-warning";
							if ("Shortlisted".equals(st)) {
								cls = "bg-info";
							} else if ("Accepted".equals(st)) {
								cls = "bg-success";
							} else if ("Rejected".equals(st)) {
								cls = "bg-danger";
							}
						%>
						<tr>
							<td><%=n++%></td>
							<td><a href="one_view.jsp?id=<%=a.getJobId()%>"><%=Html.esc(a.getJobTitle())%></a></td>
							<td><%=Html.esc(a.getJobLocation())%></td>
							<td><%=Html.esc(a.getJobCategory())%></td>
							<td><%=Html.esc(a.getAppliedOn())%></td>
							<td><span class="badge <%=cls%>"><%=Html.esc(st)%></span></td>
						</tr>
						<%
						}
						%>
					</tbody>
				</table>
			</div>
		</div>
		<%
		}
		%>
	</div>
	<%@include file="all_component/footer.jsp"%>
</body>
</html>
