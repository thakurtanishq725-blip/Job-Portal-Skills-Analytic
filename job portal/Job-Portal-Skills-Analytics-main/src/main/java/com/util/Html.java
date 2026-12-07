package com.util;

/** Small helper to escape text before printing it in a JSP (prevents HTML/script injection). */
public class Html {

	public static String esc(String s) {
		if (s == null) {
			return "";
		}
		StringBuilder sb = new StringBuilder(s.length() + 16);
		for (int i = 0; i < s.length(); i++) {
			char c = s.charAt(i);
			switch (c) {
			case 38: sb.append("&amp;"); break;
			case 60: sb.append("&lt;"); break;
			case 62: sb.append("&gt;"); break;
			case 34: sb.append("&quot;"); break;
			case 39: sb.append("&#39;"); break;
			default: sb.append(c);
			}
		}
		return sb.toString();
	}
}
