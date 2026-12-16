# Cluster: 6
# AI: GEMINI
# Tesztesetek száma: 29

# Source: AOOTest-1837_Animation-Emphasis-Basic-Desaturate_Effect.html
Feature: Check OOXML(MS PowerPoint) support with feature Desaturate Basic Emphasis Animation Effect in AOO

Background:
Given I have an apache.org account to access the sample document

Scenario: Verify Desaturate Basic Emphasis Animation Effect compatibility between MS PowerPoint and AOO
Given I have downloaded the sample document FFCMS2007FFCSD_Animation_Desaturate0010.pptx from the svn repository
When I open the document in MS PowerPoint 2007
And I play the animation effect
Then the animation should appear as seen in the reference screenshot FFCMS2007FFCSD_Animation_Desaturate0010.png
When I open the same document in AOO Impress
Then the document should open successfully
When I play the animation in AOO Impress
Then it should display the same effect as it does in MS PowerPoint

# Source: AOOTest-1836_Animation-Emphasis-Basic-Darken_Effect.html
Feature: Check OOXML(MS PowerPoint) support with feature Darken Basic Emphasis Animation Effect in AOO

  Scenario: Verify Darken Basic Emphasis Animation Effect in AOO
    Given I have access to the sample document FFCMS2007FFCSD_Animation_Darken0010.pptx from the Apache SVN repository
    When I open the document in MS PowerPoint 2007
    And I play the presentation
    Then I observe the Darken animation effect
    When I open the document in AOO Impress
    Then it opens successfully
    When I play the presentation in AOO Impress
    Then it displays the same animation effect as in MS PowerPoint

# Source: AOOTest-318_CoreFunctionData_-Filter_-Advance_Filter.html
Feature: Core Function Data Filter Advance Filter

  Scenario: Verify advanced filtering for core function data
    Given the core function data management page is open
    When the user navigates to the advance filter section
    And the user leaves the filter fields empty
    And the user selects Manual importance
    And the user leaves Test Focus blank
    And the user leaves the Feature first available at which release field blank
    And the user leaves the Testsuite set field blank
    And the user sets requirements to None
    Then the system should display the filtered core function data results

# Source: AOOTest-1851_Animation-Emphasis-Basic-Lighten_Effect.html
Feature: OOXML MS PowerPoint Lighten Basic Emphasis Animation Effect support

Scenario: Check Lighten Basic Emphasis Animation Effect in AOO
Given I have an apache.org account
And I have downloaded the sample document FFCMS2007FFCSD_Animation_Lighten0010.pptx from svn
When I open the document in MS PowerPoint 2007
And I play the presentation
Then I observe the animation effect
When I open the document in AOO Impress
Then the document should open successfully
When I play the presentation in AOO Impress
Then the animation effect should be the same as in MS PowerPoint

# Source: AOOTest-1838_Animation-Emphasis-Basic-Pluse_Effect.html
Feature: Check OOXML(MS PowerPoint) support with feature Pluse Basic Emphasis Animation Effect in AOO

  Scenario: Verify Pulse Basic Emphasis Animation Effect in AOO
    Given the user has access to the sample document FFCMS2007FFCSD_Animation_FlashBulb0010.pptx from the Apache SVN repository
    When the document is opened in MS PowerPoint 2007 and played
    Then the animation effect should be observed
    And the document is opened in AOO successfully
    When the document is played in AOO Impress
    Then the animation effect displays the same as in MS PowerPoint

# Source: AOOTest-1819_Animation-Emphasis-Basic-Blast_Effect.html
Feature: Check OOXML(MS PowerPoint) support with feature Blast Basic Emphasis Animation Effect in AOO

Background:
Given I have an apache.org account to access the sample document

Scenario: Verify Blast Basic Emphasis Animation Effect compatibility between MS PowerPoint and AOO
Given I open the sample document FFCMS2007FFCSD_Animation_Blast0010.pptx from the SVN repository in MS PowerPoint 2007
When I play the presentation
Then I observe the Blast animation effect
And I open the same document in AOO Impress
Then it is opened successfully
When I play the presentation in AOO Impress
Then it displays the same animation effect as seen in MS PowerPoint

