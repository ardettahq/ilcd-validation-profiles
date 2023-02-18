package com.okworx.ilcd.validation.profiles.test;

import com.okworx.ilcd.validation.IValidator;
import com.okworx.ilcd.validation.ValidatorChain;
import com.okworx.ilcd.validation.events.IValidationEvent;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;

import java.io.File;

public class AbstractRuleTest {
	/*
	TODO: We want to be able to test individual validation rules.
	For this, we need proper structures where the profile to be tested is set up once and then
	the various tests are executed with different test vectors and corresponding expected results.

	in:
		global: profile
		individual:
			data / test vector
			# of expected errors
			expected message(s)
	 */

	protected final Logger log = LogManager.getLogger( this.getClass() );

	public AbstractRuleTest() {
	}

	protected ValidatorChain validator;

	private boolean runValidation(File file) {

		validator.reset();

		log.info("setting file");

		validator.setObjectsToValidate(file);

		log.info("validating");

		boolean result = validator.validate();

		for (IValidationEvent event : validator.getEventsList().getEvents()) {
			log.error(event);
		}

		return result;
	}

	public void logEvents(IValidator validator) {
		for ( IValidationEvent event : validator.getEventsList().getEvents() ) {
			log.info(event);
		}
	}

}