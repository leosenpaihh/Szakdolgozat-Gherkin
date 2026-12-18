# Cluster: 89
# AI: DEEPSEEK
# Tesztesetek száma: 34

# Source: AOOTest-1933_Animation-Extrance-Random_Effect.html
Feature: AOOTest-1933 Animation Entrance Random Effect
  Scenario: Check OOXML MS PowerPoint support with feature Random Entrance Animation Effect in AOO
    Given need apache.org account to get sample document
    When open the sample document FFCMS2007FFCSD_Animation_90.pptx from svn in MS PowerPoint 2007
    And play it by main menu or press F5
    And see animation effect
    When open it in AOO
    Then it can be opened successfully
    When play it by main menu or press F5
    Then it displays same between MS PowerPoint and AOO Impress
    And manual importance

# Source: AOOTest-1935_Animation-Extrance-Appear_Effect.html
Feature: OOXML Appear Effect Entrance Animation

  Scenario: Verify OOXML Appear Effect Entrance Animation support in AOO
    Given an apache.org account is available to get the sample document
    When the sample document FFCMS2007FFCSD_Animation_Appear0010.pptx is opened in MS PowerPoint 2007 from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis)
    And it is played by main menu or by pressing F5
    Then the animation effect is observed in MS PowerPoint 2007 (see attached FFCMS2007FFCSD_Animation_Appear0010.avi)
    When the sample document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or by pressing F5 in AOO Impress
    Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1952_Animation-Extrance-Center_Revolve_Effect.html
Feature: Check OOXML MS PowerPoint support with feature Center Revolve Effect Entrance Animation Effect in AOO

Scenario: Verify Center Revolve Effect Entrance Animation Effect in AOO against MS PowerPoint 2007
Given an apache.org account is available to get the sample document
And the sample document FFCMS2007FFCSD_Animation_CenterRevolve0010.pptx is obtained from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis
When the sample document FFCMS2007FFCSD_Animation_CenterRevolve0010.pptx is opened in MS PowerPoint 2007
And it is played by main menu or by pressing F5
Then the animation effect is observed as in the attached FFCMS2007FFCSD_Animation_CenterRevolve0010.avi
When the sample document is opened in AOO
Then it can be opened successfully
When it is played by main menu or by pressing F5
Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1939_Animation-Extrance-Boomerang_Effect.html
Feature: AOOTest-1939 Animation Entrance Boomerang Effect

Scenario: Check OOXML MS PowerPoint support with feature Boomerang Effect Entrance Animation Effect in AOO
  Given an apache.org account is available to get the sample document
  When Open the sample document FFCMS2007FFCSD_Animation_Boomerang0010.pptx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007, Play it by main menu (or press F5) and See animation effect (see attached: FFCMS2007FFCSD_Animation_Boomerang0010.avi)
  Then it can be opened successfully when opened in AOO
  And it displays same between MS PowerPoint and AOO Impress when played by main menu (or press F5)

# Source: AOOTest-1940_Animation-Extrance-Bounce_Effect.html
Feature: Check OOXML MS PowerPoint support with Bounce Effect Entrance Animation Effect in AOO
  Background:
    Given an apache.org account is available to get the sample document

  Scenario: Open and play the Bounce Effect Entrance Animation sample document
    Given the sample document FFCMS2007FFCSD_Animation_Bounce0010.pptx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis)
    When the sample document is opened in MS PowerPoint 2007 and played by main menu or pressing F5
    Then the animation effect is seen
    When the sample document is opened in AOO
    Then it can be opened successfully
    When it is played in AOO by main menu or pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1941_Animation-Extrance-Shape_In_Direction_Box_Shape_Effect.html
Feature: Check OOXML support for Shape In Direction Box Shape Effect Entrance Animation Effect

Scenario: Verify Shape In Direction Box Shape Effect Entrance Animation Effect in AOO
Given a sample document FFCMS2007FFCSD_Animation_Box0010.pptx obtained from svn
When the document is opened in MS PowerPoint 2007
And it is played by main menu or by pressing F5
Then the animation effect is displayed as expected
When the document is opened in AOO
Then it can be opened successfully
When it is played by main menu or by pressing F5
Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1951_Animation-Extrance-Shape_Out_Direction_Box_Shape_Effect.html
Feature: AOOTest-1951 Animation Entrance Shape Out Direction Box Shape Effect

Background:
Given an apache.org account is available to get the sample document

