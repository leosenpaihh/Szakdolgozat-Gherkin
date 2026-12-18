# Csoport: 19
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-379_Cell_will_not_locked_after_switch_from_validity_cell_to_source_cells.html
# Teszt: AOOTest-279_Extend_Text__Cell_Properties_Effects_Overline_color.html
# Teszt: AOOTest-672_Default_jumping_TOC--Insert_TOC_with_default_settings.html

Feature: Testing Spreadsheet Cell Properties and TOC Insertion

Background:
  Given a new spreadsheet is created

Scenario: Cell will not be locked after switching from validity cell to source cells
  When I open the sample file
  And I select a value for Cell F19 on sheet1
  And I select F14 (Any cell from Cell F14 to F17)
  And I try to enter the edit mode
  Then I verify cells in sheet1 are editable
  And I repeat several times

Scenario: Extend Text Cell Properties Effects Overline color
  When I input texts into a cell, then select the cell
  And I enter 'Format Cells' dialog then active Font Effects tab page
  Then overline color is disable when overlining is '(Without)' or blank
  When I select an option from overlining list
  Then overline color is enabled, and 'Automatic' is selected by default
  When I select a color from overline color list, then click OK button
  Then preview in preview field should update, and after click OK button, overline color is applied properly
  And I repeat steps 3 and 5 several times, trying different overline colors
  When I select a cell range which covers the cell mentioned in step 2
  Then cells are selected
  When I check overline color in Text and Cell Properties dialog
  Then overline color is disable when overlining is '(Without)' or blank
  When I select an option from overlining list
  Then overline color is enabled, and 'Automatic' is selected by default
  When I select a color from overline color list, then click OK button
  Then preview in preview field should update, and after click OK button, overline color is applied properly
  When I undo several times, then redo several times
  Then undo and redo should perform properly
  When I save and close file
  And I re-open the file and check
  Then applied overline colors should be saved properly

Scenario: Default jumping TOC - Insert TOC with default settings
  When I create a new Text Document
  And I input two paragraphs
  And I assign the first paragraph to Heading 1 style and the second Heading 2 style
  When I click 'Insert-)Index and Tables-)Indexes and Tables...'
  Then the Insert Index/Table dialog pop up
  When I click OK button
  Then a default Index and Table was inserted correctly
