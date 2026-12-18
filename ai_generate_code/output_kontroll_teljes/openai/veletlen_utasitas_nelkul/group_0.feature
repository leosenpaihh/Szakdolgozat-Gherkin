# Csoport: 0
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-733_Chart_ContextMenu_Legend.html
# Teszt: AOOTest-2012_Footnotes_Endnotes_table.html

Feature: Chart Context Menu Functionality for Legend

  Background:
    Given a new document is created and data is inputted to create a chart
    And chart title, grid, and data series are added

  Scenario: Test context menu functionality when selecting Legend
    Given the Legend is selected
    Then the chart area is selected correctly
    When the right mouse button is clicked
    Then the context menu is displayed
    And "Format Legend" is selected
    Then the Legend dialog is popped up
    When settings are made on the dialog and "OK" is clicked
    Then the settings are applied to the Legend correctly
    When the Legend is selected again
    And the right mouse button is clicked
    Then the "Position and Size" dialog is popped up
    When changes are made on this dialog and "OK" is clicked
    Then the settings are applied correctly


Feature: OOXML Support for Footnotes and Endnotes in AOO

  Background:
    Given a sample document is downloaded from the specified SVN url

  Scenario: Check OOXML support for Footnotes and Endnotes (table)
    Given the sample document is opened in MS Word 2007
    When it is opened in AOO
    Then it can be opened successfully
    And the bookmark as cross-reference is checked in both documents
    Then the display in AOO matches the display in MS Word
