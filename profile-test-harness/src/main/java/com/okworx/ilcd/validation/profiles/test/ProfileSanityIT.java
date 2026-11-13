package com.okworx.ilcd.validation.profiles.test;

import static org.junit.Assert.assertNotNull;
import static org.junit.Assert.assertTrue;

import java.util.ArrayList;
import java.util.List;

import javax.xml.transform.ErrorListener;
import javax.xml.transform.TransformerException;
import javax.xml.transform.TransformerFactory;
import javax.xml.transform.stream.StreamSource;

import org.junit.Test;

import com.okworx.ilcd.validation.profile.Profile;
import com.okworx.ilcd.validation.util.PrefixBuilder;

/**
 * Checks that apply to every profile module.
 */
public class ProfileSanityIT {

	@Test
	public void profileLoads() throws Exception {
		Profile profile = ProfileUnderTest.profile();
		assertNotNull("profile name", profile.getName());
		assertNotNull("profile version", profile.getVersion());
	}

	@Test
	public void stylesheetsCompile() throws Exception {
		Profile.Bundle<String>[] bundles = ProfileUnderTest.profile().getStylesheetBundles();
		if (bundles == null)
			return;
		List<String> errors = new ArrayList<>();
		for (Profile.Bundle<String> bundle : bundles) {
			String url = PrefixBuilder.buildPrefix(bundle.getJarPath(), bundle.getUrlPrefix()) + bundle.getResource();
			TransformerFactory factory = TransformerFactory.newInstance();
			factory.setErrorListener(new ErrorListener() {
				public void warning(TransformerException e) {
				}

				public void error(TransformerException e) {
					errors.add(url + ": " + e.getMessageAndLocation());
				}

				public void fatalError(TransformerException e) {
					errors.add(url + ": " + e.getMessageAndLocation());
				}
			});
			try {
				factory.newTemplates(new StreamSource(url));
			} catch (TransformerException e) {
				errors.add(url + ": " + e.getMessageAndLocation());
			}
		}
		assertTrue("stylesheets that don't compile:\n" + String.join("\n", errors), errors.isEmpty());
	}
}
