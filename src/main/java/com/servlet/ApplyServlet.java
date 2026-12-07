package com.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.DB.DBConnect;
import com.dao.ApplicationDAO;
import com.dao.JobDAO;
import com.dao.UserDAO;
import com.entity.User;

/** A logged-in job seeker applies for a job (a resume must be uploaded first). */
@WebServlet("/apply")
public class ApplyServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession();
		User u = (User) session.getAttribute("userobj");
		if (u == null || !"user".equals(u.getRole())) {
			resp.sendRedirect("login.jsp");
			return;
		}

		int jobId;
		try {
			jobId = Integer.parseInt(req.getParameter("jobId"));
		} catch (Exception e) {
			resp.sendRedirect("home.jsp");
			return;
		}

		try {
			UserDAO udao = new UserDAO(DBConnect.getconn());
			ApplicationDAO adao = new ApplicationDAO(DBConnect.getconn());
			JobDAO jdao = new JobDAO(DBConnect.getconn());

			String resume = udao.getResume(u.getId());

			if (jdao.getJobById(jobId) == null) {
				session.setAttribute("succMsg", "This job is no longer available.");
				resp.sendRedirect("home.jsp");
			} else if (resume == null || resume.isEmpty()) {
				session.setAttribute("succMsg", "Please upload your resume before applying.");
				resp.sendRedirect("resume.jsp");
			} else if (adao.hasApplied(u.getId(), jobId)) {
				session.setAttribute("succMsg", "You have already applied for this job.");
				resp.sendRedirect("one_view.jsp?id=" + jobId);
			} else if (adao.apply(u.getId(), jobId)) {
				session.setAttribute("succMsg", "Applied successfully. You can track the status here.");
				resp.sendRedirect("my_applications.jsp");
			} else {
				session.setAttribute("succMsg", "Something went wrong on server!!");
				resp.sendRedirect("one_view.jsp?id=" + jobId);
			}
		} catch (Exception e) {
			e.printStackTrace();
			resp.sendRedirect("home.jsp");
		}
	}
}
