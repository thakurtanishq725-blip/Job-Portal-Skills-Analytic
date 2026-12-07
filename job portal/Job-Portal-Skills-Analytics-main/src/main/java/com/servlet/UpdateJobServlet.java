package com.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.DB.DBConnect;
import java.util.List;

import com.dao.JobDAO;
import com.dao.SkillDAO;
import com.entity.Jobs;
import com.entity.Skill;
import com.util.SkillUtil;

@WebServlet("/update")
public class UpdateJobServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		try {
			int id = Integer.parseInt(req.getParameter("id"));
			String title = req.getParameter("title");
			String location = req.getParameter("location");
			String category = req.getParameter("category");
			String status = req.getParameter("status");
			String desc = req.getParameter("desc");

			Jobs j = new Jobs();
			j.setId(id);
			j.setTitle(title);
			j.setDescription(desc);
			j.setLocation(location);
			j.setStatus(status);
			j.setCategory(category);

			HttpSession session = req.getSession();

			JobDAO dao = new JobDAO(DBConnect.getconn());
			boolean f = dao.updateJob(j);
			if (f) {
				List<Skill> skills = SkillUtil.fromRequest(req.getParameterValues("skill"), req.getParameterValues("level"));
				new SkillDAO(DBConnect.getconn()).replaceJobSkills(id, skills);
				session.setAttribute("succMsg", "Job Updated Sucessfully..");
				resp.sendRedirect("view_job.jsp");
			} else {
				session.setAttribute("succMsg", "Something went wrong on server!!");
				resp.sendRedirect("view_job.jsp");
			}

		} catch (Exception e) {
			e.printStackTrace();
		}
	}

}
