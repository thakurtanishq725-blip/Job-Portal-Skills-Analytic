<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>
<%!private static String navAct(String cur, String... pages) {
		for (String p : pages) {
			if (cur != null && cur.endsWith("/" + p)) {
				return " active";
			}
		}
		return "";
	}%>
<%
String navCur = request.getServletPath();
%>
<c:choose>
	<c:when test="${userobj.role eq 'admin'}">
		<div class="adm-shell">
			<aside class="adm-side">
				<a class="app-brand" href="admin.jsp"><span class="app-logo"><i
						class="fa-solid fa-briefcase"></i></span> Job Portal</a> <a
					class="adm-link<%=navAct(navCur, "admin.jsp")%>" href="admin.jsp"><i
					class="fa-solid fa-house"></i> Home</a> <a
					class="adm-link<%=navAct(navCur, "add_job.jsp")%>" href="add_job.jsp"><i
					class="fa-solid fa-circle-plus"></i> Post Jobs</a> <a
					class="adm-link<%=navAct(navCur, "view_job.jsp", "edit_job.jsp")%>"
					href="view_job.jsp"><i class="fa-solid fa-eye"></i> View Jobs</a> <a
					class="adm-link<%=navAct(navCur, "applications.jsp")%>"
					href="applications.jsp"><i class="fa-solid fa-users"></i>
					Applications</a> <a
					class="adm-link<%=navAct(navCur, "skills_demand.jsp")%>"
					href="skills_demand.jsp"><i class="fa-solid fa-chart-column"></i>
					Skills Demand</a>
			</aside>
			<div class="adm-main">
				<div class="adm-top">
					<a href="#" class="app-btn" data-bs-toggle="modal"
						data-bs-target="#exampleModal"><i class="fa-solid fa-user"></i>
						Admin <i class="fa-solid fa-chevron-down" style="font-size: .7rem"></i></a>
					<a href="logout" class="app-btn"><i
						class="fa-solid fa-right-from-bracket"></i> Logout</a>
				</div>
	</c:when>
	<c:otherwise>
		<header class="app-nav">
			<div class="wrap">
				<a class="app-brand" href="index.jsp"><span class="app-logo"><i
						class="fa-solid fa-briefcase"></i></span> Job Portal</a> <a
					class="app-link<%=navAct(navCur, "index.jsp")%>" href="index.jsp"><i
					class="fa-solid fa-house"></i> Home</a>
				<c:if test="${userobj.role eq 'user'}">
					<a class="app-link<%=navAct(navCur, "home.jsp", "more_view.jsp", "one_view.jsp", "matched_jobs.jsp", "resume_check.jsp")%>"
						href="home.jsp"><i class="fa-solid fa-briefcase"></i> Jobs</a>
					<a class="app-link<%=navAct(navCur, "my_applications.jsp")%>"
						href="my_applications.jsp"><i class="fa-solid fa-list-check"></i>
						My Applications</a>
					<a class="app-link<%=navAct(navCur, "resume.jsp")%>"
						href="resume.jsp"><i class="fa-solid fa-file-lines"></i> My
						Resume</a>
					<a class="app-link<%=navAct(navCur, "my_skills.jsp")%>"
						href="my_skills.jsp"><i class="fa-solid fa-star"></i> My Skills</a>
				</c:if>
				<div class="app-right">
					<c:if test="${userobj.role eq 'user'}">
						<a href="#" class="app-btn" data-bs-toggle="modal"
							data-bs-target="#exampleModal"><i class="fa-solid fa-user"></i>
							<c:out value="${userobj.name}" /> <i
							class="fa-solid fa-chevron-down" style="font-size: .7rem"></i></a>
						<a href="logout" class="app-btn"><i
							class="fa-solid fa-right-from-bracket"></i> Logout</a>
					</c:if>
					<c:if test="${empty userobj}">
						<a href="login.jsp" class="app-btn"><i
							class="fa-solid fa-right-to-bracket"></i> Login</a>
						<a href="signup.jsp" class="app-btn"
							style="background: #fff; color: #10294f;"><i
							class="fa-solid fa-user-plus"></i> Sign Up</a>
					</c:if>
				</div>
			</div>
		</header>
	</c:otherwise>
</c:choose>

<!-- Modal -->
<div class="modal fade" id="exampleModal" tabindex="-1"
	aria-labelledby="exampleModalLabel" aria-hidden="true">
	<div class="modal-dialog">
		<div class="modal-content">
			<div class="modal-header">
				<h5 class="modal-title" id="exampleModalLabel">Profile</h5>
				<button type="button" class="btn-close" data-bs-dismiss="modal"
					aria-label="Close">
				</button>
			</div>
			<div class="modal-body">
				<div class="card bg-dark text-white">
					<div class="card-body">
						<div class="text-center text-primary">
							<i class="fas fa-user-circle fa-3x"></i>
						</div>

						<table class="table text-white">
							<tbody>
								<tr>
									<th scope="row">Name</th>
									<th>${userobj.name}</th>
								</tr>

								<tr>
									<th scope="row">Qualification</th>
									<th>${userobj.qualification}</th>
								</tr>

								<tr>
									<th scope="row">Email</th>
									<th>${userobj.email}</th>
								</tr>
							</tbody>
						</table>
					</div>
				</div>
				
				
			</div>
			<div class="modal-footer">
				<button type="button" class="btn btn-secondary" data-bs-dismiss="modal"
					aria-label="Close">Close</button>
				<a href="edit_profile.jsp" class="btn btn-primary">Edit</a>
			</div>
		</div>
	</div>
</div>