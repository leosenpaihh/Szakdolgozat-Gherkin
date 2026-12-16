# Cluster: 38
# AI: OPENAI
# Tesztesetek száma: 7

# Source: AOOTest-1954_Animation-Extrance-Checkerboard_Down_Direction_Effect.html
Feature: Checkerboard Down Direction Effect Animation Support in AOO

  Background:
    Given the user has an apache.org account
    And the sample document "FFCMS2007FFCSD_Animation_Checkerboard0020.pptx" is available from SVN

  Scenario: Verify Checkerboard Down Direction Effect in MS PowerPoint and AOO
    When the user opens the sample document in MS PowerPoint 2007
    And the user plays the presentation using the main menu
    Then the user should see the Checkerboard Down Direction Effect animation
    When the user opens the same document in AOO
    Then it should open successfully
    When the user plays the presentation in AOO
    Then the animation effect should display the same as in MS PowerPoint

# Source: AOOTest-1936_Animation-Extrance-Float_in_Float_Up_Direction_Effect.html
Feature: Check OOXML support for Float in Float Up Direction Effect Extrance Animation

Background: 
    Given I have an apache.org account 
    And I have access to the sample document 

Scenario: Verify Float in Float Up Direction Effect Extrance Animation in AOO
    Given I open the sample document "FFCMS2007FFCSD_Animation_Ascend0010.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    When I play the presentation using the main menu or by pressing F5
    Then I should see the animation effect as expected

Scenario: Open and play in AOO
    Given I open the sample document "FFCMS2007FFCSD_Animation_Ascend0010.pptx" in AOO
    Then it can be opened successfully
    When I play it using the main menu or by pressing F5
    Then it should display the same animation effect as in MS PowerPoint

# Source: AOOTest-1980_Animation-Extrance-Float_In_Float_Down_Direction_Effect.html
Feature: Check OOXML (MS PowerPoint) support with Float In Float Down Direction Effect Animation

  Background:
    Given I have an apache.org account
    And I have access to the sample document FFCMS2007FFCSD_Animation_Descend0010.pptx from the SVN repository

  Scenario: Validate Float In Float Down Direction Effect Animation in AOO
    When I open the sample document in MS PowerPoint 2007
    And I play the presentation by main menu or press F5
    Then I should see the Float In Float Down Direction Effect animation

    When I open the same document in AOO
    Then it should open successfully

    When I play the presentation by main menu or press F5 in AOO
    Then the animation effect should display the same as in MS PowerPoint

# Source: AOOTest-1977_Animation-Extrance-Crawl_From_Top_Direction_Effect.html
Feature: Check OOXML (MS PowerPoint) support with Crawl From Top Direction Effect Extrance Animation Effect in AOO

Background: 
  Given I have an apache.org account to access the sample document

Scenario: Verify Crawl From Top Direction Effect in AOO
  Given I open the sample document FFFCMS2007FFCSD_Animation_Crawl0040.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
  When I play the presentation by main menu or press F5
  Then I should see the animation effect as expected
  
  Given I open the same document in AOO
  Then it can be opened successfully
  
  When I play it by main menu or press F5 in AOO
  Then it displays the same animation effect as in MS PowerPoint

# Source: AOOTest-1937_Animation-Extrance-Blinds_Horizontal_Direction_Effect.html
Feature: Check OOXML Support for Blinds Horizontal Direction Effect Extrance Animation

Background:
  Given I have an apache.org account to access the sample document

Scenario: Validate animation effect in AOO
  Given I open the sample document FFCMS2007FFCSD_Animation_Blinds0010.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
  When I play the presentation by main menu or press F5
  Then I should see the animation effect

Scenario: Open presentation in AOO
  Given I have opened the presentation in AOO
  Then it can be opened successfully

Scenario: Play presentation in AOO
  Given I have opened the presentation in AOO
  When I play it by main menu or press F5
  Then it displays the same animation effect as in MS PowerPoint

# Source: AOOTest-1974_Animation-Extrance-Crawl_From_Bottom_Direction_Effect.html
Feature: Check OOXML(MS PowerPoint) support with Crawl From Bottom Direction Effect Extrance Animation Effect in AOO

Background:
  Given I have an apache.org account to get the sample document

Scenario: Open and play the sample document in MS PowerPoint and AOO
  Given I open the sample document FFCMS2007FFCSD_Animation_Crawl0010.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
  When I play it by main menu or press F5
  Then I see the animation effect in MS PowerPoint

  Given I open it in AOO
  Then it can be opened successfully

  When I play it by main menu or press F5
  Then it displays the same animation effect between MS PowerPoint and AOO Impress

# Source: AOOTest-1938_Animation-Extrance-Blinds_Vertical_Direction_Effect.html
Feature: Check OOXML support for Blinds Vertical Direction Effect Extrance Animation

  Background:
    Given the user has an apache.org account to access the sample document

  Scenario: Verify Blinds Vertical Direction Effect Extrance Animation in AOO
    When the user opens the sample document "FFCMS2007FFCSD_Animation_Blinds0020.pptx" from the SVN repository
    And the user plays the presentation in MS PowerPoint 2007
    Then the user should see the animation effect as expected
    When the user opens the same document in AOO
    Then it can be opened successfully
    When the user plays the presentation in AOO
    Then it displays the same animation effect as in MS PowerPoint

