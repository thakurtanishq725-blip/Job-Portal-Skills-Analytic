<%@page import="java.util.*"%>
<%@page import="com.entity.Jobs"%>
<%@page import="com.util.Html"%>
<%@page import="com.util.SkillMatch"%>
<%@page import="com.entity.Skill"%>
<%@page import="com.entity.User"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.dao.SkillDAO"%>
<%
User jrMe = (User) session.getAttribute("userobj");
boolean jrShowMatch = jrMe != null && "user".equals(jrMe.getRole());
SkillDAO jrSd = new SkillDAO(DBConnect.getconn());
List<Skill> jrMine = jrShowMatch ? jrSd.getUserSkills(jrMe.getId()) : new ArrayList<Skill>();
if (list == null || list.isEmpty()) {
%>
<div class="filter-card text-center text-muted">No jobs available.</div>
<%
} else {
	for (Jobs jr : list) {
		String jrDesc = jr.getDescription() == null ? "" : jr.getDescription();
		if (jrDesc.length() > 110) {
			jrDesc = jrDesc.substring(0, 110) + "...";
		}
		SkillMatch.Result jrRes = jrShowMatch ? SkillMatch.match(jrSd.getJobSkills(jr.getId()), jrMine) : null;
%>
<div class="job-row">
	<div class="job-ico">
		<i class="fa-solid fa-code"></i>
	</div>
	<div class="job-main">
		<h6><%=Html.esc(jr.getTitle())%></h6>
		<div class="job-meta">
			<i class="fa-solid fa-location-dot"></i>
			<%=Html.esc(jr.getLocation())%>
			&nbsp;&bull;&nbsp;
			<%=Html.esc(jr.getCategory())%></div>
		<div class="job-meta"><%=Html.esc(jrDesc)%></div>
		<div class="job-meta">
			<i class="fa-regular fa-calendar"></i> Published:
			<%=Html.esc(jr.getPdate())%></div>
	</div>
	<%
	if (jrRes != null) {
	%>
	<div style="min-width: 170px;">
		<%
		if (jrRes.percent >= 0) {
		%>
		<span class="text-muted" style="font-size: .85rem">Your skill match</span>
		<div class="progress" style="height: 8px; width: 150px;">
			<div class="progress-bar" style="width: <%=jrRes.percent%>%"></div>
		</div>
		<b><%=jrRes.percent%>%</b>
		<%
		} else {
		%>
		<span class="text-muted" style="font-size: .85rem">No skills listed</span>
		<%
		}
		%>
	</div>
	<%
	}
	%>
	<div class="job-side">
		<span
			class="badge <%="Active".equalsIgnoreCase(jr.getStatus()) ? "bg-success" : "bg-secondary"%>"><%=Html.esc(jr.getStatus())%></span>
		<a href="one_view.jsp?id=<%=jr.getId()%>"
			class="btn btn-outline-primary btn-sm">View More <i
			class="fa-solid fa-arrow-right"></i></a>
	</div>
</div>
<%
	}
}
%>
