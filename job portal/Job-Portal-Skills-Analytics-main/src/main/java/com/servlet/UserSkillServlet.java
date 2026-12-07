package com.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.DB.DBConnect;
import com.dao.SkillDAO;
import com.entity.User;
import com.util.SkillUtil;

/** A job seeker adds, changes or removes a skill on the My Skills page. */
@WebServlet("/user_skill")
public class UserSkillServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession();
		User u = (User) session.getAttribute("userobj");
		if (u == null || !"user".equals(u.getRole())) {
			resp.sendRedirect("login.jsp");
			return;
		}

		String msg;
		try {
			SkillDAO dao = new SkillDAO(DBConnect.getconn());
			if ("delete".equals(req.getParameter("action"))) {
				int id = Integer.parseInt(req.getParameter("id"));
				msg = dao.deleteUserSkill(u.getId(), id) ? "Skill removed." : "Could not remove the skill.";
			} else {
				String name = SkillUtil.cleanName(req.getParameter("skill"));
				if (name == null) {
					msg = "Please enter a valid skill name (letters, numbers and + # . - / only).";
				} else {
					int level = SkillUtil.parseLevel(req.getParameter("level"));
					msg = dao.addUserSkill(u.getId(), name, level) ? "Skill saved." : "Something went wrong on server!!";
				}
			}
		} catch (Exception e) {
			e.printStackTrace();
			msg = "Something went wrong on server!!";
		}
		session.setAttribute("succMsg", msg);
		resp.sendRedirect("my_skills.jsp");
	}
}
