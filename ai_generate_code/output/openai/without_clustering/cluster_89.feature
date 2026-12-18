# Cluster: 89
# AI: OPENAI
# Tesztesetek száma: 34

# Source: AOOTest-1933_Animation-Extrance-Random_Effect.html
Feature: Check OOXML (MS PowerPoint) support with Random Entrance Animation Effect in AOO

Background: 
  Given I have an apache.org account to access the sample document

Scenario: Verify Random Entrance Animation Effect in AOO
  Given I open the sample document "FFCMS2007FFCSD_Animation_90.pptx" from the repository "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
  When I play the presentation using the main menu or by pressing F5
  Then I should see the animation effect as demonstrated in the attached screenshot "FFCMS2007FFCSD_Animation_90.avi"
  
  Given I open the same document in AOO
  Then it can be opened successfully
  
  When I play the presentation in AOO using the main menu or by pressing F5
  Then it should display the same animation effect as in MS PowerPoint

  And The manual is important

# Source: AOOTest-1935_Animation-Extrance-Appear_Effect.html
Feature: Check OOXML (MS PowerPoint) support with Appear Effect Entrance Animation Effect in AOO

Background:
  Given I have an apache.org account to access the sample document

Scenario: Verify Appear Effect Animation in AOO
  Given I open the sample document "FFCMS2007FFCSD_Animation_Appear0010.pptx" from svn "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
  When I play the presentation using the main menu or by pressing F5
  Then I should see the animation effect
  And I open the document in AOO
  Then it should open successfully
  When I play the presentation using the main menu or by pressing F5 in AOO
  Then it should display the same animation effect as MS PowerPoint

# Source: AOOTest-1952_Animation-Extrance-Center_Revolve_Effect.html
Feature: Check OOXML(MS PowerPoint) support with feature Center Revolve Effect Extrance Animation Effect in AOO

Background:
    Given I have an apache.org account to access sample documents

Scenario: Verify Center Revolve Effect Animations
    Given I open the sample document FFCMS2007FFCSD_Animation_CenterRevolve0010.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    When I play it by main menu (or press F5)
    Then I should see the animation effect
    Given I open it in AOO
    Then it can be opened successfully
    When I play it by main menu (or press F5)
    Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1939_Animation-Extrance-Boomerang_Effect.html
Feature: Check OOXML (MS PowerPoint) support with Boomerang Effect Entrance Animation in AOO

  Background:
    Given I have an apache.org account to access the sample document

  Scenario: Verify Boomerang Effect Entrance Animation
    When I open the sample document "FFCMS2007FFCSD_Animation_Boomerang0010.pptx" in MS PowerPoint 2007
    And I play the presentation from the main menu
    Then I should see the Boomerang Effect entrance animation
    When I open the same document in AOO
    Then it should open successfully
    When I play the presentation from the main menu in AOO
    Then the animation effect should display the same as in MS PowerPoint

# Source: AOOTest-1940_Animation-Extrance-Bounce_Effect.html
Feature: Check OOXML (MS PowerPoint) support with Bounce Effect Entrance Animation

  Background:
    Given the user has an apache.org account
    And the sample document FFCMS2007FFCSD_Animation_Bounce0010.pptx is available at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis

  Scenario: Verify Bounce Effect Entrance Animation in MS PowerPoint and AOO Impress
    When the user opens the sample document in MS PowerPoint 2007
    And the user plays the presentation by pressing F5
    Then the user should see the animation effect
    
    When the user opens the sample document in AOO
    Then it can be opened successfully

    When the user plays the presentation in AOO by pressing F5
    Then it displays the same animation effect as in MS PowerPoint

# Source: AOOTest-1941_Animation-Extrance-Shape_In_Direction_Box_Shape_Effect.html
Feature: OOXML Support for Shape In Direction Box Shape Effect Extrance Animation

  Background:
    Given I have an apache.org account
    And I have access to the sample document

  Scenario: Verify Shape In Direction Box Shape Effect Extrance Animation in AOO
    When I open the sample document "FFCMS2007FFCSD_Animation_Box0010.pptx" from the provided SVN link in MS PowerPoint 2007
    And I play the animation using the main menu or pressing F5
    Then I should see the animation effect
    When I open the same document in AOO
    Then it should open successfully
    When I play the animation using the main menu or pressing F5 in AOO
    Then it should display the same animation effect as in MS PowerPoint

