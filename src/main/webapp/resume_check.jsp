<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import="java.io.File"%>
<%@page import="java.util.*"%>
<%@page import="com.entity.Jobs"%>
<%@page import="com.entity.Skill"%>
<%@page import="com.entity.User"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.dao.JobDAO"%>
<%@page import="com.dao.SkillDAO"%>
<%@page import="com.dao.UserDAO"%>
<%@page import="com.util.Html"%>
<%@page import="com.util.ResumeCheck"%>
<%@page import="com.util.ResumeReader"%>
<%@page import="com.util.ResumeStorage"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>
<%
User me = (User) session.getAttribute("userobj");
if (me == null || !"user".equals(me.getRole())) {
	response.sendRedirect("login.jsp");
	return;
}
int jobId = 0;
try {
	jobId = Integer.parseInt(request.getParameter("job"));
} catch (Exception e) {
	jobId = 0;
}
Jobs job = new JobDAO(DBConnect.getconn()).getJobById(jobId);
if (job == null) {
	response.sendRedirect("home.jsp");
	return;
}

SkillDAO sdao = new SkillDAO(DBConnect.getconn());
List<Skill> required = sdao.getJobSkills(jobId);
List<Skill> profile = sdao.getUserSkills(me.getId());

String problem = null; // message shown instead of the result
ResumeCheck.Result r = null;
String resumeName = new UserDAO(DBConnect.getconn()).getResume(me.getId());
if (!ResumeStorage.safeName(resumeName)) {
	problem = "You have not uploaded a resume yet.";
} else {
	File f = new File(ResumeStorage.dir(), resumeName);
	String text = f.isFile() ? ResumeReader.read(f) : null;
	if (text == null) {
		problem = "Your resume could not be read. Only PDF and DOCX files with real text can be checked (old .doc files and scanned pages cannot).";
	} else {
		r = ResumeCheck.analyze(text, required, profile);
	}
}
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Resume Check</title>
<%@include file="all_component/all_css.jsp"%>
</head>
<body style="background-color: #f0f1f2;">
	<%@include file="all_component/navbar.jsp"%>
	<div class="container mb-5" style="max-width: 1000px;">
		<div class="pg-head"><a href="one_view.jsp?id=<%=jobId%>" class="pg-back" aria-label="Back to job"><i class="fa-solid fa-arrow-left"></i></a><span class="pg-ico"><i class="fa-solid fa-file-lines"></i></span><div><h2>Resume Check: <%=Html.esc(job.getTitle())%>, <%=Html.esc(job.getLocation())%></h2><p>See how well your resume matches the job requirements and what to improve.</p></div></div>

		<%
		if (problem != null) {
		%>
		<div class="alert alert-warning text-center" role="alert"><%=problem%></div>
		<div class="text-center">
			<a href="resume.jsp" class="btn btn-primary">Go to My Resume</a> <a
				href="one_view.jsp?id=<%=jobId%>" class="btn btn-outline-dark">Back
				to job</a>
		</div>
		<%
		} else {
		%>
		<div class="card mb-3"
			style="box-shadow: 8px 9px 19px -10px rgba(33, 37, 41, 1);">
			<div class="card-body">
				<%
				if (r.percent >= 0) {
				%>
				<div class="d-flex justify-content-between">
					<b>Resume match for this job</b> <b class="text-primary"><%=r.percent%>%</b>
				</div>
				<div class="progress my-2" style="height: 10px;">
					<div class="progress-bar" style="width: <%=r.percent%>%"></div>
				</div>
				<span class="text-muted"><%=r.foundCount%> of <%=r.total%>
					required skills were found in your resume.</span>
				<%
				} else {
				%>
				<span class="text-muted">This job has not listed required
					skills, so only the resume sections are checked.</span>
				<%
				}
				%>
			</div>
		</div>

		<div class="row g-3">
			<div class="col-md-6">
				<div class="card h-100"
					style="box-shadow: 8px 9px 19px -10px rgba(33, 37, 41, 1);">
					<div class="card-body">
						<b>Skills required by the job</b>
						<%
						for (ResumeCheck.Line l : r.skills) {
						%>
						<div
							class="d-flex justify-content-between border-bottom py-2">
							<span><%=Html.esc(l.name)%><span class="text-muted"><%=Html.esc(l.note)%></span></span>
							<span class="badge <%=l.found ? "bg-success" : "bg-danger"%>"><%=l.found ? "Found" : "Missing"%></span>
						</div>
						<%
						}
						%>
					</div>
				</div>
			</div>
			<div class="col-md-6">
				<div class="card h-100"
					style="box-shadow: 8px 9px 19px -10px rgba(33, 37, 41, 1);">
					<div class="card-body">
						<b>Resume sections</b>
						<%
						for (ResumeCheck.Line l : r.sections) {
						%>
						<div
							class="d-flex justify-content-between border-bottom py-2">
							<span><%=Html.esc(l.name)%><span class="text-muted"><%=Html.esc(l.note)%></span></span>
							<span class="badge <%=l.found ? "bg-success" : "bg-danger"%>"><%=l.found ? "Found" : "Missing"%></span>
						</div>
						<%
						}
						%>
					</div>
				</div>
			</div>
		</div>

		<div class="card mt-3"
			style="box-shadow: 8px 9px 19px -10px rgba(33, 37, 41, 1);">
			<div class="card-body">
				<b>What to fix</b>
				<%
				if (r.tips.isEmpty()) {
				%>
				<p class="text-success mb-2">Nothing to fix. Your resume has all
					the required skills and sections.</p>
				<%
				} else {
				%>
				<ul class="mt-2">
					<%
					for (String tip : r.tips) {
					%>
					<li><%=Html.esc(tip)%></li>
					<%
					}
					%>
				</ul>
				<%
				}
				%>
				<a href="resume.jsp" class="btn btn-primary">Upload new resume</a> <a
					href="one_view.jsp?id=<%=jobId%>" class="btn btn-outline-primary">Back
					to job and Apply</a>
				<p class="text-muted mt-3 mb-0" style="font-size: 13px;">Checked
					by searching the text of your PDF or DOCX for the job skills. Old
					.doc files cannot be read.</p>
			</div>
		</div>
		<%
		}
		%>
	</div>
	<%@include file="all_component/footer.jsp"%>
</body>
</html>
