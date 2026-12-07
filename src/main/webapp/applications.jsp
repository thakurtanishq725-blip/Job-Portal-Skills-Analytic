<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>
<%@page import="com.entity.Application"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.dao.ApplicationDAO"%>
<%@page import="com.dao.SkillDAO"%>
<%@page import="com.util.SkillMatch"%>
<%@page import="com.util.Html"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Applications</title>
<%@include file="all_component/all_css.jsp"%>
</head>
<body style="background-color: #f0f1f2;">
	<c:if test="${userobj.role ne 'admin'}">
		<c:redirect url="login.jsp"></c:redirect>
	</c:if>
	<%@include file="all_component/navbar.jsp"%>
	<div class="container-fluid px-4 mb-5">
		<%
		int jobId = 0;
		try {
			jobId = Integer.parseInt(request.getParameter("job"));
		} catch (Exception e) {
			jobId = 0;
		}
		List<Application> list = new ApplicationDAO(DBConnect.getconn()).getForAdmin(jobId);
		SkillMatch.fillMatches(list, new SkillDAO(DBConnect.getconn()));
		boolean sortMatch = "match".equals(request.getParameter("sort"));
		if (sortMatch) {
			Collections.sort(list, new Comparator<Application>() {
				public int compare(Application a, Application b) {
					return b.getMatchPercent() - a.getMatchPercent();
				}
			});
		}
		String[] statuses = ApplicationDAO.STATUSES;
		%>
		<div class="pg-head"><span class="pg-ico"><i class="fa-solid fa-users"></i></span><div><h2>Applications <%=jobId > 0 ? "(selected job)" : "(all jobs)"%></h2><p>See who applied, open resumes and update the status.</p></div></div>
		<%
		if (jobId > 0) {
		%>
		<div class="text-center mb-2">
			<a href="applications.jsp" class="btn btn-sm btn-outline-dark">Show
				all applications</a>
		</div>
		<%
		}
		%>
		<div class="text-center mb-2">
			<a
				href="applications.jsp?<%=jobId > 0 ? "job=" + jobId + "&" : ""%>sort=match"
				class="btn btn-sm btn-outline-dark">Sort by skill match</a>
		</div>
		<c:if test="${not empty succMsg }">
			<div class="alert alert-success" role="alert">${succMsg }</div>
			<c:remove var="succMsg" />
		</c:if>
		<%
		if (list.isEmpty()) {
		%>
		<h5 class="text-center text-danger mt-4">No applications yet.</h5>
		<%
		} else {
		%>
		<div class="card"
			style="box-shadow: 8px 9px 19px -10px rgba(33, 37, 41, 1);">
			<div class="table-responsive">
				<table class="table table-striped mb-0 align-middle">
					<thead class="table-dark">
						<tr>
							<th>#</th>
							<th>Applicant</th>
							<th>Email</th>
							<th>Qualification</th>
							<th>Job</th>
							<th>Applied On</th>
							<th>Skill match</th>
							<th>Resume</th>
							<th>Status</th>
						</tr>
					</thead>
					<tbody>
						<%
						int n = 1;
						for (Application a : list) {
						%>
						<tr>
							<td><%=n++%></td>
							<td><%=Html.esc(a.getUserName())%></td>
							<td><%=Html.esc(a.getUserEmail())%></td>
							<td><%=Html.esc(a.getUserQualification())%></td>
							<td><%=Html.esc(a.getJobTitle())%><br> <small
								class="text-muted"><%=Html.esc(a.getJobLocation())%></small></td>
							<td><%=Html.esc(a.getAppliedOn())%></td>
							<td style="min-width: 130px;">
								<%
								if (a.getMatchPercent() < 0) {
								%> <span class="text-muted">No skills listed</span> <%
 } else {
 %>
								<div class="progress" style="height: 8px;">
									<div class="progress-bar" style="width: <%=a.getMatchPercent()%>%"></div>
								</div> <b><%=a.getMatchPercent()%>%</b> <%
 }
 %>
							</td>
							<td>
								<%
								if (a.getResume() != null && !a.getResume().isEmpty()) {
								%> <a href="download_resume?uid=<%=a.getUserId()%>"
								target="_blank" class="btn btn-sm btn-outline-primary"><i
									class="fa-solid fa-file-lines"></i> View</a> <%
 } else {
 %> <span class="text-muted">Not uploaded</span> <%
 }
 %>
							</td>
							<td>
								<form action="update_status" method="post" class="d-flex gap-1">
									<input type="hidden" name="id" value="<%=a.getId()%>">
									<input type="hidden" name="job" value="<%=jobId%>"> <select
										name="status" class="form-select form-select-sm">
										<%
										for (String s : statuses) {
										%>
										<option value="<%=s%>"
											<%=s.equals(a.getStatus()) ? "selected" : ""%>><%=s%></option>
										<%
										}
										%>
									</select>
									<button type="submit" class="btn btn-sm btn-dark">Update</button>
								</form>
							</td>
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
