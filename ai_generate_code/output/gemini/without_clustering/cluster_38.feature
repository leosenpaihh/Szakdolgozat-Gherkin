# Cluster: 38
# AI: GEMINI
# Tesztesetek száma: 7

# Source: AOOTest-1954_Animation-Extrance-Checkerboard_Down_Direction_Effect.html
Feature: Check OOXML support for Checkerboard Down Direction Entrance Animation Effect

  Scenario: Verify Checkerboard Down Direction Entrance Animation Effect in AOO
    Given I have access to the sample document FFCMS2007FFCSD_Animation_Checkerboard0020.pptx from the Apache SVN repository
    When I open the document in MS PowerPoint 2007
    And I play the presentation
    Then I observe the Checkerboard Down Direction entrance animation effect
    And I open the same document in AOO Impress
    And the document opens successfully
    When I play the presentation in AOO Impress
    Then the animation effect displayed is the same as in MS PowerPoint 2007

# Source: AOOTest-1936_Animation-Extrance-Float_in_Float_Up_Direction_Effect.html
Feature: OOXML MS PowerPoint support for Float in Float Up Direction entrance animation

  Scenario: Check OOXML support with Float in Float Up Direction entrance animation effect
    Given I have an Apache account to access the sample documents
    And the sample document FFCMS2007FFCSD_Animation_Ascend0010.pptx is downloaded from the SVN repository
    When I open the document in MS PowerPoint 2007 and play the animation
    And I open the same document in AOO Impress
    And I play the animation in AOO Impress
    Then the animation effect in AOO Impress should match the effect displayed in MS PowerPoint

# Source: AOOTest-1980_Animation-Extrance-Float_In_Float_Down_Direction_Effect.html
Feature: OOXML PowerPoint support for Float In Float Down entrance animation

  Scenario: Check OOXML support with Float In Float Down entrance animation effect
    Given I have access to the sample document FFCMS2007FFCSD_Animation_Descend0010.pptx from the Apache SVN repository
    When I open the document in MS PowerPoint 2007 and play the animation
    Then the animation effect should be visible
    And I open the document in AOO Impress
    And the document should open successfully
    When I play the animation in AOO Impress using the main menu or F5 key
    Then the animation effect should display the same as in MS PowerPoint

# Source: AOOTest-1977_Animation-Extrance-Crawl_From_Top_Direction_Effect.html
Feature: OOXML MS PowerPoint support for Crawl From Top Direction Entrance Animation Effect

Background:
Given I have an apache.org account to access the test data repository

Scenario: Verify Crawl From Top Direction Entrance Animation Effect in AOO
Given the sample document FFFCMS2007FFCSD_Animation_Crawl0040.pptx is downloaded from the svn repository
When I open the document in MS PowerPoint 2007
And I play the presentation
Then the Crawl From Top Direction Entrance animation effect should be visible
When I open the document in AOO Impress
Then the document should be opened successfully
When I play the presentation in AOO Impress
Then the animation effect should be displayed consistently with MS PowerPoint

# Source: AOOTest-1937_Animation-Extrance-Blinds_Horizontal_Direction_Effect.html
Feature: Check OOXML(MS PowerPoint) support with feature Blinds Horizontal Direction Effect Extrance Animation Effect in AOO

Scenario: Verify Blinds Horizontal Direction animation effect in AOO
Given I have an Apache account to access the test data repository
And I have the sample document FFCMS2007FFCSD_Animation_Blinds0010.pptx from the svn repository
When I open the document in AOO Impress
Then it should open successfully
When I play the presentation by pressing F5
Then the animation effect should be displayed the same as in MS PowerPoint 2007

# Source: AOOTest-1974_Animation-Extrance-Crawl_From_Bottom_Direction_Effect.html
Feature: OOXML MS PowerPoint Crawl From Bottom Entrance Animation Support

  Background:
    Given I have access to the sample document FFCMS2007FFCSD_Animation_Crawl0010.pptx from the Apache OpenOffice test repository

  Scenario: Verify Crawl From Bottom entrance animation effect consistency
    Given I open the sample document FFCMS2007FFCSD_Animation_Crawl0010.pptx in MS PowerPoint 2007
    When I play the presentation in MS PowerPoint 2007
    Then I observe the Crawl From Bottom animation effect
    And I open the same document in Apache OpenOffice Impress
    And the document opens successfully
    When I play the presentation in Apache OpenOffice Impress
    Then the animation effect displays the same as in MS PowerPoint 2007

# Source: AOOTest-1938_Animation-Extrance-Blinds_Vertical_Direction_Effect.html
Feature: Check OOXML(MS PowerPoint) support with feature Blinds Vertical Direction Effect Extrance Animation Effect in AOO

  Scenario: Verify Blinds Vertical Direction Entrance Animation Effect in AOO
    Given I have an apache.org account
    And I have the sample document FFCMS2007FFCSD_Animation_Blinds0020.pptx from the svn repository
    When I open the document in MS PowerPoint 2007
    And I play the animation effect
    Then I observe the expected animation effect
    When I open the document in AOO Impress
    Then it is opened successfully
    And playing it via main menu or F5 displays the same animation effect as in MS PowerPoint

