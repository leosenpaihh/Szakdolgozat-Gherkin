# Cluster: 89
# AI: GEMINI
# Tesztesetek száma: 34

# Source: AOOTest-1933_Animation-Extrance-Random_Effect.html
Feature: Check OOXML MS PowerPoint support with feature Random Entrance Animation Effect in AOO

  Scenario: Verify Random Entrance Animation Effect in AOO Impress
    Given I have access to the sample document FFCMS2007FFCSD_Animation_90.pptx from the Apache SVN repository
    When I open the document in MS PowerPoint 2007
    And I play the presentation
    Then the animation effect should be observed
    When I open the document in AOO Impress
    Then it should be opened successfully
    When I play the presentation in AOO Impress
    Then the animation effect should display the same as in MS PowerPoint 2007

# Source: AOOTest-1935_Animation-Extrance-Appear_Effect.html
Feature: Check OOXML(MS PowerPoint) support with feature Appear Effect Entrance Animation Effect in AOO

  Scenario: Verify Appear Entrance Animation Effect consistency between MS PowerPoint and AOO Impress
    Given I have an apache.org account to access sample documents
    And the sample document FFCMS2007FFCSD_Animation_Appear0010.pptx is downloaded from the svn repository
    When I open the document in MS PowerPoint 2007
    And I play the presentation by pressing F5
    Then I observe the animation effect
    When I open the document in AOO Impress
    Then it is opened successfully
    And playing the presentation by pressing F5 displays the same animation effect as in MS PowerPoint

# Source: AOOTest-1952_Animation-Extrance-Center_Revolve_Effect.html
Feature: OOXML MS PowerPoint support for Center Revolve Entrance Animation Effect

Scenario: Verify Center Revolve Entrance Animation Effect in AOO
Given I have an Apache account to access the sample document
And I have the sample document FFCMS2007FFCSD_Animation_CenterRevolve0010.pptx from the SVN repository
When I open the document in MS PowerPoint 2007
And I play the presentation
Then the Center Revolve entrance animation effect is displayed
When I open the same document in AOO Impress
Then the document opens successfully
When I play the presentation in AOO Impress
Then the displayed animation effect matches the one in MS PowerPoint

# Source: AOOTest-1939_Animation-Extrance-Boomerang_Effect.html
Feature: Check OOXML(MS PowerPoint) support with feature Boomerang Entrance Animation Effect in AOO

  Scenario: Verify Boomerang Entrance Animation Effect compatibility between MS PowerPoint and AOO
    Given I have access to the sample document FFCMS2007FFCSD_Animation_Boomerang0010.pptx from the Apache SVN repository
    When I open the sample document in MS PowerPoint 2007
    And I play the animation effect
    Then the Boomerang entrance animation should be visible
    When I open the sample document in AOO Impress
    Then it should be opened successfully
    When I play the animation by main menu or pressing F5 in AOO Impress
    Then the animation effect should be the same as in MS PowerPoint

# Source: AOOTest-1940_Animation-Extrance-Bounce_Effect.html
Feature: OOXML MS PowerPoint Bounce Entrance Animation Effect Support

Background:
Given I have an Apache OpenOffice account
And I have access to the SVN repository at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis

Scenario: Check OOXML MS PowerPoint Bounce Entrance Animation Effect in AOO
Given I download the sample document FFCMS2007FFCSD_Animation_Bounce0010.pptx
When I open the document in MS PowerPoint 2007
And I play the animation effect
And I open the same document in AOO Impress
And I play the animation by pressing F5
Then AOO Impress should open the document successfully
And the animation effect should be displayed consistently with MS PowerPoint 2007

# Source: AOOTest-1941_Animation-Extrance-Shape_In_Direction_Box_Shape_Effect.html
Feature: Animation Entrance Shape In Direction Box Shape Effect Support

  Scenario: Check OOXML MS PowerPoint support with feature Shape In Direction Box Shape Effect Entrance Animation Effect in AOO
    Given I have an apache.org account to access the sample document
    When I open the sample document FFCMS2007FFCSD_Animation_Box0010.pptx from svn in MS PowerPoint 2007
    And I play the animation effect
    Then I open the same document in AOO Impress
    And the document opens successfully
    When I play the presentation in AOO Impress
    Then it displays the same animation effect as in MS PowerPoint

