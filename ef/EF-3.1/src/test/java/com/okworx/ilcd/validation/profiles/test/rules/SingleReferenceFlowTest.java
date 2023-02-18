package com.okworx.ilcd.validation.profiles.test.rules;

import com.okworx.ilcd.validation.*;
import com.okworx.ilcd.validation.exception.InvalidProfileException;
import com.okworx.ilcd.validation.profile.ProfileManager;
import com.okworx.ilcd.validation.profiles.test.AbstractRuleTest;
import org.junit.FixMethodOrder;
import org.junit.Test;
import org.junit.runners.MethodSorters;

import java.io.File;
import java.net.MalformedURLException;
import java.net.URL;

@FixMethodOrder(MethodSorters.NAME_ASCENDING)
public class SingleReferenceFlowTest extends AbstractRuleTest {

	//@Test
	public void testBatchMode() throws InvalidProfileException, MalformedURLException {

		new ProfileManager.ProfileManagerBuilder()
		.registerDefaultProfiles(false, false)
		.build();
		
		this.validator = new ValidatorChain("Composite Validator");

		IDatasetsValidator v1 = new SchemaValidator();
		v1.setParameter(SchemaValidator.PARAM_IGNORE_REFERENCE_OBJECTS, false);
		this.validator.add(v1);

		IDatasetsValidator v2 = new XSLTStylesheetValidator();
		this.validator.add(v2);
//

//		IDatasetsValidator v5 = new ReferenceFlowValidator();
//		v5.setParameter(ReferenceFlowValidator.PARAM_IGNORE_REFERENCE_OBJECTS, true);
//		this.validator.add(v5);

//		IDatasetsValidator v3 = new LinkValidator();
//		v3.setParameter(LinkValidator.PARAM_IGNORE_REFERENCE_OBJECTS, false);
//		this.validator.add(v3);


//		IDatasetsValidator v4 = new LinkNameValidator();
//		v3.setParameter(LinkNameValidator.PARAM_IGNORE_REFERENCE_OBJECTS, true);
//		this.validator.add(v4);

//		this.validator.setParameter(LinkValidator.PARAM_IGNORE_REFERENCE_OBJECTS, false);



		//validator.setProfile(ProfileManager.getInstance().registerProfile(TestConfig.getEFProfileURL()));
		validator.setProfile(ProfileManager.getInstance().registerProfile(new URL("file:/Users/oli/git/ilcdvalidation-profiles/ef/EF-3.1/target/EF-3.1-3.1.1-SNAPSHOT.jar")));
		//boolean result = runValidation(new File("/Users/oli/scratch/EF/ecoinvent/8 lots 2022-03-07/8lots Apparel3 2022-03-07/ILCD"));
//		boolean result = runValidation(new File("/Users/oli/Downloads/99d3942b-b9f5-4f29-b6b9-c916b7d69cd6.xml"));

		validator.setBatchMode(false);

		log.warn(validator.getEventsList().size() + " events ");

//		assertTrue(result);
//		assertEquals(0, validator.getEventsList().size());

	}

}
