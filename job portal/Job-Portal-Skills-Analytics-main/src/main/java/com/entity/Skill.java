package com.entity;

import com.util.SkillUtil;

/** One skill with a level: used for the skills a job needs and for the skills a user has. */
public class Skill {
	private int id;
	private String name;
	private int level; // 1 = Beginner, 2 = Intermediate, 3 = Advanced

	public Skill() {
		super();
	}

	public Skill(String name, int level) {
		super();
		this.name = name;
		this.level = level;
	}

	public int getId() { return id; }
	public void setId(int id) { this.id = id; }

	public String getName() { return name; }
	public void setName(String name) { this.name = name; }

	public int getLevel() { return level; }
	public void setLevel(int level) { this.level = level; }

	public String getLevelName() {
		return SkillUtil.levelName(level);
	}
}
