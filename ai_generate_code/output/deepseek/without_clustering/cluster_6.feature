# Cluster: 6
# AI: DEEPSEEK
# Tesztesetek száma: 29

# Source: AOOTest-1837_Animation-Emphasis-Basic-Desaturate_Effect.html
Feature: Animation Emphasis Basic Desaturate Effect

Scenario: Check OOXML MS PowerPoint support with feature Desaturate Basic Emphasis Animation Effect in AOO
  Given Need apache.org account to get sample document
  When Open the sample document FFCMS2007FFCSD_Animation_Desaturate0010.pptx from svn in MS PowerPoint 2007, play it by main menu or press F5 and see animation effect
  And Open it in AOO
  Then It can be opened successfully
  When Play it by main menu or press F5
  Then It displays same between MS PowerPoint and AOO Impress

# Source: AOOTest-1836_Animation-Emphasis-Basic-Darken_Effect.html
Feature: Check OOXML MS PowerPoint support with feature Darken Basic Emphasis Animation Effect in AOO

  Background:
    Given an apache.org account is available to get the sample document

  Scenario: Verify Darken Basic Emphasis Animation Effect with OOXML
    When Open the sample document FFCMS2007FFCSD_Animation_Darken0010.pptx from svn in MS PowerPoint 2007, play it by main menu or press F5 and see animation effect
    Then Open it in AOO
    And It can be opened successfully
    When Play it by main menu or press F5
    Then It displays same between MS PowerPoint and AOO Impress

# Source: AOOTest-318_CoreFunctionData_-Filter_-Advance_Filter.html
Feature: Core Function Data Filter Advance Filter

Scenario: Verify core function data advanced filter
  Given the user is on the Core Function Data filter page
  When the user opens the Advance Filter
  Then the Importance field should be available with the Manual option
  And the Test Focus field should be available
  And the field for Feature first available at which release should be available
  And the Testsuite set field should be available
  And the Requirements field should show None

# Source: AOOTest-1851_Animation-Emphasis-Basic-Lighten_Effect.html
Feature: Animation Emphasis Basic Lighten Effect

Scenario: Verify OOXML MS PowerPoint support for Lighten Basic Emphasis Animation Effect in AOO
Given apache.org account is available to get sample document
When the sample document FFCMS2007FFCSD_Animation_Lighten0010.pptx is opened from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
And it is played by main menu or by pressing F5
Then the animation effect is displayed as shown in the attached screenshot FFCMS2007FFCSD_Animation_Lighten0010.avi
When the sample document is opened in AOO
Then it can be opened successfully
When it is played by main menu or by pressing F5 in AOO
Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1838_Animation-Emphasis-Basic-Pluse_Effect.html
Feature: OOXML MS PowerPoint support for Pulse Basic Emphasis Animation Effect in AOO

Scenario: Verify Pulse Basic Emphasis Animation Effect from MS PowerPoint 2007 in AOO Impress
Given an apache.org account is available to get the sample document
And the sample document FFCMS2007FFCSD_Animation_FlashBulb0010.pptx is retrieved from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis
When the sample document is opened in MS PowerPoint 2007
And it is played by main menu or by pressing F5
Then the Pulse Basic Emphasis animation effect is observed as shown in the attached screenshot FFCMS2007FFCSD_Animation_FlashBulb0010.avi
When the same document is opened in AOO
Then it can be opened successfully
When it is played by main menu or by pressing F5
Then it displays the same animation effect between MS PowerPoint and AOO Impress

