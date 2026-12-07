package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.entity.Application;

public class ApplicationDAO {

	public static final String[] STATUSES = { "Pending", "Shortlisted", "Accepted", "Rejected" };

	private Connection conn;

	public ApplicationDAO(Connection conn) {
		super();
		this.conn = conn;
	}

	/** Returns true if this user has already applied for this job. */
	public boolean hasApplied(int userId, int jobId) {
		boolean f = false;
		try {
			PreparedStatement ps = conn.prepareStatement("select id from applications where user_id=? and job_id=?");
			ps.setInt(1, userId);
			ps.setInt(2, jobId);
			ResultSet rs = ps.executeQuery();
			if (rs.next()) {
				f = true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return f;
	}

	/** Saves a new application with status Pending. */
	public boolean apply(int userId, int jobId) {
		boolean f = false;
		try {
			PreparedStatement ps = conn.prepareStatement("insert into applications(user_id, job_id) values(?,?)");
			ps.setInt(1, userId);
			ps.setInt(2, jobId);
			f = ps.executeUpdate() == 1;
		} catch (Exception e) {
			e.printStackTrace();
		}
		return f;
	}

	/** Applications of one user (Application status page for the job seeker). */
	public List<Application> getByUser(int userId) {
		List<Application> list = new ArrayList<Application>();
		try {
			String sql = "select a.id, a.user_id, a.job_id, a.status, a.applied_on, j.title, j.location, j.category "
					+ "from applications a join jobs j on a.job_id = j.id where a.user_id=? order by a.id desc";
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setInt(1, userId);
			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				Application a = new Application();
				a.setId(rs.getInt("id"));
				a.setUserId(rs.getInt("user_id"));
				a.setJobId(rs.getInt("job_id"));
				a.setStatus(rs.getString("status"));
				a.setAppliedOn(rs.getTimestamp("applied_on") + "");
				a.setJobTitle(rs.getString("title"));
				a.setJobLocation(rs.getString("location"));
				a.setJobCategory(rs.getString("category"));
				list.add(a);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	/** Applicants for the admin. jobId = 0 means all jobs. */
	public List<Application> getForAdmin(int jobId) {
		List<Application> list = new ArrayList<Application>();
		try {
			String sql = "select a.id, a.user_id, a.job_id, a.status, a.applied_on, j.title, j.location, j.category, "
					+ "u.name, u.email, u.qualification, u.resume "
					+ "from applications a join jobs j on a.job_id = j.id join user u on a.user_id = u.id ";
			if (jobId > 0) {
				sql += "where a.job_id=? ";
			}
			sql += "order by a.id desc";
			PreparedStatement ps = conn.prepareStatement(sql);
			if (jobId > 0) {
				ps.setInt(1, jobId);
			}
			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				Application a = new Application();
				a.setId(rs.getInt("id"));
				a.setUserId(rs.getInt("user_id"));
				a.setJobId(rs.getInt("job_id"));
				a.setStatus(rs.getString("status"));
				a.setAppliedOn(rs.getTimestamp("applied_on") + "");
				a.setJobTitle(rs.getString("title"));
				a.setJobLocation(rs.getString("location"));
				a.setJobCategory(rs.getString("category"));
				a.setUserName(rs.getString("name"));
				a.setUserEmail(rs.getString("email"));
				a.setUserQualification(rs.getString("qualification"));
				a.setResume(rs.getString("resume"));
				list.add(a);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	/** Number of applicants for one job (shown on the admin View Jobs page). */
	public int countForJob(int jobId) {
		int n = 0;
		try {
			PreparedStatement ps = conn.prepareStatement("select count(*) from applications where job_id=?");
			ps.setInt(1, jobId);
			ResultSet rs = ps.executeQuery();
			if (rs.next()) {
				n = rs.getInt(1);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return n;
	}

	/** Admin changes the status of an application. Only the 4 known statuses are accepted. */
	public boolean updateStatus(int applicationId, String status) {
		boolean valid = false;
		for (String s : STATUSES) {
			if (s.equals(status)) {
				valid = true;
			}
		}
		if (!valid) {
			return false;
		}
		boolean f = false;
		try {
			PreparedStatement ps = conn.prepareStatement("update applications set status=? where id=?");
			ps.setString(1, status);
			ps.setInt(2, applicationId);
			f = ps.executeUpdate() == 1;
		} catch (Exception e) {
			e.printStackTrace();
		}
		return f;
	}
}
