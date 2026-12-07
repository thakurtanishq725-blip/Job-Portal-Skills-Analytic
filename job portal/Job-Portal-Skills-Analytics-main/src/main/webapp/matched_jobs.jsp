<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@page import="java.util.*"%>
<%@page import="com.entity.Jobs"%>
<%@page import="com.entity.Skill"%>
<%@page import="com.entity.User"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.dao.JobDAO"%>
<%@page import="com.dao.SkillDAO"%>
<%@page import="com.util.Html"%>
<%@page import="com.util.SkillMatch"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Jobs matched to my skills</title>
<%@include file="all_component/all_css.jsp"%>
</head>
<body style="background-color: #f0f1f2;">
	<c:if test="${userobj.role ne 'user'}">
		<c:redirect url="login.jsp"></c:redirect>
	</c:if>
	<%@include file="all_component/navbar.jsp"%>
	<%
	User me = (User) session.getAttribute("userobj");
	SkillDAO sdao = new SkillDAO(DBConnect.getconn());
	List<Skill> mine = sdao.getUserSkills(me.getId());

	final Map<Integer, SkillMatch.Result> res = new HashMap<Integer, SkillMatch.Result>();
	List<Jobs> rows = new ArrayList<Jobs>();
	for (Jobs j : new JobDAO(DBConnect.getconn()).getAllJobs()) {
		SkillMatch.Result r = SkillMatch.match(sdao.getJobSkills(j.getId()), mine);
		if (r.percent >= 0) {
			res.put(j.getId(), r);
			rows.add(j);
		}
	}
	Collections.sort(rows, new Comparator<Jobs>() {
		public int compare(Jobs a, Jobs b) {
			return res.get(b.getId()).percent - res.get(a.getId()).percent;
		}
	});

	// which missing skill appears in most jobs
	Map<String, Integer> missCount = new LinkedHashMap<String, Integer>();
	for (Jobs j : rows) {
		for (String[] g : res.get(j.getId()).gaps) {
			String key = g[0];
			Integer old = missCount.get(key);
			missCount.put(key, old == null ? 1 : old + 1);
		}
	}
	String learn = null;
	int learnN = 0;
	for (Map.Entry<String, Integer> e : missCount.entrySet()) {
		if (e.getValue() > learnN) {
			learn = e.getKey();
			learnN = e.getValue();
		}
	}
	%>
	<div class="container mb-5" style="max-width: 1000px;">
		<div class="pg-head"><span class="pg-ico"><i class="fa-solid fa-star"></i></span><div><h2>Jobs matched to my skills</h2><p>Sorted by how well your skills fit each job</p></div></div>

		<%
		if (mine.isEmpty()) {
		%>
		<div class="alert alert-warning text-center" role="alert">
			You have not added your skills yet. <a href="my_skills.jsp">Add
				your skills</a> to see your match.
		</div>
		<%
		}
		if (rows.isEmpty()) {
		%>
		<h6 class="text-center text-danger mt-4">No job has listed required
			skills yet.</h6>
		<%
		} else {
		%>
		<div class="card"
			style="box-shadow: 8px 9px 19px -10px rgba(33, 37, 41, 1);">
			<div class="table-responsive">
				<table class="table table-striped mb-0 align-middle">
					<thead class="table-dark">
						<tr>
							<th>Job</th>
							<th>Location</th>
							<th>Match</th>
							<th>Missing skill</th>
							<th></th>
						</tr>
					</thead>
					<tbody>
						<%
						for (Jobs j : rows) {
							SkillMatch.Result r = res.get(j.getId());
						%>
						<tr>
							<td><%=Html.esc(j.getTitle())%></td>
							<td><%=Html.esc(j.getLocation())%></td>
							<td style="min-width: 150px;">
								<div class="progress" style="height: 10px;">
									<div class="progress-bar" style="width: <%=r.percent%>%"></div>
								</div> <b><%=r.percent%>%</b>
							</td>
							<td>
								<%
								if (r.gaps.isEmpty()) {
								%> <span class="badge bg-success">None</span> <%
 } else {
 	for (String[] g : r.gaps) {
 %> <span class="badge bg-danger"><%=Html.esc(g[0])%></span> <%
 	}
 }
 %>
							</td>
							<td><a href="one_view.jsp?id=<%=j.getId()%>"
								class="btn btn-sm btn-primary">View</a></td>
						</tr>
						<%
						}
						%>
					</tbody>
				</table>
			</div>
		</div>

		<%
		if (learn != null) {
		%>
		<div class="card mt-3"
			style="box-shadow: 8px 9px 19px -10px rgba(33, 37, 41, 1);">
			<div class="card-body">
				<b>Learn next</b>
				<p class="text-muted mb-0">
					<%=Html.esc(learn)%>
					is missing or below the needed level in
					<%=learnN%>
					of the jobs above. Improving it gives the biggest jump in your
					matches.
				</p>
			</div>
		</div>
		<%
		}
		}
		%>
	</div>
	<%@include file="all_component/footer.jsp"%>
</body>
</html>
