package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

import com.entity.Skill;

public class SkillDAO {

	/** One row of the admin Skills Demand page. */
	public static class Demand {
		public String skill;
		public int jobs; // how many jobs ask for this skill
		public int candidates; // how many registered users have this skill
	}

	private Connection conn;

	public SkillDAO(Connection conn) {
		super();
		this.conn = conn;
	}

	// ---------- skills a job needs ----------

	public List<Skill> getJobSkills(int jobId) {
		return readSkills("select id, skill, level from job_skills where job_id=? order by id", jobId);
	}

	/** Replaces all required skills of a job (used when a job is posted or edited). */
	public boolean replaceJobSkills(int jobId, List<Skill> skills) {
		boolean ok = false;
		try {
			boolean oldAuto = conn.getAutoCommit();
			conn.setAutoCommit(false);
			try {
				PreparedStatement del = conn.prepareStatement("delete from job_skills where job_id=?");
				del.setInt(1, jobId);
				del.executeUpdate();

				PreparedStatement ins = conn
						.prepareStatement("insert into job_skills(job_id, skill, level) values(?,?,?)");
				for (Skill s : skills) {
					ins.setInt(1, jobId);
					ins.setString(2, s.getName());
					ins.setInt(3, s.getLevel());
					ins.addBatch();
				}
				ins.executeBatch();
				conn.commit();
				ok = true;
			} catch (Exception e) {
				e.printStackTrace();
				conn.rollback();
			} finally {
				conn.setAutoCommit(oldAuto);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return ok;
	}

	// ---------- skills a user has ----------

	public List<Skill> getUserSkills(int userId) {
		return readSkills("select id, skill, level from user_skills where user_id=? order by skill", userId);
	}

	/** Adds a skill, or changes its level if the user already has it. */
	public boolean addUserSkill(int userId, String name, int level) {
		boolean f = false;
		try {
			PreparedStatement ps = conn.prepareStatement(
					"insert into user_skills(user_id, skill, level) values(?,?,?) on duplicate key update level=?");
			ps.setInt(1, userId);
			ps.setString(2, name);
			ps.setInt(3, level);
			ps.setInt(4, level);
			ps.executeUpdate();
			f = true;
		} catch (Exception e) {
			e.printStackTrace();
		}
		return f;
	}

	public boolean deleteUserSkill(int userId, int skillId) {
		boolean f = false;
		try {
			PreparedStatement ps = conn.prepareStatement("delete from user_skills where id=? and user_id=?");
			ps.setInt(1, skillId);
			ps.setInt(2, userId);
			f = ps.executeUpdate() == 1;
		} catch (Exception e) {
			e.printStackTrace();
		}
		return f;
	}

	private List<Skill> readSkills(String sql, int id) {
		List<Skill> list = new ArrayList<Skill>();
		try {
			PreparedStatement ps = conn.prepareStatement(sql);
			ps.setInt(1, id);
			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				Skill s = new Skill();
				s.setId(rs.getInt(1));
				s.setName(rs.getString(2));
				s.setLevel(rs.getInt(3));
				list.add(s);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	// ---------- admin: skills demand ----------

	/** Top skills asked in job posts, with the number of candidates who have each skill. Filters may be empty. */
	public List<Demand> getDemand(String location, String category) {
		List<Demand> list = new ArrayList<Demand>();
		try {
			String sql = "select js.skill, count(distinct js.job_id) c from job_skills js "
					+ "join jobs j on j.id = js.job_id where 1=1";
			if (location != null && !location.isEmpty()) {
				sql += " and j.location=?";
			}
			if (category != null && !category.isEmpty()) {
				sql += " and j.category=?";
			}
			sql += " group by js.skill order by c desc, js.skill limit 15";
			PreparedStatement ps = conn.prepareStatement(sql);
			int i = 1;
			if (location != null && !location.isEmpty()) {
				ps.setString(i++, location);
			}
			if (category != null && !category.isEmpty()) {
				ps.setString(i++, category);
			}
			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				Demand d = new Demand();
				d.skill = rs.getString(1);
				d.jobs = rs.getInt(2);
				list.add(d);
			}

			Map<String, Integer> have = new HashMap<String, Integer>();
			ResultSet rs2 = conn.prepareStatement(
					"select skill, count(distinct user_id) from user_skills group by skill").executeQuery();
			while (rs2.next()) {
				have.put(rs2.getString(1).toLowerCase(), rs2.getInt(2));
			}
			for (Demand d : list) {
				Integer c = have.get(d.skill.toLowerCase());
				d.candidates = (c == null) ? 0 : c;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	/** Number of jobs with required skills, per location (optionally only one category). */
	public Map<String, Integer> getDemandByLocation(String category) {
		Map<String, Integer> map = new LinkedHashMap<String, Integer>();
		try {
			String sql = "select j.location, count(distinct j.id) c from jobs j "
					+ "join job_skills js on js.job_id = j.id";
			if (category != null && !category.isEmpty()) {
				sql += " where j.category=?";
			}
			sql += " group by j.location order by c desc limit 10";
			PreparedStatement ps = conn.prepareStatement(sql);
			if (category != null && !category.isEmpty()) {
				ps.setString(1, category);
			}
			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				map.put(rs.getString(1), rs.getInt(2));
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return map;
	}

	/** Distinct values of jobs.location or jobs.category for the filter drop-downs. */
	public List<String> distinctJobValues(String column) {
		List<String> list = new ArrayList<String>();
		if (!"location".equals(column) && !"category".equals(column)) {
			return list;
		}
		try {
			ResultSet rs = conn.prepareStatement("select distinct " + column + " from jobs where " + column
					+ " is not null and " + column + " <> '' order by 1").executeQuery();
			while (rs.next()) {
				list.add(rs.getString(1));
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}
}
