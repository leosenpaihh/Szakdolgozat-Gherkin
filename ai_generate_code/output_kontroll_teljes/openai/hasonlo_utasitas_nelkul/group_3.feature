# Csoport: 3
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1916_Animation-Emphasis-Basic-75_Amount_Transparency_Effect.html
# Teszt: AOOTest-1915_Animation-Emphasis-Basic-100_Amount_Transparency_Effect.html
# Teszt: AOOTest-1909_Animation-Emphasis-Basic-Style_Emphasis_Effect.html
# Teszt: AOOTest-1913_Animation-Emphasis-Basic-50_Amount_Transparency_Effect.html
# Teszt: AOOTest-1912_Animation-Emphasis-Basic-25_Amount_Transparency_Effect.html
# Teszt: AOOTest-1911_Animation-Emphasis-Basic-Red_Color_Teeter_Effect.html

Feature: AOO Animation Emphasis Tests

  Background:
    Given Need apache.org account to get sample document

  Scenario: Check OOXML(MS PowerPoint) support with feature 75% Amount Transparency Basic Emphasis Animation Effect in AOO
    When Open the sample document FFCMS2007FFCSD_Animation_Transparency0030.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    And Play it by main menu (or press F5)
    Then See animation effect (see attached : FFCMS2007FFCSD_Animation_Transparency0030.avi)
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu (or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

  Scenario: Check OOXML(MS PowerPoint) support with feature 100% Amount Transparency Basic Emphasis Animation Effect in AOO
    When Open the sample document FFCMS2007FFCSD_Animation_Transparency0040.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    And Play it by main menu (or press F5)
    Then See animation effect (see attached : FFCMS2007FFCSD_Animation_Transparency0040.avi)
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu (or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

  Scenario: Check OOXML(MS PowerPoint) support with feature Style Emphasis Basic Emphasis Animation Effect in AOO
    When Open the sample document FFCMS2007FFCSD_Animation_StyleEmphasis0010.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    And Play it by main menu (or press F5)
    Then See animation effect (see attached : FFCMS2007FFCSD_Animation_StyleEmphasis0010.avi)
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu (or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

  Scenario: Check OOXML(MS PowerPoint) support with feature 50% Amount Transparency Basic Emphasis Animation Effect in AOO
    When Open the sample document FFCMS2007FFCSD_Animation_Transparency0020.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    And Play it by main menu (or press F5)
    Then See animation effect (see attached : FFCMS2007FFCSD_Animation_Transparency0020.avi)
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu (or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

  Scenario: Check OOXML(MS PowerPoint) support with feature 25% Amount Transparency Basic Emphasis Animation Effect in AOO
    When Open the sample document FFCMS2007FFCSD_Animation_Transparency0010.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    And Play it by main menu (or press F5)
    Then See animation effect (see attached : FFCMS2007FFCSD_Animation_Transparency0010.avi)
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu (or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

  Scenario: Check OOXML(MS PowerPoint) support with feature Red Color Teeter Basic Emphasis Animation Effect in AOO
    When Open the sample document FFCMS2007FFCSD_Animation_Teeter0020.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    And Play it by main menu (or press F5)
    Then See animation effect (see attached : FFCMS2007FFCSD_Animation_Teeter0020.avi)
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu (or press F5)
    Then It displays same between MS PowerPoint and AOO Impress