# Source: AOOTest-1951_Animation-Extrance-Shape_Out_Direction_Box_Shape_Effect.html
Feature: Animation Entrance Shape Out Direction Box Shape Effect Support

  Scenario: Check OOXML(MS PowerPoint) support with feature Shape Out Direction Box Shape Effect Entrance Animation Effect in AOO
    Given I have access to the sample document FFCMS2007FFCSD_Animation_Box0020.pptx from the Apache SVN repository
    When I open the document in MS PowerPoint 2007
    And I play the animation by pressing F5
    Then I observe the animation effect as shown in FFCMS2007FFCSD_Animation_Box0020.avi
    When I open the document in AOO Impress
    Then it opens successfully
    When I play the animation in AOO Impress by pressing F5
    Then the animation effect displays the same as in MS PowerPoint

# Source: AOOTest-1953_Animation-Extrance-Checkerboard_Across_Direction_Effect.html
Feature: Checkerboard Across Direction Entrance Animation Effect in AOO

  Scenario: Check OOXML(MS PowerPoint) support with feature Checkerboard Across Direction Effect Entrance Animation Effect in AOO
    Given I have access to the sample document FFCMS2007FFCSD_Animation_Checkerboard0010.pptx from the Apache SVN repository
    When I open the document in AOO
    Then it should be opened successfully
    And playing the document in AOO Impress displays the same animation effect as seen in MS PowerPoint 2007

# Source: AOOTest-1992_Animation-Extrance-_Expand_Effect.html
Feature: OOXML MS PowerPoint support for Expand Entrance Animation Effect

  Scenario: Verify Expand Entrance Animation Effect in AOO
    Given I have an Apache OpenOffice account
    And I have downloaded the sample document FFCMS2007FFCSD_Animation_Expand0010.pptx from the SVN repository
    When I open the document in AOO
    Then the document should open successfully
    And playing the presentation should display the same Expand animation effect as in MS PowerPoint 2007

# Source: AOOTest-1958_Animation-Extrance-Shape_In_Direction_Circle_Shape_Effect.html
Feature: OOXML MS PowerPoint support for Shape In Direction Circle Shape Entrance Animation Effect

  Scenario: Check OOXML support with feature Shape In Direction Circle Shape Entrance Animation Effect in AOO
    Given I have access to the sample document FFCMS2007FFCSD_Animation_Circle0010.pptx from the svn repository
    When I open the document in MS PowerPoint 2007 and play the animation
    And I open the document in AOO Impress
    Then the document should be opened successfully
    And playing the animation in AOO Impress should display the same effect as in MS PowerPoint

# Source: AOOTest-2004_Animation-Extrance-Fly_In_From_Bottom-Right_Effect.html
Feature: Check OOXML(MS PowerPoint) support with feature Fly In From Bottom-Right Effect Entrance Animation Effect in AOO

  Background:
    Given I have access to the sample document FFCMS2007FFCSD_Animation_Fly0060.pptx from the Apache SVN repository

  Scenario: Verify Fly In From Bottom-Right animation effect consistency
    Given I open the sample document in MS PowerPoint 2007
    When I play the presentation in MS PowerPoint 2007
    Then I observe the Fly In From Bottom-Right animation effect
    And I open the same document in AOO Impress
    But the document opens successfully
    When I play the presentation in AOO Impress
    Then it displays the same animation effect as seen in MS PowerPoint 2007

# Source: AOOTest-2003_Animation-Extrance-Fly_In_From_Bottom-Left_Effect.html
Feature: Check OOXML(MS PowerPoint) support with feature Fly In From Bottom-Left Effect Entrance Animation Effect in AOO

  Background:
    Given I have an apache.org account
    And I have access to the sample document FFCMS2007FFCSD_Animation_Fly0050.pptx from svn

  Scenario: Verify Fly In From Bottom-Left Entrance Animation Effect compatibility
    Given I open the sample document FFCMS2007FFCSD_Animation_Fly0050.pptx in MS PowerPoint 2007
    When I play the presentation in MS PowerPoint 2007
    Then I observe the Fly In From Bottom-Left animation effect
    And I open the document in AOO
    Then it opens successfully
    When I play the presentation in AOO Impress
    Then the animation effect displays the same as in MS PowerPoint

# Source: AOOTest-2002_Animation-Extrance-Fly_In_From_Top_Effect.html
Feature: OOXML MS PowerPoint support for Fly In From Top Entrance Animation Effect

  Background:
    Given I have an apache.org account to access the test data repository

  Scenario: Check AOO support for Fly In From Top Entrance Animation Effect
    Given I have the sample document FFCMS2007FFCSD_Animation_Fly0040.pptx from the svn repository
    When I open the document in MS PowerPoint 2007
    And I play the animation
    Then I observe the Fly In From Top effect
    When I open the document in AOO Impress
    Then it is opened successfully
    And playing the animation in AOO Impress displays the same effect as in MS PowerPoint