# Source: AOOTest-1951_Animation-Extrance-Shape_Out_Direction_Box_Shape_Effect.html
Feature: Check OOXML(MS PowerPoint) support with Shape Out Direction Box Shape Effect Extrance Animation Effect in AOO

Background:
  Given I have an apache.org account to access the sample document

Scenario: Verify animation effect compatibility between MS PowerPoint and AOO
  Given I open the sample document "FFCMS2007FFCSD_Animation_Box0020.pptx" from svn "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
  When I play the presentation by main menu or press F5
  Then I should see the animation effect as expected
  
  Given I open the same document in AOO 
  Then it can be opened successfully
  
  When I play it by main menu or press F5 in AOO
  Then it displays the same animation effect as in MS PowerPoint

# Source: AOOTest-1953_Animation-Extrance-Checkerboard_Across_Direction_Effect.html
Feature: Check OOXML (MS PowerPoint) support with Checkerboard Across Direction Effect Entrance Animation

  Background:
    Given the user has an apache.org account to access the sample document

  Scenario: Verify Checkerboard Across Direction Effect Entrance Animation in AOO
    Given the user opens the sample document "FFCMS2007FFCSD_Animation_Checkerboard0010.pptx" from svn "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    When the user plays the presentation using the main menu or presses F5
    Then the user should see the animation effect as expected

    Given the user opens the same document in AOO
    Then it can be opened successfully

    When the user plays the presentation using the main menu or presses F5
    Then it displays the same animation effect between MS PowerPoint and AOO Impress

# Source: AOOTest-1992_Animation-Extrance-_Expand_Effect.html
Feature: Check OOXML (MS PowerPoint) support with Expand Effect Entrance Animation Effect in AOO

Background:
  Given I have an apache.org account to access the sample document

Scenario: Verify Expand Effect Entrance Animation in AOO
  Given I open the sample document FFCMS2007FFCSD_Animation_Expand0010.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
  When I play the presentation by selecting the main menu or pressing F5
  Then I should see the animation effect as shown in the attached video FFCMS2007FFCSD_Animation_Expand0010.avi
  
  When I open the document in AOO
  Then it should be opened successfully

  When I play the presentation by selecting the main menu or pressing F5 in AOO
  Then it should display the same animation effect as in MS PowerPoint

# Source: AOOTest-1958_Animation-Extrance-Shape_In_Direction_Circle_Shape_Effect.html
Feature: Check OOXML (MS PowerPoint) support for Shape In Direction Circle Shape Effect Extrance Animation Effect

  Background:
    Given I have an apache.org account to access the sample document

  Scenario: Verify Shape In Direction Circle Shape Effect in AOO
    When I open the sample document "FFCMS2007FFCSD_Animation_Circle0010.pptx" from the svn link "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    And I play the presentation using the main menu or by pressing F5
    Then I should see the animation effect in MS PowerPoint
    When I open the same document in AOO
    Then it should open successfully
    When I play the presentation using the main menu or by pressing F5 in AOO
    Then the animation effect should display the same as in MS PowerPoint

# Source: AOOTest-2004_Animation-Extrance-Fly_In_From_Bottom-Right_Effect.html
Feature: Check OOXML Support for Animation Effect

  Background:
    Given the user has an apache.org account to access sample documents

  Scenario: Fly In From Bottom-Right Effect Extrance Animation Effect in AOO
    Given the user opens the sample document "FFCMS2007FFCSD_Animation_Fly0060.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    When the user plays the document using the main menu or by pressing F5
    Then the animation effect should be visible
    Given the user opens the same document in AOO
    Then it can be opened successfully
    When the user plays the document using the main menu or by pressing F5
    Then it should display the same animation effect as in MS PowerPoint

