<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.dao.SkillDAO"%>
<%@page import="com.util.Html"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Skills Demand</title>
<%@include file="all_component/all_css.jsp"%>
</head>
<body style="background-color: #f0f1f2;">
	<c:if test="${userobj.role ne 'admin'}">
		<c:redirect url="login.jsp"></c:redirect>
	</c:if>
	<%@include file="all_component/navbar.jsp"%>
	<%
	String fLoc = request.getParameter("location");
	String fCat = request.getParameter("category");
	if (fLoc == null) {
		fLoc = "";
	}
	if (fCat == null) {
		fCat = "";
	}
	SkillDAO sdao = new SkillDAO(DBConnect.getconn());
	List<SkillDAO.Demand> demand = sdao.getDemand(fLoc, fCat);
	Map<String, Integer> byLoc = sdao.getDemandByLocation(fCat);
	List<String> locations = sdao.distinctJobValues("location");
	List<String> categories = sdao.distinctJobValues("category");
	int maxJobs = demand.isEmpty() ? 1 : Math.max(1, demand.get(0).jobs);
	int maxLoc = 1;
	for (int v : byLoc.values()) {
		maxLoc = Math.max(maxLoc, v);
	}
	%>
	<div class="container mb-5">
		<div class="pg-head"><span class="pg-ico"><i class="fa-solid fa-chart-column"></i></span><div><h2>Skills Demand</h2><p>Calculated from the Required Skills of the posted jobs and the skills added by users.</p></div></div>

		<form action="skills_demand.jsp" method="get"
			class="row g-2 justify-content-center mb-3">
			<div class="col-md-3">
				<select name="location" class="form-select" aria-label="Location">
					<option value="">All locations</option>
					<%
					for (String l : locations) {
					%>
					<option value="<%=Html.esc(l)%>"
						<%=l.equals(fLoc) ? "selected" : ""%>><%=Html.esc(l)%></option>
					<%
					}
					%>
				</select>
			</div>
			<div class="col-md-3">
				<select name="category" class="form-select" aria-label="Category">
					<option value="">All categories</option>
					<%
					for (String cname : categories) {
					%>
					<option value="<%=Html.esc(cname)%>"
						<%=cname.equals(fCat) ? "selected" : ""%>><%=Html.esc(cname)%></option>
					<%
					}
					%>
				</select>
			</div>
			<div class="col-md-1 d-grid">
				<button type="submit" class="btn btn-primary">Show</button>
			</div>
		</form>

		<%
		if (demand.isEmpty()) {
		%>
		<h6 class="text-center text-danger mt-4">No skills found. Add
			Required Skills when you post or edit a job.</h6>
		<%
		} else {
		%>
		<div class="row g-3">
			<div class="col-md-6">
				<div class="card h-100"
					style="box-shadow: 8px 9px 19px -10px rgba(33, 37, 41, 1);">
					<div class="card-body">
						<b>Top skills asked in job posts</b>
						<%
						for (SkillDAO.Demand d : demand) {
						%>
						<div class="d-flex align-items-center gap-2 my-2">
							<span style="width: 110px;"><%=Html.esc(d.skill)%></span>
							<div class="progress flex-grow-1" style="height: 10px;">
								<div class="progress-bar"
									style="width: <%=d.jobs * 100 / maxJobs%>%"></div>
							</div>
							<b><%=d.jobs%></b>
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
						<b>Skill gap: jobs asking vs candidates having</b>
						<table class="table table-sm align-middle mt-2">
							<thead>
								<tr>
									<th>Skill</th>
									<th>Jobs</th>
									<th>Candidates</th>
									<th>Gap</th>
								</tr>
							</thead>
							<tbody>
								<%
								for (SkillDAO.Demand d : demand) {
								%>
								<tr>
									<td><%=Html.esc(d.skill)%></td>
									<td><%=d.jobs%></td>
									<td><%=d.candidates%></td>
									<td>
										<%
										if (d.candidates < d.jobs) {
										%> <span class="badge bg-danger">Shortage</span> <%
 } else {
 %> <span class="badge bg-success">Enough</span> <%
 }
 %>
									</td>
								</tr>
								<%
								}
								%>
							</tbody>
						</table>

						<b>Jobs with required skills, by location</b>
						<%
						for (Map.Entry<String, Integer> e : byLoc.entrySet()) {
						%>
						<div class="d-flex align-items-center gap-2 my-2">
							<span style="width: 110px;"><%=Html.esc(e.getKey())%></span>
							<div class="progress flex-grow-1" style="height: 10px;">
								<div class="progress-bar bg-secondary"
									style="width: <%=e.getValue() * 100 / maxLoc%>%"></div>
							</div>
							<b><%=e.getValue()%></b>
						</div>
						<%
						}
						%>
					</div>
				</div>
			</div>
		</div>
		<%
		}
		%>
	</div>
	<%@include file="all_component/footer.jsp"%>
</body>
</html>
