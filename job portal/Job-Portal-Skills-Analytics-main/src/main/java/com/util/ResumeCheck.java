package com.util;

import java.util.ArrayList;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

import com.entity.Skill;

/** Checks the text of a resume against the skills a job needs, and checks that the usual sections exist. */
public class ResumeCheck {

	public static class Line {
		public String name;
		public boolean found;
		public String note = "";

		public Line(String name, boolean found, String note) {
			this.name = name;
			this.found = found;
			this.note = note;
		}
	}

	public static class Result {
		public int percent = -1;
		public int foundCount = 0;
		public int total = 0;
		public List<Line> skills = new ArrayList<Line>();
		public List<Line> sections = new ArrayList<Line>();
		public List<String> tips = new ArrayList<String>();
	}

	/** Whole-word search, so "Java" does not match "JavaScript" and "C" does not match "C++". */
	public static boolean containsSkill(String text, String skill) {
		Pattern p = Pattern.compile("(?<![A-Za-z0-9+#])" + Pattern.quote(skill) + "(?![A-Za-z0-9+#])",
				Pattern.CASE_INSENSITIVE);
		return p.matcher(text).find();
	}

	private static boolean has(String text, String regex) {
		return Pattern.compile(regex, Pattern.CASE_INSENSITIVE).matcher(text).find();
	}

	private static boolean hasPhone(String text) {
		Matcher m = Pattern.compile("(?<!\\d)\\+?\\d[\\d\\s().-]{8,}\\d(?!\\d)").matcher(text);
		while (m.find()) {
			int digits = m.group().replaceAll("\\D", "").length();
			if (digits >= 10 && digits <= 13) {
				return true;
			}
		}
		return false;
	}

	public static Result analyze(String text, List<Skill> required, List<Skill> profile) {
		Result r = new Result();
		r.total = required.size();

		for (Skill req : required) {
			boolean found = containsSkill(text, req.getName());
			String note = "";
			if (found) {
				r.foundCount++;
			} else if (SkillMatch.find(profile, req.getName()) != null) {
				note = " (in your profile, not in resume)";
			}
			r.skills.add(new Line(req.getName(), found, note));
		}
		if (r.total > 0) {
			r.percent = r.foundCount * 100 / r.total;
		}

		boolean email = has(text, "[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}");
		boolean phone = hasPhone(text);
		String contactNote = "";
		if (email && !phone) {
			contactNote = " (phone missing)";
		} else if (!email && phone) {
			contactNote = " (email missing)";
		}
		boolean education = has(text, "\\b(education|academic|qualification)");
		boolean skills = has(text, "\\bskills?\\b");
		boolean projects = has(text, "\\bprojects?\\b");
		boolean experience = has(text, "\\b(experience|internship|work history|employment)");

		r.sections.add(new Line("Contact (email, phone)", email && phone, contactNote));
		r.sections.add(new Line("Education", education, ""));
		r.sections.add(new Line("Skills", skills, ""));
		r.sections.add(new Line("Projects", projects, ""));
		r.sections.add(new Line("Experience or Internship", experience, ""));

		if (text.trim().length() < 150) {
			r.tips.add("Very little text was found in the resume. Scanned image PDFs cannot be read, so upload a text PDF or a DOCX.");
		}
		for (Line l : r.skills) {
			if (!l.found) {
				if (l.note.isEmpty()) {
					r.tips.add("Add " + l.name + " to your Skills section if you have used it.");
				} else {
					r.tips.add("Mention " + l.name + " in your Skills section or in a project, because your profile already lists it.");
				}
			}
		}
		if (!(email && phone)) {
			r.tips.add("Add your email and phone number at the top of the resume.");
		}
		if (!education) {
			r.tips.add("Add an Education section.");
		}
		if (!skills) {
			r.tips.add("Add a Skills section.");
		}
		if (!projects) {
			r.tips.add("Add a Projects section.");
		}
		if (!experience) {
			r.tips.add("Add an Internship or Experience section, even a small one.");
		}
		return r;
	}
}
