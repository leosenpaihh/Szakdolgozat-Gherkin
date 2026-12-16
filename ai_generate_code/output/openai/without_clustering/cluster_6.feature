# Cluster: 6
# AI: OPENAI
# Tesztesetek száma: 29

# Source: AOOTest-1837_Animation-Emphasis-Basic-Desaturate_Effect.html
Feature: Check OOXML(MS PowerPoint) support with Desaturate Basic Emphasis Animation Effect in AOO

  Background:
    Given I have an apache.org account to access the sample document

  Scenario: Verify Desaturate Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Desaturate0010.pptx" from svn
    And I play it in MS PowerPoint 2007
    Then I should see the animation effect
    When I open the same document in AOO
    Then it can be opened successfully
    When I play it in AOO
    Then it should display the same animation effect as in MS PowerPoint

# Source: AOOTest-1836_Animation-Emphasis-Basic-Darken_Effect.html
Feature: Check OOXML support for Darken Basic Emphasis Animation Effect in AOO

Background:
  Given I have an apache.org account to access the sample document

Scenario: Verify Darken Basic Emphasis Animation Effect in AOO
  Given I open the sample document FFCMS2007FFCSD_Animation_Darken0010.pptx in MS PowerPoint 2007
  When I play the presentation by the main menu or press F5
  Then I should see the animation effect
  And I open the presentation in AOO
  Then it can be opened successfully
  When I play it by the main menu or press F5
  Then it displays the same animation effect between MS PowerPoint and AOO Impress

# Source: AOOTest-318_CoreFunctionData_-Filter_-Advance_Filter.html
Feature: Core Function Data Filtering

  Background:
    Given I am on the Core Function Data page

  Scenario: Advance Filter functionality
    When I apply the Advance Filter with the following criteria:
      | Field                             | Value            |
      | Manual                            | Importance:     |
      |                                   | Test Focus:     |
      | Feature first available at which release: |                |
      |                                   | Testsuite set:  |
      | Requirements                      | None            |
    Then I should see the filtered results

# Source: AOOTest-1851_Animation-Emphasis-Basic-Lighten_Effect.html
Feature: Check OOXML support for Lighten Basic Emphasis Animation Effect in AOO

Background: 
  Given I have an apache.org account to access the sample document 

Scenario: Verify Lighten Basic Emphasis Animation Effect in AOO
  When I open the sample document "FFCMS2007FFCSD_Animation_Lighten0010.pptx" in MS PowerPoint 2007 from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis"
  And I play the presentation by the main menu or pressing F5
  Then I should see the animation effect as shown in "FFCMS2007FFCSD_Animation_Lighten0010.avi"
  
Scenario: Open the presentation in AOO
  When I open the same presentation in AOO
  Then it should open successfully
  
Scenario: Play the presentation in AOO
  When I play the presentation by the main menu or pressing F5 in AOO
  Then it should display the same animation effect as in MS PowerPoint

# Source: AOOTest-1838_Animation-Emphasis-Basic-Pluse_Effect.html
Feature: Check OOXML(MS PowerPoint) support for Pluse Basic Emphasis Animation Effect in AOO

Background: 
  Given I have an apache.org account
  And I have access to the sample document FFCMS2007FFCSD_Animation_FlashBulb0010.pptx from svn

Scenario: Verify Pluse Basic Emphasis Animation Effect in AOO
  Given I open the sample document in MS PowerPoint 2007
  When I play it by main menu or press F5
  Then I should see the animation effect

Scenario: Open document in AOO
  Given I open the sample document in AOO
  Then it should be opened successfully

Scenario: Play document in AOO
  Given I open the sample document in AOO
  When I play it by main menu or press F5
  Then it should display the same animation effect as in MS PowerPoint

# Source: AOOTest-1819_Animation-Emphasis-Basic-Blast_Effect.html
Feature: Check OOXML (MS PowerPoint) support with Blast Basic Emphasis Animation Effect in AOO

Background:
    Given the user has an apache.org account to get the sample document

Scenario: Verify Blast Basic Emphasis Animation Effect
    When the user opens the sample document FFCMS2007FFCSD_Animation_Blast0010.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    And the user plays it by main menu or presses F5
    Then the user should see the animation effect

    When the user opens the document in AOO
    Then it can be opened successfully

    When the user plays it by main menu or presses F5
    Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1820_Animation-Emphasis-Basic-Blink_Effect.html