Scenario: Check OOXML MS PowerPoint support with Shape Out Direction Box Shape Effect Entrance Animation Effect in AOO
Given the sample document FFCMS2007FFCSD_Animation_Box0020.pptx is opened in MS PowerPoint 2007
When the animation is played by main menu or by pressing F5
Then the animation effect is shown as expected
And the sample document FFCMS2007FFCSD_Animation_Box0020.pptx is opened in AOO
Then it can be opened successfully
When the animation is played by main menu or by pressing F5 in AOO Impress
Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1953_Animation-Extrance-Checkerboard_Across_Direction_Effect.html
Feature: Check OOXML support for Checkerboard Across Direction Effect Entrance Animation Effect in AOO

  Scenario: Verify Checkerboard Across Direction Effect entrance animation in AOO
    Given an apache.org account is available to get the sample document
    When the sample document FFCMS2007FFCSD_Animation_Checkerboard0010.pptx is opened in MS PowerPoint 2007 from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis
    And the animation is played via main menu or by pressing F5 in MS PowerPoint 2007
    Then the animation effect is observed in MS PowerPoint 2007 as shown in FFCMS2007FFCSD_Animation_Checkerboard0010.avi
    When the sample document is opened in AOO
    Then it can be opened successfully
    When the animation is played via main menu or by pressing F5 in AOO Impress
    Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1992_Animation-Extrance-_Expand_Effect.html
Feature: Expand Effect Entrance Animation Effect OOXML Support

  Scenario: Verify Expand Effect entrance animation effect in AOO Impress
    Given an apache.org account is available to get the sample document
    And the sample document FFCMS2007FFCSD_Animation_Expand0010.pptx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) is opened in MS PowerPoint 2007
    When the presentation is played by main menu or by pressing F5 in MS PowerPoint 2007
    Then the animation effect is observed as shown in the attached FFCMS2007FFCSD_Animation_Expand0010.avi
    When the sample document is opened in AOO
    Then it can be opened successfully
    When the presentation is played by main menu or by pressing F5 in AOO Impress
    Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1958_Animation-Extrance-Shape_In_Direction_Circle_Shape_Effect.html
Feature: AOOTest-1958 Animation Entrance Shape In Direction Circle Shape Effect

  Scenario: Check OOXML support for Shape In Direction Circle Shape Effect entrance animation
    Given an apache.org account is available to get the sample document
    When the sample document FFCMS2007FFCSD_Animation_Circle0010.pptx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) is opened in MS PowerPoint 2007
    And it is played by main menu or by pressing F5
    Then the animation effect is seen as in the attached FFCMS2007FFCSD_Animation_Circle0010.avi
    When the document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or by pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-2004_Animation-Extrance-Fly_In_From_Bottom-Right_Effect.html
Feature: AOOTest-2004 Animation Entrance Fly In From Bottom-Right Effect

