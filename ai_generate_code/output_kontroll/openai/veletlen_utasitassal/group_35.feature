# Csoport: 35
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1776_Text_Direction.html
# Teszt: AOOTest-2026_Text_Input_Field-No_Field_Names_for_Input_Fields.html

Feature: Check Text Direction in AOO with OOXML Support

  Background:
    Given I have an apache.org account
    And I have a sample document MS2007FFCSC_CellStyle_TextDirection.xlsx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Excel_2007/cell_style/)
    
  Scenario Outline: Verify text direction attributes
    When I open the sample document in MS Excel 2007
    Then it can be opened successfully
    When I open the same document in AOO
    Then it can be opened successfully
    When I check the text direction attributes in both applications
    Then it displays the same between MS Excel and AOO Calc

Feature: Field Names Display in AOO Input Fields

  Scenario: Verify field names are not shown for input fields
    Given I have started AOO Writer
    Then it starts successfully
    When I create a new field using "Create->Field->Others...", switch to Functions Tab, select "Input field" in the Type list area, type the text that I want to display as a help tip, click Insert button and click OK button
    Then the reference is inserted in Frame successfully
    When I check the field name in text area
    Then field names are no longer shown for Input Field
