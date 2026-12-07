<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>
<%@page import="java.time.LocalDate"%>
<%@page import="java.time.format.TextStyle"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.dao.StatsDAO"%>
<%@page import="com.util.Html"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin</title>
<%@include file="all_component/all_css.jsp"%>
</head>
<body>
	<c:if test="${userobj.role ne 'admin' }">
		<c:redirect url="login.jsp"></c:redirect>
	</c:if>
	<%@include file="all_component/navbar.jsp"%>
	<%
	StatsDAO stats = new StatsDAO(DBConnect.getconn());
	int nJobs = stats.countJobs();
	int nUsers = stats.countUsers();
	int nApps = stats.countApplications();
	int nActive = stats.countActiveJobs();
	int[] jobDays = stats.lastDays("jobs", "pdate", 7);
	int[] appDays = stats.lastDays("applications", "applied_on", 7);
	List<StatsDAO.Activity> recent = stats.recent(5);

	int chartMax = 5;
	for (int i = 0; i < 7; i++) {
		chartMax = Math.max(chartMax, Math.max(jobDays[i], appDays[i]));
	}
	StringBuilder jobPts = new StringBuilder();
	StringBuilder appPts = new StringBuilder();
	for (int i = 0; i < 7; i++) {
		int x = 40 + i * 80;
		jobPts.append(x).append(',').append(170 - jobDays[i] * 150 / chartMax).append(' ');
		appPts.append(x).append(',').append(170 - appDays[i] * 150 / chartMax).append(' ');
	}
	LocalDate today = LocalDate.now();
	String todayText = new java.text.SimpleDateFormat("MMM dd, yyyy").format(new Date());
	String dayText = today.getDayOfWeek().getDisplayName(TextStyle.FULL, Locale.ENGLISH);
	%>
	<div class="container-fluid px-4 pb-4">
		<div class="welcome-card">
			<div>
				<h2>Welcome, Admin!</h2>
				<p>Here is what is happening with your job portal today.</p>
			</div>
			<div class="card ms-auto px-3 py-2 text-center">
				<b><%=todayText%></b> <span class="text-muted"><%=dayText%></span>
			</div>
		</div>

		<div class="row g-3 mb-4">
			<div class="col-lg-3 col-md-6"><div class="stat-card" style="background:#e8f0ff"><span class="s-ico" style="background:#3b82f6"><i class="fa-solid fa-briefcase"></i></span><div><div class="s-lbl">Total Jobs</div><div class="s-num"><%=nJobs%></div><div class="s-lbl" style="font-size:.85rem">Posted so far</div></div></div></div><div class="col-lg-3 col-md-6"><div class="stat-card" style="background:#e9f8f0"><span class="s-ico" style="background:#22b573"><i class="fa-solid fa-users"></i></span><div><div class="s-lbl">Total Users</div><div class="s-num"><%=nUsers%></div><div class="s-lbl" style="font-size:.85rem">Registered job seekers</div></div></div></div><div class="col-lg-3 col-md-6"><div class="stat-card" style="background:#f1ecff"><span class="s-ico" style="background:#7c5cf0"><i class="fa-solid fa-file-lines"></i></span><div><div class="s-lbl">Total Applications</div><div class="s-num"><%=nApps%></div><div class="s-lbl" style="font-size:.85rem">Received so far</div></div></div></div><div class="col-lg-3 col-md-6"><div class="stat-card" style="background:#fff4e2"><span class="s-ico" style="background:#f59e0b"><i class="fa-solid fa-circle-check"></i></span><div><div class="s-lbl">Active Jobs</div><div class="s-num"><%=nActive%></div><div class="s-lbl" style="font-size:.85rem">Open for applications</div></div></div></div>
		</div>

		<div class="row g-3 mb-4">
			<div class="col-lg-7">
				<div class="card h-100 p-3">
					<b>Job Postings &amp; Applications (last 7 days)</b>
					<div class="my-2">
						<span class="badge bg-info">Job postings</span> <span
							class="badge" style="background: #ece6ff; color: #5b3fd0;">Applications</span>
					</div>
					<svg viewBox="0 0 560 220" width="100%" role="img"
						aria-label="Line chart of job postings and applications in the last 7 days">
						<g stroke="#e3e9f4">
							<line x1="40" y1="20" x2="550" y2="20" />
							<line x1="40" y1="70" x2="550" y2="70" />
							<line x1="40" y1="120" x2="550" y2="120" />
							<line x1="40" y1="170" x2="550" y2="170" />
						</g>
						<polyline fill="none" stroke="#7c5cf0" stroke-width="3"
							points="<%=appPts%>" />
						<polyline fill="none" stroke="#1f7bff" stroke-width="3"
							points="<%=jobPts%>" />
						<g fill="#516173" font-size="12">
							<text x="8" y="24"><%=chartMax%></text>
							<text x="14" y="174">0</text>
							<%
							for (int i = 0; i < 7; i++) {
							%>
							<text x="<%=24 + i * 80%>" y="205"><%=today.minusDays(6 - i).getDayOfWeek().getDisplayName(TextStyle.SHORT, Locale.ENGLISH)%></text>
							<%
							}
							%>
						</g>
					</svg>
				</div>
			</div>
			<div class="col-lg-5">
				<div class="card h-100 p-3">
					<b>Recent Activity</b>
					<%
					if (recent.isEmpty()) {
					%>
					<p class="text-muted mt-3 mb-0">Nothing yet. Post a job to get started.</p>
					<%
					}
					for (StatsDAO.Activity a : recent) {
					%>
					<div class="d-flex justify-content-between gap-2 py-2 border-bottom">
						<div>
							<b><%=Html.esc(a.title)%></b>
							<div class="text-muted" style="font-size: .9rem"><%=Html.esc(a.detail)%></div>
						</div>
						<span class="text-muted" style="font-size: .85rem; white-space: nowrap;"><%=Html.esc(a.getWhen())%></span>
					</div>
					<%
					}
					%>
				</div>
			</div>
		</div>

		<div class="card p-3">
			<h6 class="fw-bold mb-3">Quick Actions</h6>
			<div class="row g-3">
				<div class="col-lg-3 col-md-6"><a href="add_job.jsp" class="quick-card"><span class="q-ico"><i class="fa-solid fa-circle-plus"></i></span><div><b>Post New Job</b><div class="text-muted" style="font-size:.85rem">Add a new job listing</div></div></a></div><div class="col-lg-3 col-md-6"><a href="view_job.jsp" class="quick-card"><span class="q-ico"><i class="fa-solid fa-eye"></i></span><div><b>View All Jobs</b><div class="text-muted" style="font-size:.85rem">Edit or delete jobs</div></div></a></div><div class="col-lg-3 col-md-6"><a href="applications.jsp" class="quick-card"><span class="q-ico"><i class="fa-solid fa-users"></i></span><div><b>View Applications</b><div class="text-muted" style="font-size:.85rem">Check who applied</div></div></a></div><div class="col-lg-3 col-md-6"><a href="skills_demand.jsp" class="quick-card"><span class="q-ico"><i class="fa-solid fa-chart-column"></i></span><div><b>Skills Demand</b><div class="text-muted" style="font-size:.85rem">See which skills are asked</div></div></a></div>
			</div>
		</div>
	</div>
	<%@include file="all_component/footer.jsp"%>
</body>
</html>
