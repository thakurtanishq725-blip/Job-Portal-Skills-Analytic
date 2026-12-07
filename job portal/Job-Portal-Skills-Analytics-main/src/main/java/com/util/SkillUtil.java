package com.util;

import java.util.ArrayList;
import java.util.List;

import com.entity.Skill;

public class SkillUtil {

	public static final String[] LEVELS = { "Beginner", "Intermediate", "Advanced" };

	public static String levelName(int level) {
		if (level < 1 || level > LEVELS.length) {
			return LEVELS[0];
		}
		return LEVELS[level - 1];
	}

	public static int parseLevel(String s) {
		try {
			int l = Integer.parseInt(s.trim());
			return (l >= 1 && l <= LEVELS.length) ? l : 1;
		} catch (Exception e) {
			return 1;
		}
	}

	/** Trims and cleans a skill name. Returns null if it is empty or has strange characters. */
	public static String cleanName(String s) {
		if (s == null) {
			return null;
		}
		s = s.trim().replaceAll("\\s+", " ");
		if (s.isEmpty() || s.length() > 50) {
			return null;
		}
		if (!s.matches("[A-Za-z0-9 +#.\\-/&]+")) {
			return null;
		}
		return s;
	}

	/** Builds the skill list from the form fields skill[] and level[] (blank rows and duplicates are dropped). */
	public static List<Skill> fromRequest(String[] names, String[] levels) {
		List<Skill> list = new ArrayList<Skill>();
		if (names == null) {
			return list;
		}
		for (int i = 0; i < names.length && list.size() < 20; i++) {
			String n = cleanName(names[i]);
			if (n == null) {
				continue;
			}
			boolean dup = false;
			for (Skill s : list) {
				if (s.getName().equalsIgnoreCase(n)) {
					dup = true;
				}
			}
			if (!dup) {
				int lv = (levels != null && i < levels.length) ? parseLevel(levels[i]) : 1;
				list.add(new Skill(n, lv));
			}
		}
		return list;
	}
}
