import java.io.File;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Collectors;

import com.okworx.ilcd.validation.XSLTStylesheetValidator;
import com.okworx.ilcd.validation.events.IValidationEvent;
import com.okworx.ilcd.validation.events.Severity;
import com.okworx.ilcd.validation.profile.Profile;
import com.okworx.ilcd.validation.profile.ProfileManager;

/**
 * Validates each scenario folder with the profile and compares the messages of the cross-checks between process and
 * product flow with the ones listed in the header of the scenario's process dataset.
 *
 * Usage: java -cp <ilcd-validation and its dependencies> RunScenarios.java <profile jar> <scenarios folder>
 */
public class RunScenarios {

	// messages of checkReferenceQuantity and checkGWPBiogenicCarbonContent; all other messages are ignored
	private static final Pattern RELEVANT = Pattern.compile("Bezugsgröße|is 'Mass' and the reference quantity is|GWP-biogenic is declared as non-zero");

	private static final Pattern EXPECTED = Pattern.compile("^\\s*(Validation (?:error|warning): .*?)\\s*$", Pattern.MULTILINE);

	public static void main(String[] args) throws Exception {
		Profile profile = ProfileManager.getInstance().registerProfile(new File(args[0]).toURI().toURL());

		File[] scenarios = new File(args[1]).listFiles(f -> new File(f, "ILCD").isDirectory());
		Arrays.sort(scenarios);

		int failures = 0;
		for (File scenario : scenarios) {
			XSLTStylesheetValidator validator = new XSLTStylesheetValidator();
			validator.setProfile(profile);
			validator.setObjectsToValidate(scenario);
			validator.validate();

			List<String> actual = new ArrayList<>();
			for (IValidationEvent event : validator.getEventsList().getEvents()) {
				if (RELEVANT.matcher(event.getMessage()).find())
					actual.add((event.getSeverity() == Severity.ERROR ? "Validation error: " : "Validation warning: ") + event.getMessage().trim());
			}
			List<String> expected = expectedMessages(new File(scenario, "ILCD/processes/process.xml"));

			if (sorted(actual).equals(sorted(expected))) {
				System.out.println("OK   " + scenario.getName());
			} else {
				failures++;
				System.out.println("FAIL " + scenario.getName());
				System.out.println("  expected: " + expected);
				System.out.println("  actual:   " + actual);
			}
		}
		System.out.println(failures == 0 ? "all " + scenarios.length + " scenarios passed" : failures + " of " + scenarios.length + " scenarios failed");
		System.exit(failures == 0 ? 0 : 1);
	}

	private static List<String> expectedMessages(File process) throws Exception {
		String content = new String(Files.readAllBytes(process.toPath()), StandardCharsets.UTF_8);
		String header = content.substring(content.indexOf("<!--"), content.indexOf("-->"));
		List<String> result = new ArrayList<>();
		Matcher m = EXPECTED.matcher(header);
		while (m.find())
			result.add(m.group(1));
		return result;
	}

	private static List<String> sorted(List<String> list) {
		return list.stream().sorted().collect(Collectors.toList());
	}
}
