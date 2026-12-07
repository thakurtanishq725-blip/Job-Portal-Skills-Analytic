package com.util;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.dao.SkillDAO;
import com.entity.Application;
import com.entity.Skill;

/** Compares the skills a job needs with the skills a user has. */
public class SkillMatch {

	public static class Result {
		public int percent = -1; // -1 = the job lists no required skills
		public List<String> ok = new ArrayList<String>(); // skills the user already has at the needed level
		public List<String[]> gaps = new ArrayList<String[]>(); // {skill name, explanation}
	}

	public static Skill find(List<Skill> list, String name) {
		if (list != null) {
			for (Skill s : list) {
				if (s.getName().equalsIgnoreCase(name)) {
					return s;
				}
			}
		}
		return null;
	}

	/** A required skill counts only if the user has it at the same or a higher level. */
	public static Result match(List<Skill> required, List<Skill> have) {
		Result r = new Result();
		if (required == null || required.isEmpty()) {
			return r;
		}
		int matched = 0;
		for (Skill req : required) {
			Skill mine = find(have, req.getName());
			String need = req.getName() + " - needs " + req.getLevelName();
			if (mine != null && mine.getLevel() >= req.getLevel()) {
				matched++;
				r.ok.add(need + ", you have " + mine.getLevelName());
			} else if (mine != null) {
				r.gaps.add(new String[] { req.getName(), need + ", you have " + mine.getLevelName() });
			} else {
				r.gaps.add(new String[] { req.getName(), need + ", not in your skills" });
			}
		}
		r.percent = matched * 100 / required.size();
		return r;
	}

	/** Fills matchPercent of every application (admin Applications page). */
	public static void fillMatches(List<Application> apps, SkillDAO dao) {
		Map<Integer, List<Skill>> jobCache = new HashMap<Integer, List<Skill>>();
		Map<Integer, List<Skill>> userCache = new HashMap<Integer, List<Skill>>();
		for (Application a : apps) {
			List<Skill> req = jobCache.get(a.getJobId());
			if (req == null) {
				req = dao.getJobSkills(a.getJobId());
				jobCache.put(a.getJobId(), req);
			}
			List<Skill> have = userCache.get(a.getUserId());
			if (have == null) {
				have = dao.getUserSkills(a.getUserId());
				userCache.put(a.getUserId(), have);
			}
			a.setMatchPercent(match(req, have).percent);
		}
	}
}
