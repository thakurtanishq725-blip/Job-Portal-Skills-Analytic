package com.servlet;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.StandardCopyOption;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import com.DB.DBConnect;
import com.dao.UserDAO;
import com.entity.User;
import com.util.ResumeStorage;

@WebServlet("/upload_resume")
@MultipartConfig(maxFileSize = 2 * 1024 * 1024, maxRequestSize = 3 * 1024 * 1024)
public class UploadResumeServlet extends HttpServlet {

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
			Part part = req.getPart("resume");
			String ext = (part == null) ? null : ResumeStorage.allowedExtension(part.getSubmittedFileName());

			if (part == null || part.getSize() == 0) {
				msg = "Please choose a file.";
			} else if (ext == null) {
				msg = "Only PDF, DOC or DOCX files are allowed.";
			} else if (part.getSize() > ResumeStorage.MAX_SIZE) {
				msg = "File is too large. Maximum size is 2 MB.";
			} else {
				String newName = "resume_" + u.getId() + "_" + System.currentTimeMillis() + ext;
				File target = new File(ResumeStorage.dir(), newName);
				try (InputStream in = part.getInputStream()) {
					Files.copy(in, target.toPath(), StandardCopyOption.REPLACE_EXISTING);
				}

				UserDAO dao = new UserDAO(DBConnect.getconn());
				String oldName = dao.getResume(u.getId());
				if (dao.updateResume(u.getId(), newName)) {
					// remove the previous file so old resumes do not pile up
					if (ResumeStorage.safeName(oldName)) {
						new File(ResumeStorage.dir(), oldName).delete();
					}
					u.setResume(newName);
					msg = "Resume uploaded successfully.";
				} else {
					target.delete();
					msg = "Something went wrong on server!!";
				}
			}
		} catch (IllegalStateException e) {
			// thrown by the container when the upload is bigger than the @MultipartConfig limit
			msg = "File is too large. Maximum size is 2 MB.";
		} catch (Exception e) {
			e.printStackTrace();
			msg = "Something went wrong on server!!";
		}

		session.setAttribute("succMsg", msg);
		resp.sendRedirect("resume.jsp");
	}
}
