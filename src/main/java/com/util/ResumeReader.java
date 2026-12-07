package com.util;

import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.StandardCharsets;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;

import org.apache.pdfbox.pdmodel.PDDocument;
import org.apache.pdfbox.text.PDFTextStripper;

/** Reads the plain text of a resume. Supports PDF and DOCX (old .doc files are not supported). */
public class ResumeReader {

	private static final int MAX_DOCX_BYTES = 20 * 1024 * 1024;

	/** Returns the text, or null if the file type is not supported or the file cannot be read. */
	public static String read(File f) {
		String n = f.getName().toLowerCase();
		try {
			if (n.endsWith(".pdf")) {
				return readPdf(f);
			}
			if (n.endsWith(".docx")) {
				return readDocx(f);
			}
		} catch (Throwable t) {
			t.printStackTrace();
		}
		return null;
	}

	private static String readPdf(File f) throws IOException {
		try (PDDocument doc = PDDocument.load(f)) {
			return new PDFTextStripper().getText(doc);
		}
	}

	private static String readDocx(File f) throws IOException {
		try (ZipFile z = new ZipFile(f)) {
			ZipEntry e = z.getEntry("word/document.xml");
			if (e == null) {
				return null;
			}
			byte[] bytes;
			try (InputStream in = z.getInputStream(e)) {
				bytes = in.readNBytes(MAX_DOCX_BYTES);
			}
			String xml = new String(bytes, StandardCharsets.UTF_8);
			xml = xml.replace("</w:p>", "\n").replace("<w:tab/>", " ").replace("<w:br/>", "\n");
			xml = xml.replaceAll("<[^>]+>", "");
			return xml.replace("&lt;", "<").replace("&gt;", ">").replace("&quot;", "\"").replace("&apos;", "'")
					.replace("&amp;", "&");
		}
	}
}
