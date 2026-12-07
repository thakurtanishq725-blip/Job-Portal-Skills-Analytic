package com.entity;

/** One job application: which user applied to which job, and its current status. */
public class Application {
	private int id;
	private int userId;
	private int jobId;
	private String status;
	private String appliedOn;

	// extra fields filled by JOIN queries (for display only)
	private String jobTitle;
	private String jobLocation;
	private String jobCategory;
	private String userName;
	private String userEmail;
	private String userQualification;
	private String resume;
	private int matchPercent = -1; // skill match with the job, -1 = job has no required skills

	public Application() {
		super();
	}

	public int getId() { return id; }
	public void setId(int id) { this.id = id; }

	public int getUserId() { return userId; }
	public void setUserId(int userId) { this.userId = userId; }

	public int getJobId() { return jobId; }
	public void setJobId(int jobId) { this.jobId = jobId; }

	public String getStatus() { return status; }
	public void setStatus(String status) { this.status = status; }

	public String getAppliedOn() { return appliedOn; }
	public void setAppliedOn(String appliedOn) { this.appliedOn = appliedOn; }

	public String getJobTitle() { return jobTitle; }
	public void setJobTitle(String jobTitle) { this.jobTitle = jobTitle; }

	public String getJobLocation() { return jobLocation; }
	public void setJobLocation(String jobLocation) { this.jobLocation = jobLocation; }

	public String getJobCategory() { return jobCategory; }
	public void setJobCategory(String jobCategory) { this.jobCategory = jobCategory; }

	public String getUserName() { return userName; }
	public void setUserName(String userName) { this.userName = userName; }

	public String getUserEmail() { return userEmail; }
	public void setUserEmail(String userEmail) { this.userEmail = userEmail; }

	public String getUserQualification() { return userQualification; }
	public void setUserQualification(String userQualification) { this.userQualification = userQualification; }

	public int getMatchPercent() { return matchPercent; }
	public void setMatchPercent(int matchPercent) { this.matchPercent = matchPercent; }

	public String getResume() { return resume; }
	public void setResume(String resume) { this.resume = resume; }
}