# Source: AOOTest-2001_Animation-Extrance-Fly_In_From_Right_Effect.html
Feature: OOXML MS PowerPoint support for Fly In From Right Entrance Animation Effect

  Background:
    Given I have an apache.org account to access the test data
    And I have the sample document FFCMS2007FFCSD_Animation_Fly0030.pptx

  Scenario: Verify Fly In From Right Entrance Animation Effect compatibility between MS PowerPoint and AOO Impress
    Given I open the sample document in MS PowerPoint 2007
    When I play the presentation
    Then I observe the Fly In From Right animation effect as shown in the reference video
    And I open the document in AOO Impress
    And the document is opened successfully
    When I play the presentation in AOO Impress
    Then it displays the same animation effect as in MS PowerPoint

# Source: AOOTest-2000_Animation-Extrance-Fly_In_From_Left_Effect.html
Feature: Check OOXML(MS PowerPoint) support with feature Fly In From Left Effect Extrance Animation Effect in AOO

  Background:
    Given I have an apache.org account to access the sample document

  Scenario: Verify Fly In From Left Entrance Animation Effect compatibility
    Given I have downloaded the sample document FFCMS2007FFCSD_Animation_Fly0020.pptx from svn
    When I open the document in MS PowerPoint 2007
    And I play the animation effect
    Then I observe the animation behavior
    When I open the same document in AOO Impress
    Then it should be opened successfully
    When I play the animation by main menu or F5 in AOO Impress
    Then it displays the same animation effect as MS PowerPoint

# Source: AOOTest-1999_Animation-Extrance-Fly_In_From_Bottom_Effect.html
Feature: OOXML MS PowerPoint support for Fly In From Bottom Entrance Animation Effect

  Scenario: Check OOXML MS PowerPoint support with Fly In From Bottom Entrance Animation Effect in AOO
    Given I have an apache.org account to access the test data
    And I have the sample document FFCMS2007FFCSD_Animation_Fly0010.pptx from the SVN repository
    When I open the document in AOO
    Then it should be opened successfully
    And playing the animation by pressing F5 should display the same effect as seen in MS PowerPoint 2007

# Source: AOOTest-1998_Animation-Extrance-Float_Effect.html
Feature: Check OOXML MS PowerPoint support with feature Float Effect Entrance Animation Effect in AOO

  Scenario: Verify Float Entrance Animation Effect in AOO
    Given I have access to the sample document FFCMS2007FFCSD_Animation_Float0010.pptx from the Apache SVN repository
    When I open the document in MS PowerPoint 2007 and play the animation
    And I open the document in AOO Impress
    Then it should open successfully
    And playing the animation in AOO Impress should display the same effect as in MS PowerPoint

# Source: AOOTest-1957_Animation-Extrance-Shape_Out_Direction_Circle_Shape_Effect.html
Feature: OOXML MS PowerPoint Shape Out Direction Circle Shape Effect Entrance Animation Support

  Scenario: Check support for Shape Out Direction Circle Shape Effect in AOO
    Given I have access to the sample document FFCMS2007FFCSD_Animation_Circle0020.pptx from the Apache SVN repository
    When I open the document in MS PowerPoint 2007 and play the animation
    And I open the document in AOO Impress
    Then the document should open successfully
    And playing the animation in AOO Impress should display the same effect as in MS PowerPoint

# Source: AOOTest-1996_Animation-Extrance-Flash_Once_Effect.html
Feature: AOOTest-1996 Animation Entrance Flash Once Effect

Background:
Given I have an apache.org account to access the test data

Scenario: Check OOXML MS PowerPoint support with feature Flash Once Effect Entrance Animation Effect in AOO
Given the sample document FFCMS2007FFCSD_Animation_FlashOnce0010.pptx is located at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis
And I open the document in MS PowerPoint 2007
When I play the presentation
Then I observe the Flash Once animation effect
And I open the same document in AOO Impress
And the document opens successfully
When I play the presentation in AOO Impress
Then the animation effect displays the same as in MS PowerPoint 2007

# Source: AOOTest-1995_Animation-Extrance-Zoom_Effect.html
Feature: Check OOXML(MS PowerPoint) support with feature Zoom Effect Extrance Animation Effect in AOO

Background:
Given I have an apache.org account to access the sample document

Scenario: Verify Zoom Effect Entrance Animation in AOO
Given I have downloaded the sample document FFCMS2007FFCSD_Animation_FadedZoom0010.pptx from the svn repository
When I open the document in AOO
Then it should be opened successfully
And I play the presentation by pressing F5
Then the animation effect should display the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1994_Animation-Extrance-Swivel_Effect.html
Feature: OOXML MS PowerPoint support for Swivel Entrance Animation Effect