# Source: AOOTest-1819_Animation-Emphasis-Basic-Blast_Effect.html
Feature: OOXML MS PowerPoint Blast Basic Emphasis Animation Effect Support

  Scenario: Verify Blast Basic Emphasis Animation Effect in AOO Impress
    Given apache.org account is available to get sample document
    When Open the sample document FFCMS2007FFCSD_Animation_Blast0010.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007, Play it by main menu (or press F5) and See animation effect (see attached screenshot: FFCMS2007FFCSD_Animation_Blast0010.png)
    Then Open it in AOO
    And It can be opened successfully
    When Play it by main menu(or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

# Source: AOOTest-1820_Animation-Emphasis-Basic-Blink_Effect.html
Feature: Animation Emphasis Basic Blink Effect

Scenario: Check OOXML support for Blink Basic Emphasis Animation Effect
  Given user has an apache.org account to get the sample document
  When user opens the sample document FFCMS2007FFCSD_Animation_Blink0010.pptx from svn in MS PowerPoint 2007
  And user plays it by main menu or presses F5
  Then user sees the animation effect
  When user opens it in AOO
  Then it can be opened successfully
  When user plays it by main menu or presses F5
  Then it displays same between MS PowerPoint and AOO Impress

# Source: AOOTest-1821_Animation-Emphasis-Basic-Complementary_Color_Effect.html
Feature: Complementary Color Basic Emphasis Animation Effect

  Scenario: Verify OOXML support for Complementary Color Basic Emphasis Animation Effect in AOO
    Given an apache.org account is available to get the sample document
    When the sample document FFCMS2007FFCSD_Animation_ComplementaryColor0010.pptx is opened from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    And it is played by main menu or by pressing F5 in MS PowerPoint 2007
    Then the animation effect is displayed as shown in the attached screenshot FFCMS2007FFCSD_Animation_ComplementaryColor0010.png
    When the same document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or by pressing F5 in AOO
    Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1822_Animation-Emphasis-Basic-Fill_Color_Effect.html
Feature: Animation Emphasis Basic Fill Color Effect

Scenario: Check OOXML support with Fill Color Basic Emphasis Animation Effect in AOO
  Given an apache.org account is available to get the sample document
  When the sample document FFCMS2007FFCSD_Animation_ChangeFillColor0010.pptx is opened from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
  And it is played by main menu or by pressing F5
  Then the animation effect is visible as shown in the attached screenshot FFCMS2007FFCSD_Animation_ChangeFillColor0010.png
  When the same document is opened in AOO
  Then it can be opened successfully
  When it is played by main menu or by pressing F5
  Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1823_Animation-Emphasis-Basic-Line_Color_Effect.html
Feature: OOXML Line Color Basic Emphasis Animation Effect Support

  Scenario: Verify Line Color Basic Emphasis Animation Effect in AOO
    Given an apache.org account is available to get the sample document
    When the sample document FFCMS2007FFCSD_Animation_ChangeLineColor0020.pptx is opened from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    And the presentation is played by main menu or by pressing F5
    Then the animation effect is visible as shown in the attached screenshot FFCMS2007FFCSD_Animation_ChangeLineColor0020.avi
    When the document is opened in AOO
    Then it can be opened successfully
    When the presentation is played by main menu or by pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1824_Animation-Emphasis-Basic-Contrasting_Color_Effect.html
Feature: Animation Emphasis Basic Contrasting Color Effect

Scenario: Check OOXML support for Basic Contrasting Color Emphasis Animation Effect
  Given Need apache.org account to get sample document
  When Open the sample document FFCMS2007FFCSD_Animation_ContrastingColor0010.pptx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007, play it by main menu (or press F5) and see animation effect (see attached screenshot: FFCMS2007FFCSD_Animation_ContrastingColor0010.png)
  And Open it in AOO
  Then It can be opened successfully
  When Play it by main menu (or press F5)
  Then It displays same between MS PowerPoint and AOO Impress

# Source: AOOTest-1910_Animation-Emphasis-Basic-Black_Color_Teeter_Effect.html
Feature: Black Color Teeter Basic Emphasis Animation Effect

Scenario: Verify Black Color Teeter Basic Emphasis Animation Effect in AOO
Given an apache.org account is available to get the sample document
When the sample document FFCMS2007FFCSD_Animation_Teeter0010.pptx is opened from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
And it is played by main menu (or press F5)
Then the animation effect is displayed as shown in the attached FFCMS2007FFCSD_Animation_Teeter0010.avi
When the same document is opened in AOO
Then it can be opened successfully
When it is played by main menu (or press F5)
Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1817_Animation-Emphasis-Basic-Style_Empahsis_Effect.html
Feature: AOOTest-1817 Animation Emphasis Basic Style Effect

Scenario: Check OOXML MS PowerPoint support with Style Emphasis Basic Emphasis Animation Effect in AOO
  Given the test requires an apache.org account to get the sample document
  When I open the sample document FFCMS2007FFCSD_Animation_ 70.pptx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
  And I play it by main menu or press F5
  Then I see the animation effect as shown in the attached screenshot FFCMS2007FFCSD_Animation_70.avi
  When I open it in AOO
  Then it can be opened successfully
  When I play it by main menu or press F5
  Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1818_Animation-Emphasis-Basic-Wave_Effect.html
Feature: AOOTest-1818 Animation Emphasis Basic Wave Effect

Scenario: Check OOXML MS PowerPoint support with Wave Basic Emphasis Animation Effect in AOO
Given an apache.org account is needed to get the sample document
When I open the sample document FFCMS2007FFCSD_Animation_75.pptx from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis in MS PowerPoint 2007
And I play it by main menu or press F5
Then I see the animation effect as shown in the attached screenshot FFCMS2007FFCSD_Animation_75.png
When I open it in AOO
Then it can be opened successfully
When I play it by main menu or press F5
Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1802_Animation-Emphasis-Basic-Bold_Reveal_Effect.html
Feature: Bold Reveal Basic Emphasis Animation Effect in AOO

Scenario: Check OOXML support for Bold Reveal Basic Emphasis Animation Effect
Given an apache.org account is available to get the sample document
When the sample document FFCMS2007FFCSD_Animation_65.pptx is opened from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis in MS PowerPoint 2007 and played by main menu or by pressing F5
Then the animation effect should be visible as shown in the attached screenshot FFCMS2007FFCSD_Animation_65.png
When the sample document is opened in AOO
Then it can be opened successfully
When it is played by main menu or by pressing F5
Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1785_Animation-Emphasis-Basic-Brush_Color_Effect.html
Feature: Brush Color Basic Emphasis Animation Effect

  Scenario: Check OOXML support for Brush Color Basic Emphasis Animation Effect
    Given an apache.org account is available to get the sample document
    When the sample document FFCMS2007FFCSD_Animation_35.pptx is opened from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    And it is played by main menu or by pressing F5
    Then the animation effect is displayed as shown in the attached screenshot FFCMS2007FFCSD_Animation_35.png
    When the document is opened in AOO
    Then it can be opened successfully
    When it is played by main menu or by pressing F5
    Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1779_Animation-Emphasis-Basic-Change_Font_Style_Effect.html
Feature: Animation Emphasis Basic Change Font Style Effect

Scenario: Verify OOXML MS PowerPoint support for Change Font Style Basic Emphasis Animation Effect in AOO
  Given an apache.org account is available to get the sample document
  When the sample document FFCMS2007FFCSD_Animation_25.pptx is opened in MS PowerPoint 2007 from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis
  And it is played by main menu or by pressing F5 in MS PowerPoint 2007
  Then the animation effect is displayed as shown in the attached screenshot FFCMS2007FFCSD_Animation_25.jpg
  When the same document is opened in AOO
  Then it can be opened successfully
  When it is played by main menu or by pressing F5 in AOO Impress
  Then it displays the same between MS PowerPoint and AOO Impress
  And the result is verified manually
  And importance is recorded

# Source: AOOTest-1839_Animation-Emphasis-Basic-Color_Pluse_Effect.html
Feature: OOXML Color Pulse Basic Emphasis Animation Effect Support

Scenario: Verify Color Pulse Basic Emphasis Animation Effect in AOO Impress
Given an apache.org account is available to get the sample document
And the sample document FFCMS2007FFCSD_Animation_Flicker0010.pptx is obtained from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis
When the sample document is opened in MS PowerPoint 2007
And it is played by main menu or by pressing F5
Then the animation effect is verified against the attached screenshot FFCMS2007FFCSD_Animation_Flicker0010.png
When the sample document is opened in AOO
Then it can be opened successfully
When it is played by main menu or by pressing F5
Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1840_Animation-Emphasis-Basic-Fold_Effect.html
Feature: Animation Emphasis Basic Fold Effect

  Scenario: Check OOXML support with Fold Basic Emphasis Animation Effect in AOO
    Given apache.org account to get sample document
    When Open the sample document FFCMS2007FFCSD_Animation_Fold0010.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
    And Play it by main menu (or press F5)
    Then See animation effect (see attached screenshot: FFCMS2007FFCSD_Animation_Fold0010.avi)
    When Open it in AOO
    Then It can be opened successfully
    When Play it by main menu(or press F5)
    Then It displays same between MS PowerPoint and AOO Impress

# Source: AOOTest-1784_Animation-Emphasis-Basic-Bold_Flash_Effect.html
Feature: AOOTest-1784 Animation Emphasis Basic Bold Flash Effect

Scenario: Verify OOXML MS PowerPoint Bold Flash Basic Emphasis Animation Effect in AOO
Given an apache.org account is available to get the sample document
When I open the sample document FFCMS2007FFCSD_Animation_ 30.pptx from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis in MS PowerPoint 2007
And I play it by main menu or press F5
And I see the animation effect as shown in the attached screenshot FFCMS2007FFCSD_Animation_ 30.png
When I open it in AOO
Then it can be opened successfully
When I play it by main menu or press F5
Then it displays the same between MS PowerPoint and AOO Impress
And the test is performed manually with importance and test focus considered

# Source: AOOTest-1778_Animation-Emphasis-Basic-Change_Font_Effect.html
Feature: Change Font Basic Emphasis Animation Effect in AOO

Scenario: Verify OOXML MS PowerPoint support for Change Font Basic Emphasis Animation Effect
  Given an Apache.org account is available to get the sample document
  When I open the sample document FFCMS2007FFCSD_Animation_10.pptx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
  And I play it by main menu or press F5
  Then I see the Animation Effect as shown in attached screenshot FFCMS2007FFCSD_Animation_10.png
  When I open it in AOO
  Then it can be opened successfully
  When I play it by main menu or press F5
  Then it displays the same between MS PowerPoint and AOO Impress
  And I perform the manual verification with Importance noted

# Source: AOOTest-1786_Animation-Emphasis-Basic-Underline_Effect.html
Feature: OOXML Underline Basic Emphasis Animation Effect Support

Scenario: Verify Underline Basic Emphasis Animation Effect in AOO
Given an apache.org account is available to get the sample document
When the sample document FFCMS2007FFCSD_Animation_40.pptx is opened from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis in MS PowerPoint 2007
And it is played by main menu or by pressing F5
Then the animation effect is displayed as shown in the attached screenshot FFCMS2007FFCSD_Animation_40.png
When the document is opened in AOO
Then it can be opened successfully
When it is played by main menu or by pressing F5
Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1787_Animation-Emphasis-Basic-Object_Color_Effect.html
Feature: Object Color Basic Emphasis Animation Effect support in OOXML

Scenario: Verify OOXML support for Object Color Basic Emphasis Animation Effect
Given an apache.org account to get the sample document
When opening the sample document FFCMS2007FFCSD_Animation_45.pptx from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis in MS PowerPoint 2007
And playing it by main menu or pressing F5
Then the animation effect is visible as shown in the attached screenshot FFCMS2007FFCSD_Animation_45.png
When opening it in AOO
Then it can be opened successfully
When playing it by main menu or pressing F5
Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1777_Animation-Emphasis-Basic-Font_Color_Effect.html
Feature: Font Color Basic Emphasis Animation Effect support in OOXML documents

Scenario: Verify Font Color Basic Emphasis Animation Effect in OOXML document
Given an apache.org account is available to get the sample document
When I open the sample document "FFCMS2007FFCSD_Animation_15.pptx" from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
And I play it by main menu (or press F5)
Then I should see the animation effect (see attached screenshot: FFCMS2007FFCSD_Animation_15.png)
When I open it in AOO
Then it can be opened successfully
When I play it by main menu (or press F5)
Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1771_Animation-Emphasis-Basic-Change_Font_Size_Effect.html
Feature: Change Font Size Basic Emphasis Animation Effect

Scenario: Verify OOXML MS PowerPoint support for Change Font Size Basic Emphasis Animation Effect in AOO
Given an apache.org account is available to get the sample document
When the sample document FFCMS2007FFCSD_Animation_20.pptx is opened in MS PowerPoint 2007 from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis
And it is played by main menu or by pressing F5
Then the animation effect is displayed as shown in the attached screenshot FFCMS2007FFCSD_Animation_20.jpg
When the same document is opened in AOO
Then it can be opened successfully
When it is played by main menu or by pressing F5
Then it displays the same between MS PowerPoint and AOO Impress
And manual verification confirms the importance

# Source: AOOTest-1789_Animation-Emphasis-Basic-Grow_with_Color_Effect.html
Feature: OOXML Grow with Color Basic Emphasis Animation Effect Support

Scenario: Verify Grow with Color Basic Emphasis Animation Effect in AOO Impress
  Given an apache.org account is available to get the sample document
  And the sample document FFCMS2007FFCSD_Animation_55.pptx is downloaded from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis
  When the sample document FFCMS2007FFCSD_Animation_55.pptx is opened in MS PowerPoint 2007
  And it is played by main menu or by pressing F5
  Then the animation effect is observed as shown in the attached screenshot FFCMS2007FFCSD_Animation_55.png
  When the sample document is opened in AOO
  Then it can be opened successfully
  When it is played by main menu or by pressing F5
  Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-178_PureText-Bold,Italic.html
Feature: Check OOXML (MS PowerPoint) support with Grow with Color Basic Emphasis Animation Effect

Scenario: Verify Grow with Color Basic Emphasis Animation Effect in AOO Impress

Given an apache.org account is available to get the sample document
And the sample document FFCMS2007FFCSD_Animation_55.pptx is retrieved from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis
When the sample document is opened in MS PowerPoint 2007
And it is played by main menu or by pressing F5
Then the animation effect is displayed as shown in the attached screenshot FFCMS2007FFCSD_Animation_55.png
When the same document is opened in AOO
Then it opens successfully
When it is played by main menu or by pressing F5
Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1790_Animation-Emphasis-Basic-Shimmer_Effect.html
Feature: Shimmer Basic Emphasis Animation Effect OOXML support

Scenario: Verify Shimmer Basic Emphasis Animation Effect from MS PowerPoint 2007 in AOO
Given an apache.org account is available to get the sample document
When the sample document FFCMS2007FFCSD_Animation_ 60.pptx is opened from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
And it is played by main menu or by pressing F5
Then the animation effect is displayed as shown in the attached screenshot FFCMS2007FFCSD_Animation_60.png
When the same document is opened in AOO
Then it can be opened successfully
When it is played by main menu or by pressing F5
Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1788_Animation-Emphasis-Basic-Color_Wave_Effect.html
Feature: Animation Emphasis Basic Color Wave Effect

Scenario: Check OOXML MS PowerPoint support with Color Wave Basic Emphasis Animation Effect in AOO
Given apache.org account is available to get sample document
When Open the sample document FFCMS2007FFCSD_Animation_50.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007, play it by main menu (or press F5) and see animation effect (see attached screenshot: FFCMS2007FFCSD_Animation_50.png)
And Open it in AOO
Then It can be opened successfully
When Play it by main menu (or press F5)
Then It displays same between MS PowerPoint and AOO Impress