Scenario: Check OOXML MS PowerPoint support with Fly In From Bottom-Right Effect Entrance Animation Effect in AOO
Given an apache.org account is available to get the sample document
When the sample document FFCMS2007FFCSD_Animation_Fly0060.pptx is opened from svn in MS PowerPoint 2007 and played by main menu or by pressing F5
Then the animation effect is observed as described in FFCMS2007FFCSD_Animation_Fly0060.avi
When the sample document is opened in AOO
Then it can be opened successfully
When it is played by main menu or by pressing F5
Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-2003_Animation-Extrance-Fly_In_From_Bottom-Left_Effect.html
Feature: AOOTest-2003 Animation Entrance Fly In From Bottom-Left Effect

  Scenario: Verify OOXML support for Fly In From Bottom-Left entrance animation effect in AOO
    Given Need apache.org account to get sample document
    When Open the sample document FFCMS2007FFCSD_Animation_Fly0050.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    And Play it by main menu (or press F5)
    Then See animation effect (see attached : FFCMS2007FFCSD_Animation_Fly0050.avi)
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu(or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

# Source: AOOTest-2002_Animation-Extrance-Fly_In_From_Top_Effect.html
Feature: Fly In From Top Entrance Animation Effect Support
  Scenario: Verify OOXML MS PowerPoint Fly In From Top entrance animation effect in AOO
    Given an apache.org account is available to get the sample document
    And the sample document FFCMS2007FFCSD_Animation_Fly0040.pptx is opened in MS PowerPoint 2007
    When the animation is played by main menu or by pressing F5 in MS PowerPoint 2007
    Then the animation effect is observed as shown in the attached FFCMS2007FFCSD_Animation_Fly0040.avi
    When the sample document is opened in AOO
    Then it can be opened successfully
    When the animation is played by main menu or by pressing F5 in AOO Impress
    Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-2001_Animation-Extrance-Fly_In_From_Right_Effect.html
Feature: AOOTest-2001 Animation Entrance Fly In From Right Effect

  Scenario: Check OOXML MS PowerPoint support with feature Fly In From Right Effect Entrance Animation Effect in AOO
    Given Need apache.org account to get sample document
    When Open the sample document FFCMS2007FFCSD_Animation_Fly0030.pptx from svn in MS PowerPoint 2007
    And Play it by main menu or press F5
    Then It shows the animation effect
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu or press F5
    Then It displays same between MS PowerPoint and AOO Impress

# Source: AOOTest-2000_Animation-Extrance-Fly_In_From_Left_Effect.html
Feature: Animation Entrance Fly In From Left Effect

  Scenario: Verify OOXML support for Fly In From Left entrance animation effect
    Given an apache.org account is available to get the sample document
    When the sample document FFCMS2007FFCSD_Animation_Fly0020.pptx is opened in MS PowerPoint 2007 from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis
    And it is played by main menu or by pressing F5
    Then the animation effect Fly In From Left is observed as in the attached FFCMS2007FFCSD_Animation_Fly0020.avi
    When the sample document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or by pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1999_Animation-Extrance-Fly_In_From_Bottom_Effect.html
Feature: Animation Entrance Fly In From Bottom Effect

Scenario: Check OOXML MS PowerPoint support with Fly In From Bottom Effect Entrance Animation Effect in AOO
Given an apache.org account is available to get the sample document
When the sample document FFCMS2007FFCSD_Animation_Fly0010.pptx is opened in MS PowerPoint 2007 from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis)
And it is played by main menu or by pressing F5
Then the animation effect is observed as shown in the attached FFCMS2007FFCSD_Animation_Fly0010.avi
When the sample document is opened in AOO
Then it can be opened successfully
When it is played by main menu or by pressing F5
Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1998_Animation-Extrance-Float_Effect.html
Feature: OOXML MS PowerPoint Float Effect Entrance Animation Effect Support

  Scenario: Check OOXML MS PowerPoint support with Float Effect Entrance Animation Effect in AOO
    Given need apache.org account to get sample document
    When Open the sample document FFCMS2007FFCSD_Animation_Float0010.pptx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007, Play it by main menu (or press F5) and See animation effect (see attached: FFCMS2007FFCSD_Animation_Float0010.avi)
    Then 
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu (or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

# Source: AOOTest-1957_Animation-Extrance-Shape_Out_Direction_Circle_Shape_Effect.html
Feature: AOOTest-1957 Animation Entrance Shape Out Direction Circle Shape Effect

  Background:
    Given an apache.org account is available to get the sample document

  Scenario: Check OOXML MS PowerPoint support for Shape Out Direction Circle Shape Effect Entrance Animation Effect in AOO
    When Open the sample document FFCMS2007FFCSD_Animation_Circle0020.pptx from svn https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis in MS PowerPoint 2007
    And Play it by main menu or press F5
    And See animation effect as attached FFCMS2007FFCSD_Animation_Circle0020.avi
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu or press F5
    Then It displays same between MS PowerPoint and AOO Impress

# Source: AOOTest-1996_Animation-Extrance-Flash_Once_Effect.html
Feature: Animation Entrance Flash Once Effect
  Background:
    Given an apache.org account is available to get the sample document
    And the sample document FFCMS2007FFCSD_Animation_FlashOnce0010.pptx is available from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis)

  Scenario: Check OOXML(MS PowerPoint) support with feature Flash Once Effect Extrance Animation Effect in AOO
    Given the sample document FFCMS2007FFCSD_Animation_FlashOnce0010.pptx is opened in MS PowerPoint 2007
    When it is played by main menu or press F5
    Then the animation effect is seen as in the attached FFCMS2007FFCSD_Animation_FlashOnce0010.avi
    Given the sample document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or press F5
    Then it displays same between MS PowerPoint and AOO Impress

# Source: AOOTest-1995_Animation-Extrance-Zoom_Effect.html
Feature: Check OOXML support for Zoom Effect Entrance Animation Effect in AOO

Scenario: Verify Zoom Effect Entrance Animation Effect support in AOO
Given Need apache.org account to get sample document
When Open the sample document FFCMS2007FFCSD_Animation_FadedZoom0010.pptx from svn in MS PowerPoint 2007
And Play it by main menu or press F5
And See animation effect
When Open it in AOO
Then It can be opened successfully
When Play it by main menu or press F5
Then It displays same between MS PowerPoint and AOO Impress

