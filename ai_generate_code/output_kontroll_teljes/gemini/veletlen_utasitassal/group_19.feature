# Csoport: 19
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-379_Cell_will_not_locked_after_switch_from_validity_cell_to_source_cells.html
# Teszt: AOOTest-279_Extend_Text__Cell_Properties_Effects_Overline_color.html
# Teszt: AOOTest-672_Default_jumping_TOC--Insert_TOC_with_default_settings.html

Feature: Spreadsheet and Document Functionality Validation

  Scenario: Cell editability after switching between validity and source cells
    Given I have opened the sample spreadsheet file
    When I select a value for cell F19 on sheet1
    And I select a cell in the range F14 to F17
    Then the selected cell should be editable
    And repeating this process should maintain cell editability

  Scenario Outline: Verify text cell properties overline color effects
    Given I have a new spreadsheet
    And I input text into a cell and select it
    And I open the Format Cells dialog and activate the Font Effects tab
    When I set the overline to "<overline_option>"
    Then the overline color should be "<color_state>"
    And if I select a color "<color>" and click OK, the overline color should be applied
    Examples:
      | overline_option | color_state | color |
      | (Without)       | disabled    | N/A   |
      | Single          | enabled     | Red   |
      | Double          | enabled     | Blue  |

  Scenario: Default jumping TOC insertion
    Given I have a new text document
    And I input two paragraphs
    And I assign the first paragraph to Heading 1 style
    And I assign the second paragraph to Heading 2 style
    When I insert an index or table with default settings
    Then a default Index and Table should be inserted correctly