# Source: AOOTest-2003_Animation-Extrance-Fly_In_From_Bottom-Left_Effect.html
Feature: Check OOXML support for Fly In From Bottom-Left Effect in AOO

Background:
  Given the user has an apache.org account to access sample documents

Scenario: Verify Fly In From Bottom-Left Effect Extrance Animation
  Given the user opens the sample document "FFCMS2007FFCSD_Animation_Fly0050.pptx" from the SVN repository
  When the user plays the document in MS PowerPoint 2007
  Then the animation effect should be visible
  And the user opens the same document in AOO
  Then the document should open successfully
  When the user plays the document in AOO
  Then the animation effect should display the same as in MS PowerPoint

# Source: AOOTest-2002_Animation-Extrance-Fly_In_From_Top_Effect.html
Feature: Check OOXML support with Fly In From Top Effect Animation

Background:
  Given the tester has an apache.org account
  And the sample document FFCMS2007FFCSD_Animation_Fly0040.pptx is available at svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis)

Scenario: Verify Fly In From Top Effect Animation in AOO
  When the tester opens the sample document in MS PowerPoint 2007
  Then the animation effect should play successfully
  When the tester plays the document in AOO
  Then it should open successfully
  And the animation effect should display the same as in MS PowerPoint

# Source: AOOTest-2001_Animation-Extrance-Fly_In_From_Right_Effect.html
Feature: Check OOXML support with Fly In From Right Effect Animation

  Background:
    Given I have an apache.org account
    And I have access to the sample document FFCMS2007FFCSD_Animation_Fly0030.pptx

  Scenario: Verify Fly In From Right Effect in AOO
    When I open the sample document in MS PowerPoint 2007
    And I play the presentation using the main menu
    Then I should see the Fly In From Right Effect animation
    When I open the same document in AOO
    Then it should open successfully
    When I play the presentation in AOO using the main menu
    Then the animation effect should be the same as in MS PowerPoint

# Source: AOOTest-2000_Animation-Extrance-Fly_In_From_Left_Effect.html
Feature: Check OOXML (MS PowerPoint) support with Fly In From Left Effect Entrance Animation

Background: 
    Given the user has an apache.org account to get the sample document

Scenario: Open and test Fly In From Left Effect Entrance Animation
    When the user opens the sample document "FFCMS2007FFCSD_Animation_Fly0020.pptx" from the provided SVN link in MS PowerPoint 2007
    And the user plays the presentation using the main menu or by pressing F5
    Then the animation effect should be visible
    When the user opens the same document in AOO
    Then it should be opened successfully
    When the user plays the presentation in AOO using the main menu or by pressing F5
    Then the animation effect should display the same as in MS PowerPoint

# Source: AOOTest-1999_Animation-Extrance-Fly_In_From_Bottom_Effect.html
Feature: Check OOXML (MS PowerPoint) support with Fly In From Bottom Effect Entrance Animation

  Background:
    Given I have an apache.org account to access sample documents

  Scenario: Verify Fly In From Bottom Effect Entrance Animation in AOO
    When I open the sample document "FFCMS2007FFCSD_Animation_Fly0010.pptx" in MS PowerPoint 2007
    And I play the presentation by main menu or press F5
    Then I should see the animation effect
    When I open the same document in AOO
    Then it can be opened successfully
    When I play the presentation by main menu or press F5 in AOO
    Then it displays the same animation effect as in MS PowerPoint

# Source: AOOTest-1998_Animation-Extrance-Float_Effect.html
Feature: Check OOXML (MS PowerPoint) support with Float Effect Entrance Animation in AOO

Background: 
  Given the user has an apache.org account to access the sample document

Scenario: Test Float Effect Entrance Animation in AOO
  When the user opens the sample document FFCMS2007FFCSD_Animation_Float0010.pptx in MS PowerPoint 2007
  And the user plays the presentation using the main menu or presses F5
  Then the user should see the animation effect
  When the user opens the same document in AOO
  Then it can be opened successfully
  When the user plays the presentation using the main menu or presses F5
  Then it should display the same animation effect as in MS PowerPoint

