<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>
<%@page import="java.sql.Connection"%>
<%@page import="com.entity.Jobs"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.dao.JobDAO"%>
<%@page import="com.dao.ApplicationDAO"%>
<%@page import="com.dao.SkillDAO"%>
<%@page import="com.entity.Skill"%>
<%@page import="com.util.Html"%>
<%@page import="com.util.SkillMatch"%>
<%@page import="com.entity.User"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User: View More</title>
<%@include file="all_component/all_css.jsp"%>
</head>

<body style="background-color: #f0f1f2;">
	<c:if test="${empty userobj }">
		<c:redirect url="login.jsp"></c:redirect>
	</c:if>

	<%@include file="all_component/navbar.jsp"%>

	<div class="container">
		<div class="row">
			<div class="col-md-12">



				<%
				int id = Integer.parseInt(request.getParameter("id"));
				JobDAO dao = new JobDAO(DBConnect.getconn());
				Jobs j = dao.getJobById(id);
				%>
				<div class="card mt-4"
					style="box-shadow: 8px 9px 19px -10px rgba(33, 37, 41, 1);">
					<div class="card-body">
						<div class="text-center text-primary">
							<i class="far fa-clipboard fa-2x"></i>
						</div>



						<h6><%=j.getTitle()%></h6>
						<p><%=j.getDescription()%></p>
						<br>
						<div class="row">
							<div class="col col-md-3 d-inline">
								<input type="text" class="form-control form-control-sm"
									value="Location: <%=j.getLocation()%>" readonly>
							</div>

							<div class="col col-md-3 d-inline">
								<input type="text" class="form-control form-control-sm"
									value="Category: <%=j.getCategory()%>" readonly>
							</div>

							<div class="col col-md-3 d-inline">
								<input type="text" class="form-control form-control-sm"
									value="Status: <%=j.getStatus()%>" readonly>
							</div>
						</div>

						<h6 class="mt-3">
							Publish Date:<%=j.getPdate()%></h6>

						<c:if test="${not empty succMsg }">
							<div class="alert alert-info mt-3" role="alert">${succMsg }</div>
							<c:remove var="succMsg" />
						</c:if>

						<c:if test="${userobj.role eq 'user'}">
							<%
							User cu = (User) session.getAttribute("userobj");
							boolean applied = new ApplicationDAO(DBConnect.getconn()).hasApplied(cu.getId(), id);
							if (applied) {
							%>
							<a href="my_applications.jsp" class="btn btn-success mt-2"><i
								class="fa-solid fa-circle-check"></i> Already Applied - View
								Status</a>
							<%
							} else {
							%>
							<form action="apply" method="post" class="mt-2">
								<input type="hidden" name="jobId" value="<%=id%>">
								<button type="submit" class="btn btn-primary">
									<i class="fa-solid fa-paper-plane"></i> Apply Now
								</button>
							</form>
							<%
							}
							%>
						</c:if>

					</div>

				</div>

				<c:if test="${userobj.role eq 'user'}">
					<%
					User meU = (User) session.getAttribute("userobj");
					SkillDAO sdaoU = new SkillDAO(DBConnect.getconn());
					List<Skill> reqU = sdaoU.getJobSkills(id);
					List<Skill> haveU = sdaoU.getUserSkills(meU.getId());
					%>
					<div class="card mt-3"
						style="box-shadow: 8px 9px 19px -10px rgba(33, 37, 41, 1);">
						<div class="card-body">
							<%
							if (reqU.isEmpty()) {
							%>
							<p class="text-muted mb-2">This job has not listed required
								skills.</p>
							<%
							} else {
								SkillMatch.Result mr = SkillMatch.match(reqU, haveU);
							%>
							<div class="d-flex justify-content-between">
								<b>Your skill match</b> <b class="text-primary"><%=mr.percent%>%</b>
							</div>
							<div class="progress my-2" style="height: 10px;">
								<div class="progress-bar" style="width: <%=mr.percent%>%"></div>
							</div>
							<%
							for (String okLine : mr.ok) {
							%>
							<span class="badge bg-success mb-1"><%=Html.esc(okLine)%></span>
							<%
							}
							for (String[] g : mr.gaps) {
							%>
							<span class="badge bg-danger mb-1"><%=Html.esc(g[1])%></span>
							<%
							}
							if (haveU.isEmpty()) {
							%>
							<p class="text-muted mt-2 mb-1">
								<a href="my_skills.jsp">Add your skills</a> to get a real match.
							</p>
							<%
							} else if (!mr.gaps.isEmpty()) {
							%>
							<p class="text-muted mt-2 mb-1">Tip: improve the red skills to
								raise your match to 100%.</p>
							<%
							}
							}
							%>
							<a href="resume_check.jsp?job=<%=id%>"
								class="btn btn-outline-primary mt-2"><i
								class="fa-solid fa-file-circle-check"></i> Check my resume for
								this job</a>
						</div>
					</div>
				</c:if>



			</div>
		</div>
	</div>
	
</body>
</html>