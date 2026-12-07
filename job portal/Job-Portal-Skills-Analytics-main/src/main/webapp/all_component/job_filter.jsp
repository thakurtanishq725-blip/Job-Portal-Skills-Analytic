<%@page import="java.util.*"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.dao.SkillDAO"%>
<%@page import="com.util.Html"%>
<%
String jfLoc = request.getParameter("loc");
String jfCat = request.getParameter("cat");
SkillDAO jfDao = new SkillDAO(DBConnect.getconn());
List<String> jfLocs = jfDao.distinctJobValues("location");
List<String> jfCats = jfDao.distinctJobValues("category");
%>
<form action="more_view.jsp" method="get" class="filter-card">
	<div class="row g-3 align-items-end">
		<div class="col-md-4">
			<label class="form-label fw-semibold"><i
				class="fa-solid fa-location-dot text-primary"></i> Location</label> <select
				name="loc" class="form-select">
				<option value="lo">Choose location</option>
				<%
				for (String jl : jfLocs) {
				%>
				<option value="<%=Html.esc(jl)%>"
					<%=jl.equals(jfLoc) ? "selected" : ""%>><%=Html.esc(jl)%></option>
				<%
				}
				%>
			</select>
		</div>
		<div class="col-md-4">
			<label class="form-label fw-semibold"><i
				class="fa-solid fa-table-cells-large text-primary"></i> Category</label> <select
				name="cat" class="form-select">
				<option value="ca">Choose category</option>
				<%
				for (String jc : jfCats) {
				%>
				<option value="<%=Html.esc(jc)%>"
					<%=jc.equals(jfCat) ? "selected" : ""%>><%=Html.esc(jc)%></option>
				<%
				}
				%>
			</select>
		</div>
		<div class="col-md-4 d-grid">
			<button type="submit" class="btn btn-primary">
				<i class="fa-solid fa-magnifying-glass"></i> Search
			</button>
		</div>
	</div>
</form>