# Source: AOOTest-1820_Animation-Emphasis-Basic-Blink_Effect.html
Feature: Check OOXML(MS PowerPoint) support with feature Blink Basic Emphasis Animation Effect in AOO

  Background:
    Given I have an apache.org account to access the sample document

  Scenario: Verify Blink Basic Emphasis Animation Effect compatibility
    Given I have downloaded the sample document FFCMS2007FFCSD_Animation_Blink0010.pptx from the SVN repository
    When I open the document in MS PowerPoint 2007
    And I play the animation effect
    Then the animation effect is visible as per the reference documentation
    When I open the document in AOO Impress
    Then it is opened successfully
    And playing the animation via the main menu or F5 key displays the same effect in AOO Impress as in MS PowerPoint

# Source: AOOTest-1821_Animation-Emphasis-Basic-Complementary_Color_Effect.html
Feature: OOXML MS PowerPoint Complementary Color Basic Emphasis Animation Effect support

  Scenario: Check OOXML MS PowerPoint Complementary Color Basic Emphasis Animation Effect in AOO
    Given I have an Apache account to access the sample document repository
    And I have the sample document FFCMS2007FFCSD_Animation_ComplementaryColor0010.pptx from the SVN repository
    When I open the document in MS PowerPoint 2007 and play the animation
    Then I observe the Complementary Color Basic Emphasis animation effect
    And I open the document in AOO Impress
    Then the document opens successfully
    When I play the animation in AOO Impress
    Then it displays the same animation effect as in MS PowerPoint

# Source: AOOTest-1822_Animation-Emphasis-Basic-Fill_Color_Effect.html
Feature: Check OOXML(MS PowerPoint) support with feature Fill Color Basic Emphasis Animation Effect in AOO

  Scenario: Verify Fill Color Basic Emphasis Animation Effect consistency between MS PowerPoint and AOO Impress
    Given I have access to the sample document FFCMS2007FFCSD_Animation_ChangeFillColor0010.pptx from the Apache SVN repository
    When I open the document in MS PowerPoint 2007
    And I play the animation effect using the main menu or F5
    And I open the same document in AOO
    Then it should be opened successfully
    When I play the animation in AOO Impress using the main menu or F5
    Then the animation effect should be displayed the same as in MS PowerPoint

# Source: AOOTest-1823_Animation-Emphasis-Basic-Line_Color_Effect.html
Feature: Check OOXML support with feature Line Color Basic Emphasis Animation Effect in AOO

Background:
Given the user has access to the sample document FFCMS2007FFCSD_Animation_ChangeLineColor0020.pptx from the Apache SVN repository

Scenario: Verify Line Color Basic Emphasis Animation Effect in AOO
Given the document is opened in MS PowerPoint 2007
When the animation is played
Then the animation effect is observed as expected
When the document is opened in AOO Impress
Then the document opens successfully
When the animation is played in AOO Impress
Then the animation displays the same effect as in MS PowerPoint

# Source: AOOTest-1824_Animation-Emphasis-Basic-Contrasting_Color_Effect.html
Feature: OOXML MS PowerPoint support for Contrasting Color Basic Emphasis Animation Effect

Scenario: Verify Contrasting Color Basic Emphasis Animation Effect in AOO
Given I have an Apache account to access the test data
And I have the sample document FFCMS2007FFCSD_Animation_ContrastingColor0010.pptx from the SVN repository
When I open the document in MS PowerPoint 2007
And I play the presentation
Then I observe the animation effect as shown in the screenshot FFCMS2007FFCSD_Animation_ContrastingColor0010.png
When I open the document in AOO Impress
Then it should be opened successfully
When I play the presentation in AOO Impress
Then the animation effect should be displayed consistently with MS PowerPoint

# Source: AOOTest-1910_Animation-Emphasis-Basic-Black_Color_Teeter_Effect.html
Feature: Check OOXML(MS PowerPoint) support with feature Black Color Teeter Basic Emphasis Animation Effect in AOO

Background:
Given I have an apache.org account to access the test data repository

Scenario: Verify Black Color Teeter Basic Emphasis Animation Effect in AOO
Given I have access to the sample document FFCMS2007FFCSD_Animation_Teeter0010.pptx from the svn repository
When I open the document in AOO
Then it should be opened successfully
And playing the presentation by main menu or pressing F5 should display the same animation effect as in MS PowerPoint 2007

