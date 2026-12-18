# Csoport: 42
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1882_Animation-Emphasis-Basic-Spin_CounterClockwise_Direction_Effect.html
# Teszt: AOOTest-386_Data_-_Validity_-_Criteria_-Text_length_-greater_than_or_equal_00065.html

Feature: AOO Test Cases

Background:
  Given I have an apache.org account

Scenario: Check Spin CounterClockwise Direction Basic Emphasis Animation Effect in AOO
  Given I open the sample document "FFCMS2007FFCSD_Animation_Spin0100.pptx" from svn "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
  When I play it by main menu or press F5
  Then I see the animation effect
  When I open it in AOO
  Then it can be opened successfully
  When I play it by main menu or press F5
  Then it displays same between MS PowerPoint and AOO Impress

Scenario: Validate text length criteria
  Given I create a new spreadsheet
  When I select a cell range and click menu 'Data -> Validity'
  And I select the Criteria tab
  And I select 'Text length' from 'Allow'
  And I select 'Error Alert' tab
  And I check 'Show error message when invalid values are entered'
  And I input some messages in 'Error message'
  And I click ok
  Then the validity dialog is closed
  When I input 15 letters in the range and press 'Enter'
  Then there is no message dialog
  When I input 10 letters in the range and press 'Enter'
  Then there is no message dialog
  When I input 9 letters in the range and press 'Enter'
  Then a stop message dialog appears
  When I press 'Enter'
  Then the text I input is not accepted
  When I input a blank in the range and press 'Enter'
  Then a stop message dialog appears
  When I press 'Enter'
  Then the text I input is not accepted
