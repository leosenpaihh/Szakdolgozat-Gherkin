# Csoport: 35
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1776_Text_Direction.html
# Teszt: AOOTest-2026_Text_Input_Field-No_Field_Names_for_Input_Fields.html

Feature: Check OOXML(MS Excel) support with feature text direction in Cell Style in AOO

  Background:
    Given I have an apache.org account
    And I have opened the sample document MS2007FFCSC_CellStyle_TextDirection.xlsx in MS Excel 2007

  Scenario: Verify text direction attributes
    When I open the same document in AOO
    Then it can be opened successfully
    And I check the text direction attributes
    Then the display in AOO is the same as in MS Excel


Feature: Field Names are no longer shown for Input Fields

  Background:
    Given I have opened AOO

  Scenario: Create and check Input Field
    When I start AOO Writer
    Then it starts successfully
    When I create a new field by following the steps to insert an Input field
    Then the reference is inserted in Frame successfully
    When I check Field name in text area
    Then Field Names are no longer shown for Input Field