Background:
Given I have an apache.org account to access the sample document

Scenario: Check OOXML MS PowerPoint support with Swivel Entrance Animation Effect in AOO
Given I have downloaded the sample document FFCMS2007FFCSD_Animation_FadedSwivel0010.pptx from the svn repository
When I open the document in MS PowerPoint 2007
And I play the animation effect
And I open the document in AOO Impress
And I play the presentation by selecting the main menu or pressing F5
Then the animation effect displayed in AOO Impress should be the same as in MS PowerPoint 2007

# Source: AOOTest-1993_Animation-Extrance-Fade_Effect.html
Feature: OOXML MS PowerPoint support for Fade Entrance Animation Effect

  Background:
    Given I have an apache.org account to access the sample document repository

  Scenario: Check OOXML MS PowerPoint support with Fade Entrance Animation Effect
    Given the sample document FFCMS2007FFCSD_Animation_Fade0010.pptx is downloaded from the SVN repository
    When I open the document in AOO
    Then it should be opened successfully
    And playing the presentation in AOO Impress should display the same animation effect as in MS PowerPoint 2007

# Source: AOOTest-1997_Animation-Extrance-Flip_Effect.html
Feature: AOOTest-1997_Animation-Extrance-Flip_Effect

  Background:
    Given I have an apache.org account to access the sample document

  Scenario: Check OOXML MS PowerPoint support with feature Flip Effect Entrance Animation Effect in AOO
    Given the sample document FFCMS2007FFCSD_Animation_Flip0010.pptx is located at svn https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis
    When I open the document in MS PowerPoint 2007
    And I play the animation effect
    Then the animation displays correctly according to FFCMS2007FFCSD_Animation_Flip0010.avi
    When I open the document in AOO
    Then it can be opened successfully
    When I play the animation in AOO Impress by main menu or F5
    Then it displays the same animation effect as MS PowerPoint

# Source: AOOTest-1990_Animation-Extrance-Shape_Out_Direction_Diamond_Shape_Effect.html
Feature: OOXML MS PowerPoint support for Shape Out Direction Diamond Shape Entrance Animation Effect

  Background:
    Given I have an apache.org account to access the test repository

  Scenario: Verify Shape Out Direction Diamond Shape Entrance Animation Effect in AOO Impress
    Given the sample document FFCMS2007FFCSD_Animation_Diamond0020.pptx is downloaded from the SVN repository
    And the document displays the Diamond shape entrance animation correctly in MS PowerPoint 2007
    When I open the document in AOO Impress
    Then the document should open successfully
    When I play the presentation in AOO Impress
    Then the animation effect should be displayed consistently between MS PowerPoint and AOO Impress

# Source: AOOTest-1991_20131205_Animation-Extrance-Ease_in_Effect.html
Feature: Check OOXML MS PowerPoint support with Ease in Entrance Animation Effect

  Scenario: Verify Ease in Entrance animation consistency between MS PowerPoint and AOO Impress
    Given I have access to the sample document FFCMS2007FFCSD_Animation_EaseIn0010.pptx from the SVN repository
    When I open the document in MS PowerPoint 2007
    And I play the animation effect
    And I open the document in AOO Impress
    And I play the animation effect
    Then the animation effect should be displayed consistently between MS PowerPoint and AOO Impress

# Source: AOOTest-1960_Animation-Extrance-Compress_Effect.html
Feature: OOXML MS PowerPoint support for Compress Entrance Animation Effect

  Scenario: Check OOXML support with feature Compress Effect Entrance Animation Effect
    Given the user has an apache.org account to access the sample document
    And the sample document FFCMS2007FFCSD_Animation_Compress0010.pptx is retrieved from the SVN repository
    When the document is opened in MS PowerPoint 2007
    And the animation effect is played
    And the document is opened in AOO Impress
    Then the document opens successfully
    And the animation effect displayed in AOO Impress is the same as in MS PowerPoint

# Source: AOOTest-1975_Animation-Extrance-Crawl_From_Left_Direction_Effect.html
Feature: Animation Crawl From Left Direction Entrance Effect support in AOO

Scenario: Check OOXML PowerPoint support with Crawl From Left Direction Entrance Animation Effect
Given the user has access to the sample document FFFCMS2007FFCSD_Animation_Crawl0020.pptx from the Apache SVN repository
When the user opens the sample document in AOO
Then the document should be opened successfully
And playing the animation by main menu or F5 should display the same effect as seen in MS PowerPoint 2007

