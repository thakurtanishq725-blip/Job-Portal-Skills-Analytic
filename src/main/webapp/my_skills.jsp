<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>
<%@page import="com.entity.Skill"%>
<%@page import="com.entity.User"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.dao.SkillDAO"%>
<%@page import="com.util.Html"%>
<%@page import="com.util.SkillUtil"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Skills</title>
<%@include file="all_component/all_css.jsp"%>
</head>
<body style="background-color: #f0f1f2;">
	<c:if test="${userobj.role ne 'user'}">
		<c:redirect url="login.jsp"></c:redirect>
	</c:if>
	<%@include file="all_component/navbar.jsp"%>
	<%
	User me = (User) session.getAttribute("userobj");
	List<Skill> mySkills = new SkillDAO(DBConnect.getconn()).getUserSkills(me.getId());
	%>
	<div class="container p-4">
		<div class="row">
			<div class="col-md-8 offset-md-2">
				<div class="card"
					style="box-shadow: 8px 9px 19px -10px rgba(33, 37, 41, 1);">
					<div class="card-body">
						<div class="text-center text-primary">
							<i class="fa-solid fa-star fa-3x"></i>
						</div>
						<h5 class="text-center mt-2">My Skills</h5>
						<p class="text-muted text-center">
							Qualification: ${userobj.qualification}. Your skills are compared
							with every job to show a match percentage.
						</p>

						<c:if test="${not empty succMsg }">
							<div class="alert alert-info" role="alert">${succMsg }</div>
							<c:remove var="succMsg" />
						</c:if>

						<%
						if (mySkills.isEmpty()) {
						%>
						<p class="text-danger text-center">You have not added any skill
							yet.</p>
						<%
						} else {
						%>
						<table class="table align-middle">
							<thead>
								<tr>
									<th>Skill</th>
									<th>Level</th>
									<th></th>
								</tr>
							</thead>
							<tbody>
								<%
								for (Skill s : mySkills) {
								%>
								<tr>
									<td><%=Html.esc(s.getName())%></td>
									<td><span class="badge bg-success"><%=s.getLevelName()%></span></td>
									<td class="text-end">
										<form action="user_skill" method="post" class="d-inline">
											<input type="hidden" name="action" value="delete"> <input
												type="hidden" name="id" value="<%=s.getId()%>">
											<button type="submit" class="btn btn-sm btn-outline-danger">
												<i class="fa-solid fa-trash"></i> Remove
											</button>
										</form>
									</td>
								</tr>
								<%
								}
								%>
							</tbody>
						</table>
						<%
						}
						%>

						<h6 class="mt-3">Add a skill</h6>
						<form action="user_skill" method="post" class="row g-2">
							<input type="hidden" name="action" value="add">
							<div class="col-md-6">
								<input type="text" name="skill" maxlength="50" required
									class="form-control" placeholder="Skill, e.g. Python"
									aria-label="Skill name">
							</div>
							<div class="col-md-4">
								<select name="level" class="form-select" aria-label="Level">
									<%
									for (int i = 1; i <= 3; i++) {
									%>
									<option value="<%=i%>"><%=SkillUtil.levelName(i)%></option>
									<%
									}
									%>
								</select>
							</div>
							<div class="col-md-2 d-grid">
								<button type="submit" class="btn btn-primary">Add</button>
							</div>
						</form>
						<p class="text-muted mt-2 mb-3">Adding a skill you already have
							changes its level.</p>

						<div class="text-center">
							<a href="matched_jobs.jsp" class="btn btn-dark"><i
								class="fa-solid fa-briefcase"></i> See jobs matched to my skills</a>
						</div>
					</div>
				</div>
			</div>
		</div>
	</div>
	<%@include file="all_component/footer.jsp"%>
</body>
</html>