# Source: AOOTest-1817_Animation-Emphasis-Basic-Style_Empahsis_Effect.html
Feature: Check OOXML MS PowerPoint support with feature Style Emphasis Basic Emphasis Animation Effect in AOO

  Scenario: Verify Style Emphasis Basic Emphasis Animation Effect in AOO
    Given I have access to the sample document FFCMS2007FFCSD_Animation_70.pptx from the Apache SVN repository
    When I open the document in MS PowerPoint 2007 and play the animation
    Then I observe the animation effect as shown in the reference screenshot
    And I open the same document in AOO Impress
    Then the document opens successfully
    When I play the presentation in AOO Impress
    Then it displays the animation effect consistently with MS PowerPoint

# Source: AOOTest-1818_Animation-Emphasis-Basic-Wave_Effect.html
Feature: OOXML MS PowerPoint support for Basic Wave Emphasis Animation Effect

  Scenario: Verify Wave Basic Emphasis Animation Effect consistency between MS PowerPoint and AOO Impress
    Given I have an Apache account to access the sample document repository
    And I have downloaded the sample document FFCMS2007FFCSD_Animation_75.pptx from the SVN repository
    When I open the document in MS PowerPoint 2007
    And I play the animation effect using the main menu or F5 key
    Then I observe the Wave Basic Emphasis animation effect
    When I open the same document in AOO Impress
    Then it opens successfully
    When I play the animation effect in AOO Impress using the main menu or F5 key
    Then the animation effect displays the same as it does in MS PowerPoint

# Source: AOOTest-1802_Animation-Emphasis-Basic-Bold_Reveal_Effect.html
Feature: Animation Emphasis Basic Bold Reveal Effect support in AOO

  Scenario: Check OOXML MS PowerPoint support with feature Bold Reveal Basic Emphasis Animation Effect in AOO
    Given I have an apache.org account to access the sample document
    When I open the sample document FFCMS2007FFCSD_Animation_65.pptx from the SVN repository in MS PowerPoint 2007
    And I play the presentation and observe the animation effect
    And I open the same document in AOO Impress
    Then the document opens successfully
    And playing the presentation in AOO Impress displays the same animation effect as in MS PowerPoint

# Source: AOOTest-1785_Animation-Emphasis-Basic-Brush_Color_Effect.html
Feature: Check OOXML(MS PowerPoint) support with feature Brush Color Basic Emphasis Animation Effect in AOO

Scenario: Verify Brush Color Basic Emphasis Animation Effect in AOO
Given I have an apache.org account to access the test data repository
And I have retrieved the sample document FFCMS2007FFCSD_Animation_35.pptx from the SVN repository
When I open the document in MS PowerPoint 2007
And I play the animation effect
And I open the same document in AOO Impress
And I play the animation effect in AOO Impress
Then it can be opened successfully in AOO
And the animation effect displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1779_Animation-Emphasis-Basic-Change_Font_Style_Effect.html
Feature: Check OOXML(MS PowerPoint) support with feature Change Font Style Basic Emphasis Animation Effect in AOO

  Scenario: Verify Change Font Style Basic Emphasis Animation Effect for OOXML document
    Given I have an apache.org account to access the sample document
    And the sample document FFCMS2007FFCSD_Animation_25.pptx is downloaded from the SVN repository
    When I open the document in MS PowerPoint 2007
    And I play the animation effect
    Then I open the same document in AOO Impress
    And the document is opened successfully
    When I play the animation effect in AOO Impress
    Then the animation display should be identical to the one in MS PowerPoint

# Source: AOOTest-1839_Animation-Emphasis-Basic-Color_Pluse_Effect.html
Feature: AOOTest-1839 Animation Emphasis Basic Color Pulse Effect

Scenario: Check OOXML PowerPoint support with Color Pulse Basic Emphasis Animation Effect
Given I have an apache.org account to access the sample document
And I have downloaded the sample document FFCMS2007FFCSD_Animation_Flicker0010.pptx from the SVN repository
When I open the sample document in MS PowerPoint 2007
And I play the presentation using the main menu or F5 key
Then I observe the Color Pulse animation effect
When I open the same document in AOO Impress
Then it should be opened successfully
When I play the presentation in AOO Impress using the main menu or F5 key
Then it should display the same animation effect as seen in MS PowerPoint

