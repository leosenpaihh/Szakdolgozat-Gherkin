# Csoport: 26
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1818_Animation-Emphasis-Basic-Wave_Effect.html
# Teszt: AOOTest-387_Data_-_Validity_-_Criteria_-Time.html
# Teszt: AOOTest-1792_TextWrapping.html

Feature: Check OOXML support and data validity in AOO

  Background:
    Given I have an apache.org account

  Scenario: Check Wave Basic Emphasis Animation Effect in AOO
    Given I open the sample document "FFCMS2007FFCSD_Animation_75.pptx" in MS PowerPoint 2007 from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis"
    When I play the document by main menu or press F5
    Then I see the animation effect
    Given I open the document in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Validate time input in AOO
    Given I create a new sheet and select a cell range
    When I click menu 'Data - Validity' and select the Criteria tab
    And I select 'Time' from 'Allow'
    And I select 'Error Alert' tab, check 'Show error message when invalid values are entered', input some messages in 'Error message' and click ok
    Then the validity dialog is closed
    When I input '27:00' in the range and press 'Enter'
    Then there is no message dialog
    When I input '21:00' in the range and press 'Enter'
    Then there is no message dialog
    When I input '1.125' in the range and press 'Enter'
    Then there is no message dialog
    When I input '0.875' in the range and press 'Enter'
    Then there is no message dialog
    When I input '03:00:01' in the range and press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the time input is not accepted
    When I input '20:59:59' in the range and press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the time input is not accepted
    When I input '1.126' in the range and press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the number input is not accepted
    When I input '0.874' in the range and press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the number input is not accepted
    When I input letters in the range and press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the letters input is not accepted
    When I input '24:00' in the range and press 'Enter'
    Then there is no message dialog
    When I input '12:00' in the range and press 'Enter'
    Then a stop message dialog appears
    When I press 'Enter'
    Then the time input is not accepted

  Scenario: Check text wrapping in Cell Style in AOO
    Given I open the sample document "MS2007FFCSC_CellStyle_TextWrapping.xlsx" in MS Excel 2007 from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/"
    When I open it in AOO
    Then it can be opened successfully
    When I check the Cell's text wrapping
    Then it displays the same between MS Excel and AOO Calc
