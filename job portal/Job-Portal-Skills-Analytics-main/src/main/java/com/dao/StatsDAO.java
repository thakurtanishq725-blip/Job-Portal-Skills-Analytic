package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Timestamp;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/** Numbers for the admin Home page: totals, the last-7-days chart and the recent activity list. */
public class StatsDAO {

	public static class Activity {
		public String title;
		public String detail;
		public Timestamp time;

		public String getWhen() {
			return ago(time);
		}
	}

	private Connection conn;

	public StatsDAO(Connection conn) {
		super();
		this.conn = conn;
	}

	private int count(String sql) {
		int n = 0;
		try {
			ResultSet rs = conn.prepareStatement(sql).executeQuery();
			if (rs.next()) {
				n = rs.getInt(1);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return n;
	}

	public int countUsers() {
		return count("select count(*) from user");
	}

	public int countJobs() {
		return count("select count(*) from jobs");
	}

	public int countActiveJobs() {
		return count("select count(*) from jobs where lower(status)='active'");
	}

	public int countApplications() {
		return count("select count(*) from applications");
	}

	/** Rows per day for the last {@code days} days, oldest day first (today is the last value). */
	public int[] lastDays(String table, String column, int days) {
		int[] out = new int[days];
		boolean ok = ("jobs".equals(table) && "pdate".equals(column))
				|| ("applications".equals(table) && "applied_on".equals(column));
		if (!ok) {
			return out;
		}
		try {
			LocalDate start = LocalDate.now().minusDays(days - 1);
			PreparedStatement ps = conn.prepareStatement("select date(" + column + "), count(*) from " + table
					+ " where " + column + " >= ? group by date(" + column + ")");
			ps.setTimestamp(1, Timestamp.valueOf(start.atStartOfDay()));
			ResultSet rs = ps.executeQuery();
			Map<LocalDate, Integer> map = new HashMap<LocalDate, Integer>();
			while (rs.next()) {
				map.put(rs.getDate(1).toLocalDate(), rs.getInt(2));
			}
			for (int i = 0; i < days; i++) {
				Integer c = map.get(start.plusDays(i));
				out[i] = (c == null) ? 0 : c;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return out;
	}

	/** Newest applications and newly posted jobs, mixed, newest first. */
	public List<Activity> recent(int limit) {
		List<Activity> list = new ArrayList<Activity>();
		try {
			PreparedStatement a = conn.prepareStatement(
					"select u.name, j.title, a.applied_on from applications a join user u on u.id = a.user_id "
							+ "join jobs j on j.id = a.job_id order by a.applied_on desc limit ?");
			a.setInt(1, limit);
			ResultSet r1 = a.executeQuery();
			while (r1.next()) {
				Activity x = new Activity();
				x.title = "New application received";
				x.detail = r1.getString(1) + " applied for " + r1.getString(2);
				x.time = r1.getTimestamp(3);
				list.add(x);
			}
			PreparedStatement j = conn.prepareStatement("select title, location, pdate from jobs order by pdate desc limit ?");
			j.setInt(1, limit);
			ResultSet r2 = j.executeQuery();
			while (r2.next()) {
				Activity x = new Activity();
				x.title = "New job posted";
				x.detail = r2.getString(1) + ", " + r2.getString(2);
				x.time = r2.getTimestamp(3);
				list.add(x);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		Collections.sort(list, new Comparator<Activity>() {
			public int compare(Activity p, Activity q) {
				long a = (p.time == null) ? 0 : p.time.getTime();
				long b = (q.time == null) ? 0 : q.time.getTime();
				return Long.compare(b, a);
			}
		});
		return list.size() > limit ? list.subList(0, limit) : list;
	}

	public static String ago(Timestamp t) {
		if (t == null) {
			return "";
		}
		long min = (System.currentTimeMillis() - t.getTime()) / 60000;
		if (min < 1) {
			return "Just now";
		}
		if (min < 60) {
			return min + (min == 1 ? " minute ago" : " minutes ago");
		}
		long h = min / 60;
		if (h < 24) {
			return h + (h == 1 ? " hour ago" : " hours ago");
		}
		long d = h / 24;
		if (d == 1) {
			return "Yesterday";
		}
		return d + " days ago";
	}
}
