# Csoport: 19
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-379_Cell_will_not_locked_after_switch_from_validity_cell_to_source_cells.html
# Teszt: AOOTest-279_Extend_Text__Cell_Properties_Effects_Overline_color.html
# Teszt: AOOTest-672_Default_jumping_TOC--Insert_TOC_with_default_settings.html

Feature: Cell Locking and Text Cell Properties

Scenario: Cell remains unlocked after switching between validity cell and source cells
  Given a sample file is open
  When I open the sample file
  And on sheet1, I select a value for Cell F19
  And I select F14 (any cell from Cell F14 to F17)
  And I try to enter edit mode
  Then cells in sheet1 are editable
  When I repeat several times
  Then the same result is observed each time

Scenario Outline: Apply and modify overline color in text cell properties
  Given a new spreadsheet is created
  When I input text into a cell and select the cell
  And I enter the Format Cells dialog and activate the Font Effects tab page
  Then overline color is disabled when overlining is "(Without)" or blank
  When I select an option from the overlining list
  Then overline color is enabled and "Automatic" is selected by default
  When I select a color from the overline color list and click OK
  Then the preview field updates and the overline color is applied properly
  When I repeat steps with different overline colors
  Then the same result is observed each time

Scenario Outline: Overline color on a cell range
  Given a cell range covering the previously mentioned cell is selected
  When I check overline color in the Text and Cell Properties dialog
  Then overline color is disabled when overlining is "(Without)" or blank
  When I select an option from the overlining list
  Then overline color is enabled and "Automatic" is selected by default
  When I select a color from the overline color list and click OK
  Then the preview field updates and the overline color is applied properly

Scenario: Undo, redo, save, reopen and verify overline colors
  Given overline colors have been applied
  When I undo several times and redo several times
  Then undo and redo perform properly
  When I save and close the file
  And I re-open the file and check
  Then applied overline colors are saved properly

Scenario: Insert default TOC with default settings
  Given a new text document is created
  When I input two paragraphs
  And I assign the first paragraph to Heading 1 style and the second to Heading 2 style
  Then the styles are assigned correctly
  When I click "Insert -> Index and Tables -> Indexes and Tables..."
  Then the Insert Index/Table dialog pops up
  When I click OK
  Then a default Index and Table is inserted correctly
