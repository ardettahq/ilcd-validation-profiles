package com.okworx.ilcd.validation.profiles.test;

import java.io.File;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * A validation case: a dataset file, or a folder containing an ILCD folder, whose header comment(s) state the expected
 * validation messages.
 * <p>
 * The header is the first XML comment of a dataset. It is a validation case if it contains
 * <ul>
 * <li>lines starting with <code>Validation error:</code> or <code>Validation warning:</code>, each an expected
 * message, or</li>
 * <li>a line saying that no messages are expected, e.g. "so no messages are expected".</li>
 * </ul>
 * Optional directives, one per line:
 * <ul>
 * <li><code>Message filter: &lt;regex&gt;</code> - only compare messages that contain a match</li>
 * <li><code>Stylesheet parameter: &lt;name&gt;=&lt;value&gt;</code> - set a stylesheet parameter ('true' and 'false'
 * are passed as booleans)</li>
 * </ul>
 * For a folder, the headers of all datasets in it are combined.
 */
public final class ValidationCase {

	private static final Pattern HEADER = Pattern.compile("^\\s*(?:<\\?xml[^>]*\\?>\\s*)?<!--(.*?)-->", Pattern.DOTALL);
	private static final Pattern EXPECTED = Pattern.compile("^\\s*(Validation (?:error|warning): .*?)\\s*$", Pattern.MULTILINE);
	private static final Pattern NONE_EXPECTED = Pattern.compile("(?im)^.*\\bno messages\\b.*\\bexpected\\b.*$");
	private static final Pattern FILTER = Pattern.compile("(?m)^\\s*Message filter:\\s*(.*?)\\s*$");
	private static final Pattern PARAMETER = Pattern.compile("(?m)^\\s*Stylesheet parameter:\\s*([^=\\s]+)\\s*=\\s*(.*?)\\s*$");

	private final String name;
	private final File source;
	private final List<String> expected = new ArrayList<>();
	private final Map<String, Object> parameters = new LinkedHashMap<>();
	private Pattern filter;

	private ValidationCase(String name, File source) {
		this.name = name;
		this.source = source;
	}

	public String getName() {
		return name;
	}

	public File getSource() {
		return source;
	}

	public List<String> getExpected() {
		return Collections.unmodifiableList(expected);
	}

	public Map<String, Object> getParameters() {
		return Collections.unmodifiableMap(parameters);
	}

	/**
	 * @return true if the message is to be compared with the expectations
	 */
	public boolean isRelevant(String message) {
		return filter == null || filter.matcher(message).find();
	}

	@Override
	public String toString() {
		return name;
	}

	/**
	 * Finds all validation cases below the given folder.
	 */
	public static List<ValidationCase> discover(File root) throws IOException {
		List<ValidationCase> result = new ArrayList<>();
		if (root != null && root.isDirectory())
			discover(root, root, result);
		return result;
	}

	private static void discover(File root, File dir, List<ValidationCase> result) throws IOException {
		File[] children = dir.listFiles();
		if (children == null)
			return;
		Arrays.sort(children);
		for (File child : children) {
			if (child.isDirectory() && new File(child, "ILCD").isDirectory()) {
				ValidationCase validationCase = new ValidationCase(relativeName(root, child), child);
				boolean found = false;
				for (File dataset : xmlFiles(child))
					found |= validationCase.readHeader(dataset);
				if (found)
					result.add(validationCase);
			} else if (child.isDirectory()) {
				discover(root, child, result);
			} else if (child.getName().toLowerCase().endsWith(".xml")) {
				ValidationCase validationCase = new ValidationCase(relativeName(root, child), child);
				if (validationCase.readHeader(child))
					result.add(validationCase);
			}
		}
	}

	private static List<File> xmlFiles(File dir) {
		List<File> result = new ArrayList<>();
		File[] children = dir.listFiles();
		if (children == null)
			return result;
		Arrays.sort(children);
		for (File child : children) {
			if (child.isDirectory())
				result.addAll(xmlFiles(child));
			else if (child.getName().toLowerCase().endsWith(".xml"))
				result.add(child);
		}
		return result;
	}

	private static String relativeName(File root, File file) {
		return root.toPath().relativize(file.toPath()).toString().replace(File.separatorChar, '/');
	}

	/**
	 * Reads expectations and directives from the dataset's header.
	 *
	 * @return true if the header declares expectations
	 */
	private boolean readHeader(File dataset) throws IOException {
		String content = new String(Files.readAllBytes(dataset.toPath()), StandardCharsets.UTF_8);
		if (content.startsWith("﻿"))
			content = content.substring(1);
		Matcher header = HEADER.matcher(content);
		if (!header.find())
			return false;
		String text = header.group(1);

		boolean declares = NONE_EXPECTED.matcher(text).find();
		Matcher m = EXPECTED.matcher(text);
		while (m.find()) {
			this.expected.add(m.group(1));
			declares = true;
		}
		Matcher f = FILTER.matcher(text);
		if (f.find())
			this.filter = Pattern.compile(f.group(1));
		Matcher p = PARAMETER.matcher(text);
		while (p.find()) {
			String value = p.group(2);
			this.parameters.put(p.group(1), "true".equals(value) ? Boolean.TRUE : "false".equals(value) ? (Object) Boolean.FALSE : value);
		}
		return declares;
	}
}