# Source: AOOTest-1957_Animation-Extrance-Shape_Out_Direction_Circle_Shape_Effect.html
Feature: Check OOXML (MS PowerPoint) support with Shape Out Direction Circle Shape Effect Entrance Animation Effect in AOO

Background: 
  Given the user has an apache.org account to access the sample document

Scenario: Verify Shape Out Direction Circle Animation Effect
  Given the sample document "FFCMS2007FFCSD_Animation_Circle0020.pptx" is opened from SVN
  When the document is played in MS PowerPoint 2007
  Then the animation effect should be visible
  When the document is opened in AOO
  Then it should be opened successfully
  When the document is played in AOO
  Then the display should be the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1996_Animation-Extrance-Flash_Once_Effect.html
Feature: OOXML support for Flash Once Effect Extrance Animation in AOO

  Background:
    Given I have an apache.org account 
    And I have the sample document FFCMS2007FFCSD_Animation_FlashOnce0010.pptx 

  Scenario: Check Flash Once Effect Extrance Animation Effect in AOO
    When I open the sample document in MS PowerPoint 2007
    And I play the presentation by main menu or press F5
    Then I should see the animation effect 
    When I open the same document in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it should display the same animation as in MS PowerPoint

# Source: AOOTest-1995_Animation-Extrance-Zoom_Effect.html
Feature: Check OOXML (MS PowerPoint) support with Zoom Effect Entrance Animation in AOO

Background:
  Given I have an Apache.org account
  And I have access to the sample document "FFCMS2007FFCSD_Animation_FadedZoom0010.pptx"

Scenario: Open and play the Zoom Effect Entrance Animation in MS PowerPoint
  When I open the sample document in MS PowerPoint 2007
  And I play it by main menu or press F5
  Then I should see the animation effect

Scenario: Open and play the Zoom Effect Entrance Animation in AOO
  When I open the sample document in AOO
  Then it can be opened successfully
  When I play it by main menu or press F5
  Then it should display the same animation effect as in MS PowerPoint

# Source: AOOTest-1994_Animation-Extrance-Swivel_Effect.html
Feature: Check OOXML support with Swivel Effect Entrance Animation in AOO

Background:
  Given I have an apache.org account
  And I have access to the sample document FFCMS2007FFCSD_Animation_FadedSwivel0010.pptx

Scenario: Verify Swivel Effect Entrance Animation
  When I open the sample document in MS PowerPoint 2007
  And I play the presentation using the main menu
  Then I should see the animation effect
  When I open the sample document in AOO
  Then it should be opened successfully
  When I play the presentation in AOO using the main menu
  Then the animation should display the same as in MS PowerPoint

# Source: AOOTest-1993_Animation-Extrance-Fade_Effect.html
Feature: Check OOXML support with Fade Effect Entrance Animation in AOO

Background: 
  Given the user has an apache.org account to access the sample document

Scenario: Verify Fade Effect Entrance Animation in AOO
  Given the sample document "FFCMS2007FFCSD_Animation_Fade0010.pptx" is opened in MS PowerPoint 2007
  When the presentation is played by the main menu or by pressing F5
  Then the fade effect entrance animation should be visible
  
Scenario: Open the document in AOO
  Given the sample document "FFCMS2007FFCSD_Animation_Fade0010.pptx" is opened in AOO
  Then it can be opened successfully

Scenario: Play the document in AOO
  Given the sample document "FFCMS2007FFCSD_Animation_Fade0010.pptx" is opened in AOO
  When the presentation is played by the main menu or by pressing F5
  Then the animation effect should display the same as in MS PowerPoint

