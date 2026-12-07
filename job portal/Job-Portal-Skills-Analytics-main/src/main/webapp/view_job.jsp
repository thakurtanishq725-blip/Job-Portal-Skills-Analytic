<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>
<%@page import="com.entity.Jobs"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.dao.JobDAO"%>
<%@page import="com.dao.ApplicationDAO"%>
<%@page import="com.dao.SkillDAO"%>
<%@page import="com.entity.Skill"%>
<%@page import="com.util.Html"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Jobs</title>
<%@include file="all_component/all_css.jsp"%>
</head>

<body>
	<c:if test="${userobj.role ne 'admin' }">
		<c:redirect url="login.jsp"></c:redirect>
	</c:if>
	<%@include file="all_component/navbar.jsp"%>
	<%
	List<Jobs> list = new JobDAO(DBConnect.getconn()).getAllJobs();
	ApplicationDAO appDao = new ApplicationDAO(DBConnect.getconn());
	SkillDAO skillDao = new SkillDAO(DBConnect.getconn());
	int nActive = 0;
	for (Jobs jc : list) {
		if ("Active".equalsIgnoreCase(jc.getStatus())) {
			nActive++;
		}
	}
	%>
	<div class="container-fluid px-4 mb-5">
		<div class="pg-head">
			<span class="pg-ico"><i class="fa-solid fa-briefcase"></i></span>
			<div>
				<h2>All Jobs</h2>
				<p>Browse and manage all available job postings</p>
			</div>
			<a href="add_job.jsp" class="btn btn-primary pg-act"><i
				class="fa-solid fa-plus"></i> Add Job</a>
		</div>

		<c:if test="${not empty succMsg }">
			<div class="alert alert-success" role="alert">${succMsg }</div>
			<c:remove var="succMsg" />
		</c:if>

		<div class="filter-card d-flex flex-wrap gap-2 align-items-center">
			<button type="button" class="btn btn-primary btn-sm"
				data-filter="all">
				All Jobs (<%=list.size()%>)
			</button>
			<button type="button" class="btn btn-outline-secondary btn-sm"
				data-filter="active">
				Active (<%=nActive%>)
			</button>
			<button type="button" class="btn btn-outline-secondary btn-sm"
				data-filter="inactive">
				Inactive (<%=list.size() - nActive%>)
			</button>
			<input type="text" id="jobSearch" class="form-control ms-auto"
				style="max-width: 320px;" placeholder="Search by title..."
				aria-label="Search by title">
		</div>

		<%
		if (list.isEmpty()) {
		%>
		<div class="filter-card text-center text-muted">No jobs posted yet.</div>
		<%
		}
		for (Jobs j : list) {
			boolean act = "Active".equalsIgnoreCase(j.getStatus());
		%>
		<div class="job-row" data-status="<%=act ? "active" : "inactive"%>"
			data-title="<%=Html.esc(j.getTitle() == null ? "" : j.getTitle().toLowerCase())%>">
			<div class="job-ico">
				<i class="fa-solid fa-code"></i>
			</div>
			<div class="job-main">
				<h6><%=Html.esc(j.getTitle())%></h6>
				<div class="job-meta">
					<i class="fa-solid fa-location-dot"></i>
					<%=Html.esc(j.getLocation())%>
					&nbsp;&bull;&nbsp;
					<%=Html.esc(j.getCategory())%>
					&nbsp;&bull;&nbsp; <i class="fa-regular fa-calendar"></i>
					<%=Html.esc(j.getPdate())%></div>
				<div class="mt-1">
					<%
					for (Skill sk : skillDao.getJobSkills(j.getId())) {
					%>
					<span class="badge bg-info me-1"><%=Html.esc(sk.getName())%> -
						<%=sk.getLevelName()%></span>
					<%
					}
					%>
				</div>
			</div>
			<div class="job-side">
				<span class="badge <%=act ? "bg-success" : "bg-secondary"%>"><%=Html.esc(j.getStatus())%></span>
				<div class="job-actions">
					<a href="applications.jsp?job=<%=j.getId()%>"
						class="btn btn-sm btn-primary"><i class="fa-solid fa-users"></i>
						Applicants (<%=appDao.countForJob(j.getId())%>)
					</a> <a href="edit_job.jsp?id=<%=j.getId()%>"
						class="btn btn-sm btn-outline-primary"><i
						class="fa-solid fa-pen-to-square"></i> Edit</a> <a
						href="delete?id=<%=j.getId()%>"
						onclick="return confirm('Delete this job?')"
						class="btn btn-sm btn-outline-danger"><i
						class="fa-solid fa-trash"></i> Delete</a>
				</div>
			</div>
		</div>
		<%
		}
		%>
	</div>
	<script>
		(function() {
			var rows = document.querySelectorAll('.job-row[data-status]');
			var tabs = document.querySelectorAll('[data-filter]');
			var q = document.getElementById('jobSearch');
			var cur = 'all';
			function apply() {
				var t = (q.value || '').toLowerCase();
				rows.forEach(function(r) {
					var okS = cur === 'all' || r.getAttribute('data-status') === cur;
					var okT = r.getAttribute('data-title').indexOf(t) > -1;
					r.style.display = (okS && okT) ? '' : 'none';
				});
			}
			tabs.forEach(function(b) {
				b.addEventListener('click', function() {
					cur = b.getAttribute('data-filter');
					tabs.forEach(function(x) {
						x.classList.remove('btn-primary');
						x.classList.add('btn-outline-secondary');
					});
					b.classList.remove('btn-outline-secondary');
					b.classList.add('btn-primary');
					apply();
				});
			});
			q.addEventListener('input', apply);
		})();
	</script>
	<%@include file="all_component/footer.jsp"%>
</body>
</html>