Feature: Check OOXML (MS PowerPoint) Support for Blink Basic Emphasis Animation Effect

  Background:
    Given I have an apache.org account to access the sample document

  Scenario: Verify Blink Basic Emphasis Animation Effect in AOO
    When I open the sample document "FFCMS2007FFCSD_Animation_Blink0010.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    And I play the presentation by main menu or press F5
    Then I should see the animation effect
    When I open the same document in AOO
    Then it should be opened successfully
    When I play the presentation by main menu or press F5
    Then it should display the same animation effect as in MS PowerPoint

# Source: AOOTest-1821_Animation-Emphasis-Basic-Complementary_Color_Effect.html
Feature: Check OOXML (MS PowerPoint) support with Complementary Color Basic Emphasis Animation Effect in AOO

Background: 
  Given the user has an apache.org account to access the sample document

Scenario: Verify Complementary Color Basic Emphasis Animation Effect
  Given the user opens the sample document "FFCMS2007FFCSD_Animation_ComplementaryColor0010.pptx" from svn("https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis") in MS PowerPoint 2007
  When the user plays the presentation using the main menu or presses F5
  Then the animation effect should be displayed as shown in the attached screenshot "FFCMS2007FFCSD_Animation_ComplementaryColor0010.png"
  When the user opens the same document in AOO
  Then the document should be opened successfully
  When the user plays the presentation in AOO using the main menu or presses F5
  Then the animation effect should display the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1822_Animation-Emphasis-Basic-Fill_Color_Effect.html
Feature: Check OOXML support with Fill Color Basic Emphasis Animation Effect

  Background:
    Given I have an apache.org account to access the sample document

  Scenario: Verify Fill Color Basic Emphasis Animation Effect in AOO
    When I open the sample document "FFCMS2007FFCSD_Animation_ChangeFillColor0010.pptx" from SVN
    And I play it in MS PowerPoint 2007
    Then I should see the animation effect
    When I open the document in AOO
    Then it should open successfully
    When I play it in AOO
    Then the animation should display the same as in MS PowerPoint

# Source: AOOTest-1823_Animation-Emphasis-Basic-Line_Color_Effect.html
Feature: Check OOXML (MS PowerPoint) support with Line Color Basic Emphasis Animation Effect in AOO

Background:
  Given the user has an apache.org account to access the sample document

Scenario: Verify Line Color Basic Emphasis Animation Effect
  Given the user opens the sample document "FFCMS2007FFCSD_Animation_ChangeLineColor0020.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
  When the user plays the presentation using the main menu or presses F5
  Then the animation effect should play as expected

  Given the user opens the same document in AOO
  Then the document should open successfully

  When the user plays the presentation in AOO using the main menu or presses F5
  Then the animation effect should display the same as in MS PowerPoint

# Source: AOOTest-1824_Animation-Emphasis-Basic-Contrasting_Color_Effect.html
Feature: Check OOXML (MS PowerPoint) support with Contrasting Color Basic Emphasis Animation Effect in AOO

Background: 
  Given I have an apache.org account to access the sample document

Scenario: Verify animation effect in AOO
  Given I open the sample document "FFCMS2007FFCSD_Animation_ContrastingColor0010.pptx" from svn "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
  When I play the presentation using the main menu or by pressing F5
  Then I should see the animation effect as shown in the screenshot "FFCMS2007FFCSD_Animation_ContrastingColor0010.png"

Scenario: Open and play the presentation in AOO
  Given I open the document in AOO
  Then it can be opened successfully
  When I play it using the main menu or by pressing F5
  Then it displays the same animation effect as in MS PowerPoint

# Source: AOOTest-1910_Animation-Emphasis-Basic-Black_Color_Teeter_Effect.html
Feature: Black Color Teeter Basic Emphasis Animation Effect in AOO

  Background:
    Given I have an apache.org account to access sample documents

  Scenario: Check OOXML (MS PowerPoint) support for Black Color Teeter Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_Teeter0010.pptx" from the SVN repository
    And I play it using the main menu or by pressing F5
    Then I should see the animation effect as expected
    When I open the document in AOO
    Then it should open successfully
    When I play it using the main menu or by pressing F5
    Then it should display the same animation as in MS PowerPoint