# Source: AOOTest-1997_Animation-Extrance-Flip_Effect.html
Feature: Check OOXML (MS PowerPoint) support with Flip Effect Entrance Animation

  Background: 
    Given the user has an apache.org account to access the sample document

  Scenario: Verify Flip Effect Entrance Animation in AOO
    When the user opens the sample document "FFCMS2007FFCSD_Animation_Flip0010.pptx" in MS PowerPoint 2007
    And the user plays the presentation using the main menu or presses F5
    Then the animation effect should be visible
    When the user opens the same document in AOO
    Then it can be opened successfully
    When the user plays the presentation using the main menu or presses F5
    Then the animation effect should display the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1990_Animation-Extrance-Shape_Out_Direction_Diamond_Shape_Effect.html
Feature: Check OOXML support with Shape Out Direction Diamond Shape Effect Extrance Animation Effect in AOO

Background: 
  Given I have an apache.org account to access the sample document

Scenario: Verify animation effect in MS PowerPoint and AOO
  When I open the sample document "FFCMS2007FFCSD_Animation_Diamond0020.pptx" from SVN
  And I play it by the main menu or press F5
  Then I should see the animation effect in MS PowerPoint
  When I open the document in AOO
  Then it should be opened successfully
  When I play it by the main menu or press F5
  Then it should display the same animation effect as in MS PowerPoint

# Source: AOOTest-1991_20131205_Animation-Extrance-Ease_in_Effect.html
Feature: Check OOXML (MS PowerPoint) support with Ease in Effect Extrance Animation Effect in AOO

Background:
  Given the user has an apache.org account to get the sample document

Scenario: Validate Ease in Effect Extrance Animation in AOO
  When the user opens the sample document "FFCMS2007FFCSD_Animation_EaseIn0010.pptx" from svn "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
  And the user plays it by main menu or presses F5
  Then the user should see the animation effect as in the attached "FFCMS2007FFCSD_Animation_EaseIn0010.avi"
  
  When the user opens the same document in AOO
  Then the document can be opened successfully

  When the user plays it by main menu or presses F5
  Then the animation effect should display the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1960_Animation-Extrance-Compress_Effect.html
Feature: Check OOXML (MS PowerPoint) support with Compress Effect Entrance Animation in AOO

Background:
    Given I have an apache.org account
    And I have access to the sample document "FFCMS2007FFCSD_Animation_Compress0010.pptx" from the SVN

Scenario: Verify Compress Effect Entrance Animation
    When I open the sample document in MS PowerPoint 2007
    And I play the presentation using the main menu
    Then I should see the animation effect as intended
    
    When I open the same document in AOO
    Then it should open successfully
    
    When I play the presentation in AOO using the main menu
    Then the animation should display the same as in MS PowerPoint

# Source: AOOTest-1975_Animation-Extrance-Crawl_From_Left_Direction_Effect.html
Feature: Check OOXML support with Crawl From Left Direction Effect Extrance Animation in AOO

Background:
  Given I have an apache.org account
  And I have the sample document FFFCMS2007FFCSD_Animation_Crawl0020.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis)

Scenario: Verify animation effect in MS PowerPoint
  When I open the sample document in MS PowerPoint 2007
  And I play it by main menu (or press F5)
  Then I should see the animation effect

Scenario: Verify document opening in AOO
  When I open the sample document in AOO
  Then it should open successfully

Scenario: Verify animation effect playback in AOO
  When I play the document in AOO by main menu (or press F5)
  Then it should display the same animation effect as in MS PowerPoint

# Source: AOOTest-1976_Animation-Extrance-Crawl_From_Right_Direction_Effect.html
Feature: Check OOXML support with Crawl From Right Direction Effect Extrance Animation in AOO

Background: 
  Given the user has an apache.org account to access the sample document

Scenario: Validate animation effect from MS PowerPoint to AOO
  Given the sample document FFCMS2007FFCSD_Animation_Crawl0030.pptx is opened in MS PowerPoint 2007
  When the user plays the presentation by main menu or presses F5
  Then the animation effect should be observed 
  And the user opens the same document in AOO
  Then it should be opened successfully
  When the user plays the presentation in AOO by main menu or presses F5
  Then the animation effect should display the same as in MS PowerPoint