# Source: AOOTest-1840_Animation-Emphasis-Basic-Fold_Effect.html
Feature: OOXML MS PowerPoint support for Fold Basic Emphasis Animation Effect

Scenario: Check OOXML support with feature Fold Basic Emphasis Animation Effect in AOO
  Given I have access to the apache.org SVN repository
  And I have downloaded the sample document FFCMS2007FFCSD_Animation_Fold0010.pptx
  When I open the document in MS PowerPoint 2007
  And I play the animation by pressing F5
  And I observe the expected animation effect
  And I open the document in AOO Impress
  Then it should be opened successfully
  When I play the animation in AOO Impress by pressing F5
  Then the animation effect should be the same as in MS PowerPoint

# Source: AOOTest-1784_Animation-Emphasis-Basic-Bold_Flash_Effect.html
Feature: OOXML MS PowerPoint support for Bold Flash Basic Emphasis Animation Effect

  Scenario: Verify Bold Flash Basic Emphasis Animation Effect in AOO
    Given I have an apache.org account to access the sample document
    And the sample document FFCMS2007FFCSD_Animation_30.pptx is located at svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis
    When I open the sample document in MS PowerPoint 2007
    And I play the presentation
    Then I observe the animation effect as shown in FFCMS2007FFCSD_Animation_30.png
    When I open the same document in AOO Impress
    Then it should open successfully
    When I play the presentation in AOO Impress using the main menu or F5
    Then the animation effect should be displayed the same as in MS PowerPoint

# Source: AOOTest-1778_Animation-Emphasis-Basic-Change_Font_Effect.html
Feature: OOXML MS PowerPoint support for Change Font Basic Emphasis Animation Effect

Scenario: Check OOXML MS PowerPoint support with feature Change Font Basic Emphasis Animation Effect in AOO
Given I have an apache.org account to access the test data
And I have the sample document FFCMS2007FFCSD_Animation_ 10.pptx from the repository
When I open the document in MS PowerPoint 2007
And I play the presentation by pressing F5 to observe the animation effect
And I open the same document in AOO Impress
Then the document should be opened successfully
And the animation effect should display the same in AOO Impress as in MS PowerPoint

# Source: AOOTest-1786_Animation-Emphasis-Basic-Underline_Effect.html
Feature: Check OOXML MS PowerPoint support with feature Underline Basic Emphasis Animation Effect in AOO

  Scenario: Verify Underline Basic Emphasis Animation Effect consistency between MS PowerPoint and AOO
    Given I have an apache.org account to access the sample document
    And the sample document FFCMS2007FFCSD_Animation_40.pptx is downloaded from the svn repository
    When I open the document in MS PowerPoint 2007
    And I play the presentation
    Then I observe the Underline Basic Emphasis Animation effect
    When I open the document in AOO
    Then it opens successfully
    When I play the presentation in AOO Impress
    Then the animation effect displays the same as in MS PowerPoint 2007

# Source: AOOTest-1787_Animation-Emphasis-Basic-Object_Color_Effect.html
Feature: Check OOXML(MS PowerPoint) support with feature Object Color Basic Emphasis Animation Effect in AOO

  Scenario: Verify Object Color Basic Emphasis Animation Effect consistency between MS PowerPoint and AOO Impress
    Given I have an apache.org account to access the test data
    And I have downloaded the sample document FFCMS2007FFCSD_Animation_45.pptx from svn
    When I open the document in MS PowerPoint 2007
    And I play the animation by pressing F5
    Then I observe the animation effect as shown in FFCMS2007FFCSD_Animation_45.png
    When I open the document in AOO
    Then it is opened successfully
    When I play the animation in AOO Impress by pressing F5
    Then the animation displays the same effect as in MS PowerPoint