# Source: AOOTest-1817_Animation-Emphasis-Basic-Style_Empahsis_Effect.html
Feature: Check OOXML support with Style Emphasis Basic Emphasis Animation Effect in AOO

  Background:
    Given I have an apache.org account to access the sample document

  Scenario: Verify animation effect for Style Emphasis Basic Emphasis Animation in AOO
    Given I open the sample document "FFCMS2007FFCSD_Animation_70.pptx" in MS PowerPoint 2007
    When I play the presentation by using the main menu or pressing F5
    Then I should see the animation effect

    Given I open the same document in AOO
    Then it can be opened successfully

    When I play the document by using the main menu or pressing F5
    Then it displays the same animation effect as in MS PowerPoint

# Source: AOOTest-1818_Animation-Emphasis-Basic-Wave_Effect.html
Feature: Check OOXML (MS PowerPoint) support with Wave Basic Emphasis Animation Effect in AOO

Background: 
  Given the user has an apache.org account to access sample documents 

Scenario: Verify Wave Basic Emphasis Animation Effect in AOO
  When the user opens the sample document FFCMS2007FFCSD_Animation_75.pptx in MS PowerPoint 2007
  And the user plays the presentation via the main menu or presses F5
  Then the user sees the animation effect 

  When the user opens the same document in AOO 
  Then it can be opened successfully 

  When the user plays the presentation in AOO via the main menu or presses F5
  Then it displays the same animation effect as in MS PowerPoint

# Source: AOOTest-1802_Animation-Emphasis-Basic-Bold_Reveal_Effect.html
Feature: Check OOXML Support for Bold Reveal Basic Emphasis Animation Effect

  Background:
    Given I have an Apache.org account to access sample documents

  Scenario: Verify Bold Reveal Basic Emphasis Animation Effect in AOO
    When I open the sample document "FFCMS2007FFCSD_Animation_65.pptx" from the provided SVN link in MS PowerPoint 2007
    And I play the presentation using the main menu or by pressing F5
    Then I should see the animation effect as shown in the attached screenshot "FFCMS2007FFCSD_Animation_65.png"
    When I open the same document in AOO
    Then it should open successfully
    When I play the presentation in AOO using the main menu or by pressing F5
    Then the display should be the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1785_Animation-Emphasis-Basic-Brush_Color_Effect.html
Feature: Check OOXML support for Brush Color Basic Emphasis Animation Effect in AOO

Background:
  Given I have an apache.org account to access the sample document

Scenario: Verify Brush Color Basic Emphasis Animation Effect
  When I open the sample document FFCMS2007FFCSD_Animation_35.pptx in MS PowerPoint 2007
  And I play it by main menu or press F5
  Then I should see the animation effect
  When I open the same document in AOO
  Then it should open successfully
  When I play it by main menu or press F5
  Then it should display the same animation effect as in MS PowerPoint

# Source: AOOTest-1779_Animation-Emphasis-Basic-Change_Font_Style_Effect.html
Feature: Change Font Style Basic Emphasis Animation Effect in AOO

  Background:
    Given I have an apache.org account to get the sample document

  Scenario: Verify OOXML support for Change Font Style Basic Emphasis Animation Effect
    When I open the sample document "FFCMS2007FFCSD_Animation_25.pptx" from the provided svn link
    Then I should be able to play the presentation in MS PowerPoint 2007
    And I should see the animation effect as shown in the attached screenshot "FFCMS2007FFCSD_Animation_25.jpg"
    
    When I open the same document in AOO
    Then it should be opened successfully

    When I play it in AOO
    Then it should display the same animation effect as in MS PowerPoint

# Source: AOOTest-1839_Animation-Emphasis-Basic-Color_Pluse_Effect.html
Feature: Check OOXML support for Color Pulse Basic Emphasis Animation Effect in AOO

Background: 
  Given I have an apache.org account to access the sample document

Scenario: Open and validate Color Pulse Basic Emphasis Animation Effect
  When I open the sample document FFCMS2007FFCSD_Animation_Flicker0010.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
  Then I should be able to play it by main menu or press F5 and see the animation effect
  When I open the same document in AOO
  Then it should be opened successfully
  When I play it by main menu or press F5
  Then it should display the same animation effect as in MS PowerPoint

