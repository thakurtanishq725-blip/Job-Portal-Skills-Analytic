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
import com.entity.User;

/** Admin changes an application status: Pending / Shortlisted / Accepted / Rejected. */
@WebServlet("/update_status")
public class UpdateStatusServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession();
		User u = (User) session.getAttribute("userobj");
		if (u == null || !"admin".equals(u.getRole())) {
			resp.sendRedirect("login.jsp");
			return;
		}

		String back = "applications.jsp";
		try {
			int id = Integer.parseInt(req.getParameter("id"));
			String status = req.getParameter("status");
			int job = 0;
			try {
				job = Integer.parseInt(req.getParameter("job"));
			} catch (Exception ignore) {
				job = 0;
			}
			if (job > 0) {
				back = "applications.jsp?job=" + job;
			}

			boolean f = new ApplicationDAO(DBConnect.getconn()).updateStatus(id, status);
			session.setAttribute("succMsg", f ? "Status updated to " + status : "Could not update status.");
		} catch (Exception e) {
			e.printStackTrace();
			session.setAttribute("succMsg", "Something went wrong on server!!");
		}
		resp.sendRedirect(back);
	}
}
