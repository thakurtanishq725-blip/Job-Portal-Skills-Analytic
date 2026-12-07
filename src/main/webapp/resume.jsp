<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import="java.io.File"%>
<%@page import="java.util.Date"%>
<%@page import="com.entity.User"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.dao.UserDAO"%>
<%@page import="com.util.ResumeStorage"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Resume</title>
<%@include file="all_component/all_css.jsp"%>
</head>
<body>
	<c:if test="${userobj.role ne 'user'}">
		<c:redirect url="login.jsp"></c:redirect>
	</c:if>
	<%@include file="all_component/navbar.jsp"%>
	<%
	User me = (User) session.getAttribute("userobj");
	String rName = new UserDAO(DBConnect.getconn()).getResume(me.getId());
	File rFile = ResumeStorage.safeName(rName) ? new File(ResumeStorage.dir(), rName) : null;
	boolean hasResume = rFile != null && rFile.isFile();
	String rType = "-", rSize = "-", rDate = "-";
	if (hasResume) {
		rType = rName.substring(rName.lastIndexOf('.') + 1).toUpperCase();
		long bytes = rFile.length();
		rSize = bytes >= 1024 * 1024 ? String.format("%.1f MB", bytes / 1048576.0) : Math.max(1, bytes / 1024) + " KB";
		rDate = new java.text.SimpleDateFormat("dd MMM yyyy, hh:mm a").format(new Date(rFile.lastModified()));
	}
	%>
	<div class="container mb-5" style="max-width: 1150px;">
		<div class="pg-head">
			<span class="pg-ico"><i class="fa-solid fa-file-lines"></i></span>
			<div>
				<h2>My Resume</h2>
				<p>Upload and manage your resume to apply for jobs.</p>
			</div>
		</div>

		<c:if test="${not empty succMsg }">
			<div class="alert alert-info" role="alert">${succMsg }</div>
			<c:remove var="succMsg" />
		</c:if>

		<div class="row g-3">
			<div class="col-lg-7">
				<div class="card p-3 mb-3">
					<%
					if (hasResume) {
					%>
					<div class="d-flex align-items-center gap-3">
						<span class="pg-ico" style="background: #dcfce7; color: #15803d;"><i
							class="fa-solid fa-check"></i></span>
						<div>
							<b class="fs-5" style="color: #15803d;">Resume uploaded</b>
							<div class="text-muted">Your resume is ready. View it, or upload a new one anytime.</div>
						</div>
					</div>
					<div class="d-flex align-items-center gap-3 flex-wrap my-3 p-3 rounded"
						style="background: #f6f9ff; border: 1px solid #e3e9f4;">
						<span class="badge bg-danger"><%=rType%></span>
						<div class="flex-grow-1">
							<b>Current resume</b>
							<div class="text-muted" style="font-size: .9rem">
								Uploaded on
								<%=rDate%>
								&bull;
								<%=rSize%></div>
						</div>
						<a href="download_resume?uid=<%=me.getId()%>" target="_blank"
							class="btn btn-outline-primary"><i class="fa-solid fa-eye"></i>
							View</a>
					</div>
					<%
					} else {
					%>
					<div class="d-flex align-items-center gap-3 mb-3">
						<span class="pg-ico" style="background: #fee2e2; color: #b91c1c;"><i
							class="fa-solid fa-exclamation"></i></span>
						<div>
							<b class="fs-5" style="color: #b91c1c;">No resume uploaded yet</b>
							<div class="text-muted">You need a resume to apply for jobs.</div>
						</div>
					</div>
					<%
					}
					%>
					<form action="upload_resume" method="post"
						enctype="multipart/form-data">
						<label class="form-label fw-semibold">Choose file (PDF, DOC,
							DOCX - max 2 MB)</label> <input type="file" name="resume"
							accept=".pdf,.doc,.docx" class="form-control mb-3" required>
						<button type="submit" class="btn btn-primary w-100">
							<i class="fa-solid fa-upload"></i>
							<%=hasResume ? "Upload / Replace Resume" : "Upload Resume"%>
						</button>
					</form>
				</div>

				<div class="card p-3">
					<b>Resume Tips</b>
					<div class="text-muted mb-3">Make your resume stand out and improve your match.</div>
					<div class="row g-3"><div class="col-md-3 col-6"><b>Keep it concise</b><div class="text-muted" style="font-size:.9rem">1-2 pages is ideal.</div></div><div class="col-md-3 col-6"><b>Highlight your skills</b><div class="text-muted" style="font-size:.9rem">Use the same names as in the job.</div></div><div class="col-md-3 col-6"><b>Show your experience</b><div class="text-muted" style="font-size:.9rem">Add projects and internships.</div></div><div class="col-md-3 col-6"><b>Use a clean format</b><div class="text-muted" style="font-size:.9rem">PDF or DOCX with real text.</div></div></div>
				</div>
			</div>

			<div class="col-lg-5">
				<div class="card p-3 mb-3">
					<b>Resume Overview</b>
					<div class="text-muted mb-2">Quick facts about your resume</div>
					<div class="row g-2">
						<div class="col-6">
							<div class="stat-card" style="background: #e8f0ff">
								<div>
									<div class="s-lbl">File type</div>
									<div class="s-num" style="font-size: 1.4rem"><%=rType%></div>
								</div>
							</div>
						</div>
						<div class="col-6">
							<div class="stat-card" style="background: #f1ecff">
								<div>
									<div class="s-lbl">File size</div>
									<div class="s-num" style="font-size: 1.4rem"><%=rSize%></div>
								</div>
							</div>
						</div>
						<div class="col-12">
							<div class="stat-card" style="background: #e9f8f0">
								<div>
									<div class="s-lbl">Uploaded on</div>
									<div class="s-num" style="font-size: 1.2rem"><%=rDate%></div>
								</div>
							</div>
						</div>
					</div>
				</div>
				<div class="card p-3">
					<b>Check it against a job</b>
					<p class="text-muted">See which job skills and sections are
						missing from your resume before you apply.</p>
					<div>
						<a href="home.jsp" class="btn btn-outline-primary">Browse jobs</a>
					</div>
				</div>
			</div>
		</div>
	</div>
	<%@include file="all_component/footer.jsp"%>
</body>
</html>