# Source: AOOTest-1840_Animation-Emphasis-Basic-Fold_Effect.html
Feature: Check OOXML(MS PowerPoint) support with Fold Basic Emphasis Animation Effect in AOO

Background:
  Given I have an apache.org account to access sample documents

Scenario: Verify Fold Basic Emphasis Animation Effect in AOO
  When I open the sample document "FFCMS2007FFCSD_Animation_Fold0010.pptx" from svn
  Then the document should open successfully in MS PowerPoint 2007
  And I play the presentation by pressing F5
  Then I should see the Fold Basic Emphasis Animation Effect
  When I open the document in AOO
  Then it can be opened successfully
  When I play the presentation in AOO by pressing F5
  Then it should display the same animation effect as in MS PowerPoint

# Source: AOOTest-1784_Animation-Emphasis-Basic-Bold_Flash_Effect.html
Feature: Check OOXML(MS PowerPoint) support for Bold Flash Basic Emphasis Animation Effect in AOO

Background:
  Given I have an apache.org account
  And I have access to the sample document FFCMS2007FFCSD_Animation_30.pptx from the specified SVN repository

Scenario: Verify animation effect in MS PowerPoint and AOO Impress
  When I open the sample document in MS PowerPoint 2007
  And I play the presentation using the main menu or by pressing F5
  Then I should see the animation effect as shown in the attached screenshot FFCMS2007FFCSD_Animation_30.png

Scenario: Verify document opening and playback in AOO
  When I open the sample document in AOO
  Then it should open successfully
  When I play the presentation using the main menu or by pressing F5
  Then it should display the same animation effect as in MS PowerPoint

# Source: AOOTest-1778_Animation-Emphasis-Basic-Change_Font_Effect.html
Feature: Check OOXML(MS PowerPoint) support with feature Change Font Basic Emphasis Animation Effect in AOO

Background:
  Given I have an apache.org account to get the sample document

Scenario: Verify Animation Effect in AOO
  Given I open the sample document "FFCMS2007FFCSD_Animation_10.pptx" from svn
  When I play the presentation in MS PowerPoint 2007
  Then I should see the Animation Effect
  When I open the presentation in AOO
  Then it should open successfully
  When I play the presentation in AOO
  Then it should display the same animation as in MS PowerPoint
  And I note the importance of the manual

# Source: AOOTest-1786_Animation-Emphasis-Basic-Underline_Effect.html
Feature: Check OOXML(MS PowerPoint) support with Underline Basic Emphasis Animation Effect in AOO

Background: 
  Given I have an apache.org account to access sample documents

Scenario: Validate Underline Basic Emphasis Animation Effect in AOO
  Given I open the sample document "FFCMS2007FFCSD_Animation_40.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
  When I play the presentation using the main menu or by pressing F5
  Then I should see the animation effect as shown in "FFCMS2007FFCSD_Animation_40.png"
  
  Given I open the sample document in AOO
  Then it can be opened successfully
  
  When I play the presentation in AOO using the main menu or by pressing F5
  Then it displays the same animation effect as in MS PowerPoint

# Source: AOOTest-1787_Animation-Emphasis-Basic-Object_Color_Effect.html
Feature: Check OOXML support with Object Color Basic Emphasis Animation Effect

Background:
  Given I have an apache.org account
  And I have access to the sample document FFCMS2007FFCSD_Animation_45.pptx

Scenario: Verify Object Color Basic Emphasis Animation Effect in AOO
  When I open the sample document in MS PowerPoint 2007
  And I play the presentation by main menu or press F5
  Then I should see the animation effect

Scenario: Open presentation in AOO
  When I open the same document in AOO
  Then it can be opened successfully

Scenario: Play presentation in AOO
  When I play the presentation in AOO by main menu or press F5
  Then it should display the same animation effect as in MS PowerPoint

# Source: AOOTest-1777_Animation-Emphasis-Basic-Font_Color_Effect.html
Feature: Check OOXML (MS PowerPoint) support with Font Color Basic Emphasis Animation Effect in AOO

Background: 
  Given I have an apache.org account to access the sample document