# Source: AOOTest-1978_Animation-Extrance-Credits_Effect.html
Feature: Check OOXML(MS PowerPoint) support with Credits Effect Entrance Animation in AOO

  Background:
    Given a valid apache.org account to access the sample document

  Scenario: Validate Credits Effect Entrance Animation
    When I open the sample document "FFCMS2007FFCSD_Animation_Credits0010.pptx" in MS PowerPoint 2007
    Then I should be able to play it by the main menu or press F5
    And I should see the animation effect in MS PowerPoint
    When I open the document in AOO
    Then it can be opened successfully
    When I play it by the main menu or press F5 in AOO
    Then it should display the same animation effect as in MS PowerPoint

# Source: AOOTest-1959_Animation-Extrance-Color_Typewriter_Effect.html
Feature: Check OOXML (MS PowerPoint) support with Color Typewriter Effect Entrance Animation

  Background:
    Given I have an apache.org account

  Scenario: Verify Color Typewriter Effect Animation in AOO
    When I open the sample document "FFCMS2007FFCSD_Animation_ColorTypewriter0010.pptx" from the provided svn link in MS PowerPoint 2007
    And I play the presentation by main menu or press F5
    Then I should see the animation effect
    When I open the same document in AOO
    Then it should open successfully
    When I play the presentation by main menu or press F5 in AOO
    Then it should display the same animation as in MS PowerPoint

# Source: AOOTest-1981_Animation-Extrance-Shape_In_Direction_Diamond_Shape_Effect.html
Feature: AOO Animation Extrance Shape In Direction Diamond Shape Effect

  Background:
    Given I have an apache.org account
    And I have access to the sample document FFCMS2007FFCSD_Animation_Diamond0010.pptx

  Scenario: Check OOXML support with Shape In Direction Diamond Shape Effect Extrance Animation
    When I open the sample document in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then I should see the animation effect
    When I open the sample document in AOO
    Then it should be opened successfully
    When I play it by main menu (or press F5)
    Then it should display the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1988_Input_Data_In_Table.html
Feature: Verify animation effects in AOO and MS PowerPoint

  Background:
    Given the sample document "FFCMS2007FFCSD_Animation_Diamond0010.pptx" is available at "svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis)"

  Scenario: Open and play animation in MS PowerPoint
    When I open the sample document in MS PowerPoint 2007
    And I play the presentation from the main menu or press F5
    Then I should see the animation effect

  Scenario: Open document in AOO
    When I open the sample document in AOO
    Then it can be opened successfully

  Scenario: Play document in AOO
    When I play the presentation in AOO from the main menu or press F5
    Then it displays the same animation effect as in MS PowerPoint

# Source: AOOTest-1989_Animation-Extrance-Dissolve_in_Effect.html
Feature: Check OOXML (MS PowerPoint) support with feature Dissolve in Effect Entrance Animation Effect in AOO

Background:
  Given the user has an apache.org account to access sample documents

Scenario: Verify Dissolve in Effect Entrance Animation in AOO
  Given the user opens the sample document FFCMS2007FFCSD_Animation_Dissolve0010.pptx in MS PowerPoint 2007
  When the user plays the document using the main menu or by pressing F5
  Then the user should see the animation effect
  Given the user opens the same document in AOO
  Then the document can be opened successfully
  When the user plays the document using the main menu or by pressing F5
  Then the animation effect displays the same in both MS PowerPoint and AOO Impress

# Source: AOOTest-1979_Animation-Extrance-Curve_Up_Effect.html
Feature: Check OOXML(MS PowerPoint) support with Curve Up Effect Entrance Animation in AOO

Background:
  Given I have an apache.org account to access the sample document

Scenario: Verify Curve Up Effect Entrance Animation in AOO
  Given I open the sample document FFCMS2007FFCSD_Animation_CurveUp0010.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
  When I play the presentation by the main menu or press F5
  Then I should see the animation effect as expected

Scenario: Open and Play in AOO
  Given I open the sample document FFCMS2007FFCSD_Animation_CurveUp0010.pptx in AOO
  Then it should be opened successfully
  When I play the presentation by the main menu or press F5
  Then it should display the same animation effect as in MS PowerPoint