# Source: AOOTest-1994_Animation-Extrance-Swivel_Effect.html
Feature: OOXML MS PowerPoint support with Swivel Effect Entrance Animation Effect in AOO

Scenario: Check Swivel Effect Entrance Animation Effect support
Given an apache.org account is needed to get the sample document
When the user opens the sample document FFCMS2007FFCSD_Animation_FadedSwivel0010.pptx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
And plays it by main menu or presses F5 and sees the animation effect
And opens it in AOO
Then it can be opened successfully
When the user plays it by main menu or presses F5
Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1993_Animation-Extrance-Fade_Effect.html
Feature: Animation Entrance Fade Effect in OOXML
  Scenario: Check OOXML MS PowerPoint support with Fade Effect Entrance Animation Effect in AOO
    Given need apache.org account to get sample document
    When open the sample document FFCMS2007FFCSD_Animation_Fade0010.pptx from svn in MS PowerPoint 2007
    And play it by main menu or press F5
    Then see animation effect
    When open it in AOO
    Then it can be opened successfully
    When play it by main menu or press F5
    Then it displays same between MS PowerPoint and AOO Impress

# Source: AOOTest-1997_Animation-Extrance-Flip_Effect.html
Feature: OOXML MS PowerPoint support with Flip Effect Entrance Animation Effect in AOO

  Scenario: Verify Flip Effect Entrance animation effect between MS PowerPoint and AOO Impress
    Given need apache.org account to get sample document
    When I open the sample document FFCMS2007FFCSD_Animation_Flip0010.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    And I play it by main menu (or press F5) and see animation effect (see attached : FFCMS2007FFCSD_Animation_Flip0010.avi)
    And I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays same between MS PowerPoint and AOO Impress

# Source: AOOTest-1990_Animation-Extrance-Shape_Out_Direction_Diamond_Shape_Effect.html
Feature: Animation Entrance Shape Out Direction Diamond Shape Effect

Scenario: Verify OOXML Shape Out Direction Diamond Shape Effect Entrance Animation in AOO
Given an apache.org account is available to get the sample document
When the sample document FFCMS2007FFCSD_Animation_Diamond0020.pptx is opened from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis in MS PowerPoint 2007
And it is played by main menu or by pressing F5
Then the animation effect is displayed as expected (see attached FFCMS2007FFCSD_Animation_Diamond0020.avi)
When the sample document is opened in AOO
Then it can be opened successfully
When it is played by main menu or by pressing F5
Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1991_20131205_Animation-Extrance-Ease_in_Effect.html
Feature: OOXML MS PowerPoint support for Ease In Effect Entrance Animation Effect

Scenario: Verify Ease In Effect Entrance Animation Effect in AOO
Given a user has an apache.org account to get the sample document
And the sample document FFCMS2007FFCSD_Animation_EaseIn0010.pptx is downloaded from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis
When the user opens the sample document in MS PowerPoint 2007
And plays it by main menu or presses F5
Then the animation effect is displayed as shown in the attached FFCMS2007FFCSD_Animation_EaseIn0010.avi
When the user opens it in AOO
Then it can be opened successfully
When the user plays it by main menu or presses F5
Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1960_Animation-Extrance-Compress_Effect.html
Feature: Animation Entrance Compress Effect OOXML support

  Scenario: Verify Compress Effect Entrance Animation Effect in AOO
    Given an apache.org account is available to get the sample document
    When the sample document FFCMS2007FFCSD_Animation_Compress0010.pptx is opened in MS PowerPoint 2007 from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis)
    And it is played by main menu or by pressing F5
    Then the animation effect is seen as in the attached FFCMS2007FFCSD_Animation_Compress0010.avi
    When it is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or by pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1975_Animation-Extrance-Crawl_From_Left_Direction_Effect.html
Feature: Check OOXML support with Crawl From Left Direction Effect Entrance Animation Effect in AOO

Scenario: Verify Crawl From Left Direction Effect entrance animation in OOXML presentation
Given an apache.org account is available to get the sample document
When I open the sample document FFFCMS2007FFCSD_Animation_Crawl0020.pptx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007 and play it by main menu (or press F5) and see the animation effect (see attached FFCMS2007FFCSD_Animation_Crawl0020.avi)
And I open it in AOO
Then it can be opened successfully
When I play it by main menu (or press F5)
Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1976_Animation-Extrance-Crawl_From_Right_Direction_Effect.html
Feature: AOOTest-1976 Animation Entrance Crawl From Right Direction Effect

