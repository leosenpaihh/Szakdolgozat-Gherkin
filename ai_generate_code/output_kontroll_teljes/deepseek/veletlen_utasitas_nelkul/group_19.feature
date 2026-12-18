# Csoport: 19
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-379_Cell_will_not_locked_after_switch_from_validity_cell_to_source_cells.html
# Teszt: AOOTest-279_Extend_Text__Cell_Properties_Effects_Overline_color.html
# Teszt: AOOTest-672_Default_jumping_TOC--Insert_TOC_with_default_settings.html

Feature: Cell will not be locked after switching from validity cell to source cells
  Scenario: Verify cells remain editable after switching from validity cell to source cells
    Given the sample file is open
    And on sheet1, I select a value for Cell F19
    When I select F14 (any cell from Cell F14 to F17)
    And I try to enter the edit mode
    Then the cells in sheet1 are editable
    When I repeat several times
    Then the cells in sheet1 remain editable

Feature: Extend Text Cell Properties Effects Overline color
  Scenario: Verify text cell properties can be applied and modified properly for effects overline color
    Given a new spreadsheet is created
    When I input texts into a cell and select the cell
    And I enter the Format Cells dialog and activate the Font Effects tab page
    Then overline color is disabled when overlining is (Without) or blank
    When I select an option from the overlining list
    Then overline color is enabled and Automatic is selected by default
    When I select a color from the overline color list and click OK
    Then the preview in the preview field updates and the overline color is applied properly after clicking OK
    When I repeat steps 3 and 5 several times with different overline colors
    Then the overline color is applied properly each time
    When I select a cell range which covers the cell mentioned in step 2
    Then the cells are selected
    When I check overline color in the Text and Cell Properties dialog
    Then overline color is disabled when overlining is (Without) or blank
    When I select an option from the overlining list
    Then overline color is enabled and Automatic is selected by default
    When I select a color from the overline color list and click OK
    Then the preview in the preview field updates and the overline color is applied properly after clicking OK
    When I undo several times and then redo several times
    Then undo and redo perform properly
    When I save and close the file
    And I re-open the file and check
    Then the applied overline colors are saved properly

Feature: Default jumping TOC - Insert TOC with default settings
  Scenario: Verify a default index and table is inserted correctly
    Given a new text document is created
    When I input two paragraphs
    And I assign the first paragraph to Heading 1 style and the second to Heading 2 style
    Then the styles are assigned correctly
    When I click Insert - Index and Tables - Indexes and Tables
    Then the Insert Index/Table dialog pops up
    When I click the OK button
    Then a default Index and Table is inserted correctly
