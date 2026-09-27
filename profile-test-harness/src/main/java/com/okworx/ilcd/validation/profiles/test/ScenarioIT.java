package com.okworx.ilcd.validation.profiles.test;

import static org.junit.Assert.assertEquals;

import java.util.ArrayList;
import java.util.Collection;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.junit.runners.Parameterized;
import org.junit.runners.Parameterized.Parameter;
import org.junit.runners.Parameterized.Parameters;

import com.okworx.ilcd.validation.XSLTStylesheetValidator;
import com.okworx.ilcd.validation.events.IValidationEvent;
import com.okworx.ilcd.validation.events.Severity;
import com.okworx.ilcd.validation.profile.Profile;

/**
 * Validates each {@link Scenario} of the module with the module's profile and compares the messages from the
 * profile's own stylesheet (not from included profiles) with the expected ones.
 */
@RunWith(Parameterized.class)
public class ScenarioIT {

	@Parameters(name = "{0}")
	public static Collection<Object[]> scenarios() throws Exception {
		return Scenario.discover(ProfileUnderTest.testResources()).stream().map(s -> new Object[] { s }).collect(Collectors.toList());
	}

	@Parameter
	public Scenario scenario;

	@Test
	public void validate() throws Exception {
		Profile profile = ProfileUnderTest.profile();

		XSLTStylesheetValidator validator = new XSLTStylesheetValidator();
		validator.setProfile(profile);
		for (Map.Entry<String, Object> parameter : scenario.getParameters().entrySet())
			validator.setTransformationParameter(parameter.getKey(), parameter.getValue());
		validator.setObjectsToValidate(scenario.getSource());
		validator.validate();

		List<String> actual = new ArrayList<>();
		for (IValidationEvent event : validator.getEventsList().getEvents()) {
			// only messages of the profile's own stylesheet
			if (!profile.getDescription().equals(event.getAspectDescription()))
				continue;
			if (event.getSeverity() != Severity.ERROR && event.getSeverity() != Severity.WARNING)
				continue;
			if (!scenario.isRelevant(event.getMessage()))
				continue;
			actual.add((event.getSeverity() == Severity.ERROR ? "Validation error: " : "Validation warning: ") + event.getMessage());
		}

		assertEquals("messages for " + scenario, normalized(scenario.getExpected()), normalized(actual));
	}

	/** sorted, with whitespace runs collapsed, one message per line for readable diffs */
	private static String normalized(List<String> messages) {
		return messages.stream().map(m -> m.trim().replaceAll("\\s+", " ")).sorted().collect(Collectors.joining("\n"));
	}
}