Scenario: Check OOXML MS PowerPoint support with Crawl From Right Direction Effect Entrance Animation Effect in AOO
  Given apache.org account to get sample document
  When the sample document FFCMS2007FFCSD_Animation_Crawl0030.pptx is opened from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
  And it is played by main menu or press F5
  Then the animation effect is seen as in FFCMS2007FFCSD_Animation_Crawl0030.avi
  When it is opened in AOO
  Then it can be opened successfully
  When it is played by main menu or press F5
  Then it displays same between MS PowerPoint and AOO Impress

# Source: AOOTest-1978_Animation-Extrance-Credits_Effect.html
Feature: Credits Effect Entrance Animation Effect in AOO

  Scenario: Verify OOXML MS PowerPoint support for Credits Effect Entrance Animation Effect in AOO
    Given a sample document FFCMS2007FFCSD_Animation_Credits0010.pptx is available from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis
    When the sample document is opened in MS PowerPoint 2007 and played by main menu or by pressing F5
    Then the animation effect is displayed as shown in the attached FFCMS2007FFCSD_Animation_Credits0010.avi
    When the sample document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or by pressing F5 in AOO Impress
    Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1959_Animation-Extrance-Color_Typewriter_Effect.html
Feature: AOOTest-1959 Animation Entrance Color Typewriter Effect

Scenario: Check OOXML support with Color Typewriter Effect Entrance Animation Effect in AOO
  Given a user with an apache.org account to get the sample document
  When the user opens the sample document FFCMS2007FFCSD_Animation_ColorTypewriter0010.pptx from svn in MS PowerPoint 2007
  And plays it by main menu or presses F5
  Then the animation effect is displayed and recorded as FFCMS2007FFCSD_Animation_ColorTypewriter0010.avi
  When the user opens it in AOO
  Then it can be opened successfully
  When the user plays it by main menu or presses F5
  Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1981_Animation-Extrance-Shape_In_Direction_Diamond_Shape_Effect.html
Feature: Shape In Direction Diamond Shape Effect Entrance Animation Support

  Scenario: Verify OOXML Shape In Direction Diamond Shape Effect Entrance Animation in AOO
    Given an apache.org account is available to get the sample document
    And the sample document FFCMS2007FFCSD_Animation_Diamond0010.pptx is opened in MS PowerPoint 2007
    When the animation is played by main menu or by pressing F5 in MS PowerPoint 2007
    Then the animation effect is displayed as shown in FFCMS2007FFCSD_Animation_Diamond0010.avi
    When the sample document is opened in AOO
    Then it can be opened successfully
    When the animation is played by main menu or by pressing F5 in AOO Impress
    Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1988_Input_Data_In_Table.html
Feature: AOOTest-1988 Input Data In Table

Scenario: Verify animation effect consistency between MS PowerPoint 2007 and AOO Impress
  Given the sample document FFCMS2007FFCSD_Animation_Diamond0010.pptx is available from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis
  When the document is opened in MS PowerPoint 2007
  And it is played by main menu or by pressing F5
  Then the animation effect is observed as shown in FFCMS2007FFCSD_Animation_Diamond0010.avi
  When the document is opened in AOO
  Then it can be opened successfully
  When it is played by main menu or by pressing F5
  Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1989_Animation-Extrance-Dissolve_in_Effect.html
Feature: Animation Entrance Dissolve in Effect

  Scenario: Check OOXML MS PowerPoint support with Dissolve in Effect Entrance Animation Effect in AOO
    Given an apache.org account is available to get the sample document
    When the sample document FFCMS2007FFCSD_Animation_Dissolve0010.pptx is opened from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis in MS PowerPoint 2007
    And it is played by main menu or by pressing F5
    Then the animation effect is observed as in the attached FFCMS2007FFCSD_Animation_Dissolve0010.avi
    When it is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or by pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1979_Animation-Extrance-Curve_Up_Effect.html
Feature: Animation Entrance Curve Up Effect
  Scenario: Verify Curve Up entrance animation effect in AOO
    Given an apache.org account is available to get the sample document
    When the sample document FFCMS2007FFCSD_Animation_CurveUp0010.pptx is opened from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    And it is played by main menu or by pressing F5
    Then the animation effect is observed as shown in the attached FFCMS2007FFCSD_Animation_CurveUp0010.avi
    When it is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or by pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

