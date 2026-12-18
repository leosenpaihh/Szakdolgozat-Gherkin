# Cluster: 189
# AI: OPENAI
# Tesztesetek száma: 7

# Source: AOOTest-1914_Animation-Emphasis-Basic-Vertical_Highlight_Effect.html
Feature: Check OOXML support with Vertical Highlight Basic Emphasis Animation Effect in AOO

Background:
  Given I have an apache.org account to get the sample document

Scenario: Verify Vertical Highlight Basic Emphasis Animation Effect
  Given I open the sample document FFCMS2007FFCSD_Animation_VerticalGrow0010.pptx from svn "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
  When I play it by main menu or press F5
  Then I should see the animation effect as expected
  
  Given I open it in AOO
  Then it can be opened successfully
  
  When I play it by main menu or press F5
  Then it displays the same between MS PowerPoint and AOO Impress

# Source: AOOTest-1849_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Huge_Amount_Effect.html
Feature: Check OOXML (MS PowerPoint) support for Grow/Shrink Vertical Direction Huge Amount Basic Emphasis Animation Effect

  Background:
    Given I have an apache.org account
    And I have access to the sample document

  Scenario: Verify animation effect in MS PowerPoint and AOO
    Given I open the sample document "FFCMS2007FFCSD_Animation_GrowShrink0140.pptx" from svn
    When I play it by main menu or press F5
    Then I should see the animation effect in MS PowerPoint
    And I open the same document in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5 in AOO
    Then it displays the same animation effect as in MS PowerPoint

# Source: AOOTest-1848_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Larger_Amount_Effect.html
Feature: Check OOXML Support for Grow/Shrink Vertical Direction Larger Amount Emphasis Animation Effect

Background:
  Given I have an apache.org account
  And I have access to the sample document FFCMS2007FFCSD_Animation_GrowShrink0130.pptx

Scenario: Verify animation effect in MS PowerPoint
  When I open the sample document in MS PowerPoint 2007
  And I play the presentation by pressing F5
  Then I should see the Grow/Shrink Vertical Direction Larger Amount Basic Emphasis Animation Effect

Scenario: Verify document opens in AOO
  When I open the sample document in AOO
  Then it should be opened successfully

Scenario: Verify animation effect in AOO
  When I play the presentation in AOO by pressing F5
  Then the animation effect should display the same as in MS PowerPoint

# Source: AOOTest-1847_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Tiny_Amount_Effect.html
Feature: Check OOXML (MS PowerPoint) support with Grow/Shrink Vertical Direction Tiny Amount Basic Emphasis Animation Effect in AOO

Background: 
  Given I have an apache.org account
  And I have the sample document FFCMS2007FFCSD_Animation_GrowShrink0120.pptx from svn at https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis

Scenario: Verify animation effect in MS PowerPoint
  When I open the sample document in MS PowerPoint 2007
  And I play it using the main menu or by pressing F5
  Then I should see the animation effect

Scenario: Verify document opening in AOO
  When I open the sample document in AOO
  Then it should open successfully

Scenario: Verify animation effect in AOO
  When I play the document in AOO using the main menu or by pressing F5
  Then it should display the same animation effect as in MS PowerPoint

# Source: AOOTest-1845_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Smaller_Amount_Effect.html
Feature: Check OOXML(MS PowerPoint) support with Grow/Shrink Vertical Direction Smaller Amount Basic Emphasis Animation Effect

  Background: 
    Given a valid apache.org account to get the sample document

  Scenario: Validate animation effect in AOO
    When I open the sample document "FFCMS2007FFCSD_Animation_GrowShrink0110.pptx" from svn
    And I play it in MS PowerPoint 2007
    Then I should see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it in AOO
    Then it displays the same animation effect as in MS PowerPoint

# Source: AOOTest-1841_Animation-Emphasis-Basic-Grow_Shrink_Both_Direction_Tiny_Amount_Effect.html
Feature: Check OOXML (MS PowerPoint) support with Grow/Shrink Both Direction Tiny Amount Basic Emphasis Animation Effect in AOO

Background:
  Given I have an apache.org account to get a sample document

Scenario: Verify Grow/Shrink Both Direction Tiny Amount Animation Effect
  When I open the sample document FFCMS2007FFCSD_Animation_GrowShrink0010.pptx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007
  And I play it by main menu or press F5
  Then I should see the animation effect
  When I open the same document in AOO
  Then it should be opened successfully
  When I play it by main menu or press F5
  Then it should display the same animation as in MS PowerPoint

# Source: AOOTest-1850_Animation-Emphasis-Basic-Grow_Shrink_Vertical_Direction_Effect.html
Feature: Check OOXML (MS PowerPoint) support with Grow/Shrink Vertical Direction Basic Emphasis Animation Effect in AOO

Background: 
  Given I have an apache.org account to access the sample document

Scenario: Verify Grow/Shrink Vertical Direction Basic Emphasis Animation Effect
  Given I open the sample document "FFCMS2007FFCSD_Animation_GrowShrink0150.pptx" from svn
  When I play the document in MS PowerPoint 2007
  Then I see the animation effect

Scenario: Open the document in AOO
  Given I have opened the sample document "FFCMS2007FFCSD_Animation_GrowShrink0150.pptx" in AOO
  Then it can be opened successfully

Scenario: Play the document in AOO
  Given I have opened the document in AOO
  When I play it by main menu or press F5
  Then it displays the same animation effect as in MS PowerPoint

