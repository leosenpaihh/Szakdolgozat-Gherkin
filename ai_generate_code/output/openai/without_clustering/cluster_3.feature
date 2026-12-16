# Cluster: 3
# AI: OPENAI
# Tesztesetek száma: 6

# Source: AOOTest-1916_Animation-Emphasis-Basic-75_Amount_Transparency_Effect.html
Feature: Check OOXML (MS PowerPoint) support for 75% Amount Transparency Basic Emphasis Animation Effect

  Background: 
    Given I have an apache.org account to get the sample document

  Scenario: Verify the animation effect in MS PowerPoint and AOO Impress
    When I open the sample document "FFCMS2007FFCSD_Animation_Transparency0030.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    And I play it using the main menu
    Then I should see the animation effect
    When I open the document in AOO
    Then it should open successfully
    When I play it using the main menu
    Then it should display the same animation effect as in MS PowerPoint

# Source: AOOTest-1915_Animation-Emphasis-Basic-100_Amount_Transparency_Effect.html
Feature: Check OOXML(MS PowerPoint) support with 100% Amount Transparency Basic Emphasis Animation Effect in AOO

  Background:
    Given the user has an apache.org account to access the sample document

  Scenario: Verify animation effect support in AOO
    When the user opens the sample document "FFCMS2007FFCSD_Animation_Transparency0040.pptx" from the svn
    And the user plays the document in MS PowerPoint 2007
    Then the user should see the animation effect
    When the user opens the document in AOO
    Then the document should open successfully
    When the user plays the document in AOO
    Then it should display the same animation effect as in MS PowerPoint

# Source: AOOTest-1909_Animation-Emphasis-Basic-Style_Emphasis_Effect.html
Feature: Check OOXML(MS PowerPoint) support with Style Emphasis Basic Emphasis Animation Effect in AOO

  Background:
    Given I have an apache.org account to get the sample document

  Scenario: Verify animation effect in AOO
    When I open the sample document "FFCMS2007FFCSD_Animation_StyleEmphasis0010.pptx" from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    And I play it by main menu or press F5
    Then I should see the animation effect
    When I open the same document in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it should display the same animation effect between MS PowerPoint and AOO Impress

# Source: AOOTest-1913_Animation-Emphasis-Basic-50_Amount_Transparency_Effect.html
Feature: Check OOXML Support for 50% Amount Transparency Basic Emphasis Animation Effect

Background:
  Given I have an apache.org account
  And I have access to the sample document "FFCMS2007FFCSD_Animation_Transparency0020.pptx"

Scenario: Verify 50% Amount Transparency Basic Emphasis Animation Effect in MS PowerPoint
  When I open the sample document in MS PowerPoint 2007
  And I play the presentation by the main menu
  Then I should see the animation effect

Scenario: Verify opening in AOO
  When I open the sample document in AOO
  Then it should open successfully

Scenario: Verify playback in AOO
  When I play the presentation in AOO by the main menu
  Then it should display the same animation effect as in MS PowerPoint

# Source: AOOTest-1912_Animation-Emphasis-Basic-25_Amount_Transparency_Effect.html
Feature: Check OOXML(MS PowerPoint) support with feature 25% Amount Transparency Basic Emphasis Animation Effect in AOO

Background:
  Given I have an apache.org account
  And I have access to the sample document

Scenario: Open and play animation effect in MS PowerPoint
  When I open the sample document "FFCMS2007FFCSD_Animation_Transparency0010.pptx" in MS PowerPoint 2007
  And I play it by main menu or press F5
  Then I should see the animation effect

Scenario: Open and play animation effect in AOO
  When I open the sample document "FFCMS2007FFCSD_Animation_Transparency0010.pptx" in AOO
  Then it can be opened successfully
  When I play it by main menu or press F5
  Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1911_Animation-Emphasis-Basic-Red_Color_Teeter_Effect.html
Feature: Check OOXML(MS PowerPoint) support with Red Color Teeter Basic Emphasis Animation Effect in AOO

Background: 
  Given I have an apache.org account to get the sample document

Scenario: Verify Red Color Teeter Basic Emphasis Animation Effect
  Given I open the sample document "FFCMS2007FFCSD_Animation_Teeter0020.pptx" from svn "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
  When I play the presentation by main menu or press F5
  Then I should see the animation effect
  When I open it in AOO
  Then it can be opened successfully
  When I play it by main menu or press F5
  Then it displays the same animation effect as in MS PowerPoint