# Source: AOOTest-1976_Animation-Extrance-Crawl_From_Right_Direction_Effect.html
Feature: Check OOXML(MS PowerPoint) support with feature Crawl From Right Direction Effect Extrance Animation Effect in AOO

  Scenario: Verify Crawl From Right Direction Entrance Animation Effect in AOO
    Given I have access to the sample document FFCMS2007FFCSD_Animation_Crawl0030.pptx from the Apache SVN repository
    When I open the sample document in MS PowerPoint 2007
    And I play the presentation
    Then I observe the Crawl From Right Direction animation effect
    When I open the sample document in AOO Impress
    Then it opens successfully
    And I play the presentation by pressing F5
    Then the animation effect displays the same as in MS PowerPoint

# Source: AOOTest-1978_Animation-Extrance-Credits_Effect.html
Feature: Check OOXML MS PowerPoint support with feature Credits Effect Entrance Animation Effect in AOO

  Scenario: Verify Credits Effect Entrance Animation consistency between MS PowerPoint and AOO
    Given I have an apache.org account to access the sample document
    When I open the sample document FFCMS2007FFCSD_Animation_Credits0010.pptx from the svn repository
    And I open the document in AOO
    Then it should be opened successfully
    When I play the presentation by main menu or pressing F5 in AOO
    Then it should display the same animation effect as seen in MS PowerPoint 2007

# Source: AOOTest-1959_Animation-Extrance-Color_Typewriter_Effect.html
Feature: OOXML MS PowerPoint support for Color Typewriter Entrance Animation

  Scenario: Verify Color Typewriter Entrance Animation compatibility between MS PowerPoint and AOO Impress
    Given I have access to the sample document FFCMS2007FFCSD_Animation_ColorTypewriter0010.pptx from the Apache SVN repository
    And I open the document in MS PowerPoint 2007
    When I play the presentation
    Then I observe the Color Typewriter entrance animation effect
    And I open the same document in AOO Impress
    And the document opens successfully
    When I play the presentation in AOO Impress
    Then the animation effect displays the same as in MS PowerPoint

# Source: AOOTest-1981_Animation-Extrance-Shape_In_Direction_Diamond_Shape_Effect.html
Feature: Check OOXML MS PowerPoint support with Shape In Direction Diamond Shape Entrance Animation Effect

  Scenario: Verify Shape In Direction Diamond Shape Entrance Animation Effect compatibility between MS PowerPoint and AOO
    Given the user has an apache.org account to access the sample document FFCMS2007FFCSD_Animation_Diamond0010.pptx from the SVN repository
    When the document is opened in AOO
    Then the document should be opened successfully
    And playing the presentation should display the same animation effect in AOO Impress as in MS PowerPoint 2007

# Source: AOOTest-1988_Input_Data_In_Table.html
Feature: Verify animation effect for Diamond 0010 in AOO Impress

  Scenario: Compare animation effect between MS PowerPoint and AOO Impress
    Given the sample document FFCMS2007FFCSD_Animation_Diamond0010.pptx is downloaded from the SVN repository
    When I open the document in MS PowerPoint 2007
    And I play the presentation by pressing F5
    Then I observe the animation effect
    When I open the document in AOO Impress
    Then it is opened successfully
    When I play the presentation by pressing F5
    Then the animation display is the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1989_Animation-Extrance-Dissolve_in_Effect.html
Feature: OOXML MS PowerPoint support for Dissolve In entrance animation effect

Background:
Given I have an Apache account to access the sample document repository

Scenario: Verify Dissolve In entrance animation effect in AOO Impress
Given I have downloaded the sample document FFCMS2007FFCSD_Animation_Dissolve0010.pptx from the SVN repository
When I open the document in AOO Impress
Then the document should open successfully
And the animation effect should be identical to the one displayed when played in MS PowerPoint 2007

# Source: AOOTest-1979_Animation-Extrance-Curve_Up_Effect.html
Feature: Check OOXML(MS PowerPoint) support with feature Curve Up Effect Entrance Animation Effect in AOO

  Scenario: Verify Curve Up Entrance Animation Effect compatibility in AOO Impress
    Given I have access to the sample document FFCMS2007FFCSD_Animation_CurveUp0010.pptx from the Apache OpenOffice test data repository
    When I open the document in MS PowerPoint 2007
    And I play the animation effect
    Then I observe the Curve Up animation
    When I open the document in AOO Impress
    Then it should be opened successfully
    And playing the presentation should display the same animation effect as in MS PowerPoint