Scenario: Verify Font Color Basic Emphasis Animation Effect
  Given I open the sample document "FFCMS2007FFCSD_Animation_15.pptx" from the SVN repository
  When I play the document in MS PowerPoint 2007
  Then I should see the animation effect
  When I open the same document in AOO
  Then it should be opened successfully
  When I play the document in AOO
  Then the display should be the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1771_Animation-Emphasis-Basic-Change_Font_Size_Effect.html
Feature: Check OOXML (MS PowerPoint) support with Change Font Size Basic Emphasis Animation Effect in AOO

Background:
  Given I have an apache.org account to access the sample document

Scenario: Verify Change Font Size Basic Emphasis Animation Effect
  Given I open the sample document "FFCMS2007FFCSD_Animation_20.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
  When I play the document using the main menu or pressing F5
  Then I should see the animation effect as shown in the attached screenshot "FFCMS2007FFCSD_Animation_20.jpg"
  
  Given I open the document in AOO
  Then it can be opened successfully
  
  When I play the document by main menu or pressing F5
  Then it displays the same animation effect between MS PowerPoint and AOO Impress
  
  And I document the importance of this feature

# Source: AOOTest-1789_Animation-Emphasis-Basic-Grow_with_Color_Effect.html
Feature: Check OOXML support with Grow with Color Basic Emphasis Animation Effect in AOO

Background:
  Given I have an apache.org account to access the sample document

Scenario: Verify animation effect in MS PowerPoint
  Given I open the sample document "FFCMS2007FFCSD_Animation_55.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
  When I play the document by clicking the main menu or pressing F5
  Then I should see the animation effect

Scenario: Verify document opening in AOO
  Given I open the sample document "FFCMS2007FFCSD_Animation_55.pptx" in AOO
  Then it should be opened successfully

Scenario: Verify animation effect in AOO Impress
  Given I open the sample document "FFCMS2007FFCSD_Animation_55.pptx" in AOO
  When I play the document by clicking the main menu or pressing F5
  Then it should display the same animation effect as in MS PowerPoint

# Source: AOOTest-178_PureText-Bold,Italic.html
Feature: Check OOXML(MS PowerPoint) support with Grow with Color Basic Emphasis Animation Effect in AOO

Background: 
  Given the user has an apache.org account to get the sample document

Scenario: Verify animation effect in AOO
  When the user opens the sample document "FFCMS2007FFCSD_Animation_55.pptx" in MS PowerPoint 2007
  And plays the presentation using the main menu or by pressing F5
  Then the animation effect should be displayed
  When the user opens the same document in AOO
  Then it should be opened successfully
  When the user plays it using the main menu or by pressing F5
  Then the animation effect should be the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1790_Animation-Emphasis-Basic-Shimmer_Effect.html
Feature: Check OOXML(MS PowerPoint) support with Shimmer Basic Emphasis Animation Effect in AOO

Background:
  Given the user has an apache.org account to access sample documents

Scenario: Verify animation effect in AOO
  Given the sample document "FFCMS2007FFCSD_Animation_60.pptx" is opened in MS PowerPoint 2007 from the specified SVN link
  When the user plays the document from the main menu or presses F5
  Then the animation effect should be displayed as expected

Scenario: Open the document in AOO
  Given the sample document "FFCMS2007FFCSD_Animation_60.pptx" is opened in AOO
  Then it can be opened successfully

Scenario: Play the document in AOO
  Given the document is opened in AOO
  When the user plays it from the main menu or presses F5
  Then it displays the same animation effect as in MS PowerPoint

# Source: AOOTest-1788_Animation-Emphasis-Basic-Color_Wave_Effect.html
Feature: Check OOXML support with Color Wave Basic Emphasis Animation Effect in AOO

Background:
  Given I have an apache.org account to access the sample document

Scenario: Verify Color Wave Basic Emphasis Animation Effect
  Given I open the sample document "FFCMS2007FFCSD_Animation_50.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
  When I play the presentation by main menu or press F5
  Then I should see the animation effect as shown in the attached screenshot "FFCMS2007FFCSD_Animation_50.png"
  
  Given I open the same document in AOO
  Then it can be opened successfully
  
  When I play it by main menu or press F5
  Then it should display the same animation effect as in MS PowerPoint