# Source: AOOTest-1777_Animation-Emphasis-Basic-Font_Color_Effect.html
Feature: OOXML MS PowerPoint Font Color Basic Emphasis Animation Effect support in AOO

  Background:
    Given I have an apache.org account
    And I have access to the sample document FFCMS2007FFCSD_Animation_15.pptx from the SVN repository

  Scenario: Verify Font Color Basic Emphasis Animation Effect consistency between MS PowerPoint and AOO Impress
    Given the sample document is opened in MS PowerPoint 2007
    When I play the presentation in MS PowerPoint 2007
    Then the Font Color Basic Emphasis animation effect should be visible as shown in FFCMS2007FFCSD_Animation_15.png
    And the document is opened successfully in AOO Impress
    When I play the presentation in AOO Impress
    Then the animation effect should be displayed consistently between MS PowerPoint and AOO Impress

# Source: AOOTest-1771_Animation-Emphasis-Basic-Change_Font_Size_Effect.html
Feature: Animation Emphasis Basic Change Font Size Effect

  Scenario: Check OOXML(MS PowerPoint) support with feature Change Font Size Basic Emphasis Animation Effect in AOO
    Given the user has access to the sample document FFCMS2007FFCSD_Animation_20.pptx from the Apache SVN repository
    When the user opens the sample document in MS PowerPoint 2007
    And plays the presentation to observe the animation effect
    And opens the same document in AOO Impress
    And plays the presentation in AOO Impress
    Then the animation effect displayed in AOO Impress matches the animation effect in MS PowerPoint 2007

# Source: AOOTest-1789_Animation-Emphasis-Basic-Grow_with_Color_Effect.html
Feature: Check OOXML support with Grow with Color Basic Emphasis Animation Effect

  Scenario: Verify Grow with Color animation effect compatibility between MS PowerPoint and AOO Impress
    Given I have access to the sample document FFCMS2007FFCSD_Animation_55.pptx from the Apache SVN repository
    When I open the document in MS PowerPoint 2007
    And I play the animation effect
    Then I observe the animation behavior in MS PowerPoint
    When I open the document in AOO Impress
    Then it opens successfully
    When I play the animation in AOO Impress
    Then it displays the same animation effect as MS PowerPoint

# Source: AOOTest-178_PureText-Bold,Italic.html
Feature: Check OOXML MS PowerPoint support with Grow with Color Basic Emphasis Animation Effect

Scenario: Verify Grow with Color Basic Emphasis Animation Effect in AOO
Given I have an apache.org account to access the sample document
And I have the sample document FFCMS2007FFCSD_Animation_55.pptx from the subversion repository
When I open the document in MS PowerPoint 2007 and play the animation
Then I see the expected Grow with Color Basic Emphasis Animation Effect
And I open the document in AOO
Then it is opened successfully
When I play the document in AOO Impress
Then the animation display matches the behavior in MS PowerPoint

# Source: AOOTest-1790_Animation-Emphasis-Basic-Shimmer_Effect.html
Feature: OOXML MS PowerPoint support for Shimmer Basic Emphasis Animation Effect

Background:
Given I have an apache.org account to access the sample document repository

Scenario: Verify Shimmer Basic Emphasis Animation Effect in AOO Impress
Given I download the sample document FFCMS2007FFCSD_Animation_60.pptx from the SVN repository
When I open the document in MS PowerPoint 2007
And I play the animation by pressing F5
And I observe the Shimmer animation effect as shown in FFCMS2007FFCSD_Animation_60.png
And I open the same document in AOO Impress
And I play the animation by pressing F5 in AOO Impress
Then the animation effect in AOO Impress should be identical to the animation in MS PowerPoint 2007

# Source: AOOTest-1788_Animation-Emphasis-Basic-Color_Wave_Effect.html
Feature: OOXML MS PowerPoint support for Color Wave Basic Emphasis Animation Effect

Scenario: Check Color Wave Basic Emphasis Animation Effect in AOO
Given I have an apache.org account
And I have accessed the sample document FFCMS2007FFCSD_Animation_ 50.pptx from the SVN repository
When I open the document in MS PowerPoint 2007
And I play the presentation
Then I observe the animation effect as shown in FFCMS2007FFCSD_Animation_ 50.png
When I open the document in AOO
Then it is opened successfully
When I play the presentation in AOO Impress
Then the animation effect is identical to the one in MS PowerPoint

