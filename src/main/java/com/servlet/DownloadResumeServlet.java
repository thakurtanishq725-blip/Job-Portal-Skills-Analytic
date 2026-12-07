package com.servlet;

import java.io.File;
import java.io.IOException;
import java.io.OutputStream;
import java.nio.file.Files;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.DB.DBConnect;
import com.dao.UserDAO;
import com.entity.User;
import com.util.ResumeStorage;

/** Sends a resume file. Allowed for the owner of the resume and for the admin only. */
@WebServlet("/download_resume")
public class DownloadResumeServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession();
		User cu = (User) session.getAttribute("userobj");
		if (cu == null) {
			resp.sendRedirect("login.jsp");
			return;
		}

		int uid;
		try {
			uid = Integer.parseInt(req.getParameter("uid"));
		} catch (Exception e) {
			resp.sendError(HttpServletResponse.SC_BAD_REQUEST);
			return;
		}

		boolean isAdmin = "admin".equals(cu.getRole());
		if (!isAdmin && cu.getId() != uid) {
			resp.sendError(HttpServletResponse.SC_FORBIDDEN);
			return;
		}

		String name = new UserDAO(DBConnect.getconn()).getResume(uid);
		if (!ResumeStorage.safeName(name)) {
			resp.sendError(HttpServletResponse.SC_NOT_FOUND, "No resume uploaded");
			return;
		}
		File f = new File(ResumeStorage.dir(), name);
		if (!f.isFile()) {
			resp.sendError(HttpServletResponse.SC_NOT_FOUND, "Resume file not found");
			return;
		}

		String lower = name.toLowerCase();
		String type = "application/octet-stream";
		if (lower.endsWith(".pdf")) {
			type = "application/pdf";
		} else if (lower.endsWith(".docx")) {
			type = "application/vnd.openxmlformats-officedocument.wordprocessingml.document";
		} else if (lower.endsWith(".doc")) {
			type = "application/msword";
		}
		resp.setContentType(type);
		resp.setContentLengthLong(f.length());
		resp.setHeader("Content-Disposition", "inline; filename=\"" + name + "\"");
		resp.setHeader("X-Content-Type-Options", "nosniff");
		try (OutputStream out = resp.getOutputStream()) {
			Files.copy(f.toPath(), out);
		}
	}
}
