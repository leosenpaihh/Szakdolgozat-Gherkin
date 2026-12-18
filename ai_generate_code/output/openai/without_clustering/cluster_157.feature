# Cluster: 157
# AI: OPENAI
# Tesztesetek száma: 10

# Source: AOOTest-1878_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Quarter_Spin_Amount_Effect.html
Feature: Check OOXML (MS PowerPoint) support for Spin CounterClockwise Direction Quarter Spin Amount Basic Emphasis Animation Effect

  Background:
    Given I have an apache.org account to access the sample document

  Scenario: Validate Spin CounterClockwise Animation Effect in AOO
    Given I open the sample document "FFCMS2007FFCSD_Animation_Spin0060.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    When I play the presentation by main menu or press F5
    Then I should see the animation effect as expected

    Given I open the same document in AOO
    Then it can be opened successfully

    When I play it by main menu or press F5
    Then it displays the same animation effect as in MS PowerPoint

# Source: AOOTest-1882_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Effect.html
Feature: Check OOXML MS PowerPoint support for Spin CounterClockwise Direction Basic Emphasis Animation Effect

  Background:
    Given the user has an apache.org account to access the sample document

  Scenario: Verify animation effect in MS PowerPoint and AOO Impress
    When the user opens the sample document "FFCMS2007FFCSD_Animation_Spin0100.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    And plays it using the main menu or by pressing F5
    Then the animation effect should be visible
    When the user opens the same document in AOO
    Then it can be opened successfully
    When the user plays it using the main menu or by pressing F5
    Then the animation effect should display the same in both MS PowerPoint and AOO Impress

# Source: AOOTest-1877_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Effect.html
Feature: Check OOXML (MS PowerPoint) support with Spin Clockwise Basic Emphasis Animation Effect in AOO

Background: 
  Given the user has an apache.org account to access the sample document

Scenario: Validate Spin Clockwise Direction Basic Emphasis Animation Effect
  Given the user opens the sample document FFCMS2007FFCSD_Animation_Spin0050.pptx from svn at "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
  When the user plays the presentation by selecting the main menu or pressing F5
  Then the user should see the animation effect as expected
  When the user opens the same document in AOO
  Then it should be opened successfully
  When the user plays the presentation in AOO by selecting the main menu or pressing F5
  Then it should display the same animation effect as in MS PowerPoint

# Source: AOOTest-1876_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Two_Spins_Amout_Effect.html
Feature: Check OOXML (MS PowerPoint) support for Basic Emphasis Animation Effect

  Background:
    Given I have an apache.org account
    And I have the sample document FFCMS2007FFCSD_Animation_Spin0040.pptx from svn

  Scenario: Verify Basic Emphasis Animation Effect
    When I open the sample document in MS PowerPoint 2007
    And I play the animation effect
    Then I should see the animation effect as expected

    When I open the same document in AOO
    Then it should be opened successfully

    When I play the animation effect in AOO
    Then the animation effect should display the same as in MS PowerPoint

# Source: AOOTest-1852_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Quarter_Spin_Amount_Effect.html
Feature: Check OOXML (MS PowerPoint) support with Spin Clockwise Direction Quarter Spin Amount Basic Emphasis Animation Effect in AOO

Background: 
  Given I have an apache.org account to access sample documents

Scenario: Verify animation effect in AOO
  Given I open the sample document "FFCMS2007FFCSD_Animation_Spin0010.pptx" from svn at "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
  When I play the presentation by main menu or press F5
  Then I should see the animation effect as expected

Scenario: Open document in AOO
  Given I have opened the document "FFCMS2007FFCSD_Animation_Spin0010.pptx" in AOO
  Then it should open successfully
  
Scenario: Verify animation playback in AOO
  Given I have opened the document in AOO
  When I play it by main menu or press F5
  Then it should display the same animation effect as in MS PowerPoint

# Source: AOOTest-1875_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Full_Spin_Amount_Effect.html
Feature: Check OOXML (MS PowerPoint) support with Spin Clockwise Direction Full Spin Amount Basic Emphasis Animation Effect in AOO

Background: 
  Given I have an apache.org account to access the sample document

Scenario: Validate Spin Clockwise Animation in AOO
  Given I open the sample document "FFCMS2007FFCSD_Animation_Spin0030.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
  When I play the document using the main menu or by pressing F5
  Then I should see the animation effect as expected
  
Scenario: Open the document in AOO
  When I open the document "FFCMS2007FFCSD_Animation_Spin0030.pptx" in AOO
  Then it should open successfully

Scenario: Play the animation in AOO
  When I play the document in AOO using the main menu or by pressing F5
  Then the animation should display the same as in MS PowerPoint

# Source: AOOTest-1853_Animation-Emphasis-Basic-Spin_Clockwise_Direction_Half_Spin_Amount_Effect.html
Feature: Check OOXML(MS PowerPoint) support with Spin Clockwise Direction Half Spin Amount Basic Emphasis Animation Effect in AOO

Background:
  Given I have an apache.org account to access the sample document

Scenario: Verify animation effect in AOO and MS PowerPoint
  When I open the sample document "FFCMS2007FFCSD_Animation_Spin0020.pptx" in MS PowerPoint 2007
  And I play the presentation using the main menu or by pressing F5
  Then I should see the animation effect as expected
  
  When I open the same document in AOO
  Then it can be opened successfully

  When I play the presentation in AOO using the main menu or by pressing F5
  Then the animation should display the same as in MS PowerPoint

# Source: AOOTest-1879_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Half_Spin_Amount_Effect.html
Feature: OOXML Support for Basic Emphasis Animation Effect in AOO

  Background:
    Given I have an apache.org account to access sample documents

  Scenario: Check Spin CounterClockwise Direction Half Spin Amount Basic Emphasis Animation Effect in AOO
    When I open the sample document "FFCMS2007FFCSD_Animation_Spin0070.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    And I play the presentation using the main menu or by pressing F5
    Then I should see the animation effect
    When I open the same document in AOO
    Then it can be opened successfully
    When I play the presentation using the main menu or by pressing F5 in AOO
    Then it should display the same animation effect as in MS PowerPoint

# Source: AOOTest-1880_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Full_Spin_Amount_Effect.html
Feature: Check OOXML support with Spin CounterClockwise Direction Full Spin Amount Basic Emphasis Animation Effect in AOO

Background:
  Given I have an apache.org account to access the sample document

Scenario: Verify animation effect in MS PowerPoint and AOO
  When I open the sample document "FFCMS2007FFCSD_Animation_Spin0080.pptx" in MS PowerPoint 2007
  And I play it by main menu or press F5
  Then I should see the animation effect
  When I open the same document in AOO
  Then it should be opened successfully
  When I play it by main menu or press F5 in AOO
  Then it should display the same animation effect as in MS PowerPoint

# Source: AOOTest-1881_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Two_Spins_Amount_Effect.html
Feature: Check OOXML support for Spin CounterClockwise Direction Two Spins Amount Basic Emphasis Animation Effect in AOO

  Background:
    Given the user has an apache.org account
    And the sample document "FFCMS2007FFCSD_Animation_Spin0090.pptx" is available at "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis"

  Scenario: Verify Spin CounterClockwise Animation in AOO
    When the user opens the sample document in MS PowerPoint 2007
    And the user plays the animation using the main menu
    Then the user should see the animation effect
    When the user opens the same document in AOO
    Then it can be opened successfully
    When the user plays the animation using the main menu in AOO
    Then it displays the same animation effect as in MS PowerPoint

