package com.okworx.ilcd.validation.profiles.test;

import java.io.File;

import com.okworx.ilcd.validation.profile.Profile;
import com.okworx.ilcd.validation.profile.ProfileManager;

/**
 * The profile module being built, as passed by the failsafe configuration in the parent pom.
 */
public final class ProfileUnderTest {

	/** system property with the path of the profile jar built by the module */
	public static final String PROPERTY_JAR = "profile.jar";

	/** system property with the module's test resources folder, which holds the validation cases */
	public static final String PROPERTY_TEST_RESOURCES = "profile.testResources";

	private static Profile profile;

	private ProfileUnderTest() {
	}

	public static File jar() {
		return existingFile(PROPERTY_JAR);
	}

	public static File testResources() {
		String path = System.getProperty(PROPERTY_TEST_RESOURCES);
		return path == null ? null : new File(path);
	}

	/**
	 * @return the profile, registered with the {@link ProfileManager} on first use
	 */
	public static synchronized Profile profile() throws Exception {
		if (profile == null)
			profile = ProfileManager.getInstance().registerProfile(jar().toURI().toURL());
		return profile;
	}

	private static File existingFile(String property) {
		String path = System.getProperty(property);
		if (path == null)
			throw new IllegalStateException("system property '" + property + "' is not set, run the tests through the Maven build of a profile module");
		File file = new File(path);
		if (!file.exists())
			throw new IllegalStateException(property + " " + file + " does not exist");
		return file;
	}
}
