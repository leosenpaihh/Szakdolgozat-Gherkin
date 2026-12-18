# Csoport: 189
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-1816_Underline_style.html
# Teszt: AOOTest-1825_Columns_two_and_left.html
# Teszt: AOOTest-1954_Animation-Extrance-Checkerboard_Down_Direction_Effect.html
# Teszt: AOOTest-273_Extend_Text__Cell_Properties_Alignment_Asian_layout_mode.html
# Teszt: AOOTest-85_TOC-MarkText-HeadingStyles.html
# Teszt: AOOTest-91_Table-Insert_Delete_Row_Column.html
# Teszt: AOOTest-93_Table-Background_color.html

Feature: Apache OpenOffice OOXML and Feature Verification

  Scenario Outline: Verify OOXML Document Compatibility
    Given I have the sample document "<DocumentPath>"
    When I open the document in MS Word or MS PowerPoint
    And I open the same document in AOO
    Then the document should open successfully
    And the display in AOO should match the display in MS Office

    Examples:
      | DocumentPath |
      | FFCMS2007FFCSW_CharacterStyle_underlineStyle0000.docx |
      | FFCMS2007FFCSW_Columns_paragraph0000.docx |
      | FFCMS2007FFCSD_Animation_Checkerboard0020.pptx |

  Feature: Spreadsheet Asian Layout Mode Verification
  Scenario: Verify Asian layout mode and vertical stacking in spreadsheet cells
    Given I have a new spreadsheet
    And I enable Show UI elements for East Asian writings in Language Settings
    When I input content into cells and select them
    And I enter the Format Cells Alignment tab
    Then I can toggle Vertically stacked and observe changes in Text degrees and Reference edge
    When I check Vertically stacked and click OK
    Then texts in selected cells should be vertically stacked
    When I toggle Asian layout mode
    And I set Asian layout mode to Don't care for a selection of cells
    Then the cells should maintain their individual states
    And Undo and Redo operations should perform properly
    And file states should be preserved after saving and reopening

  Feature: TOC and Table Management Verification
  Scenario: Verify Table of Contents with custom and built-in styles
    Given I have a sample document with TOC
    When I open the file in AOO and check the TOC
    Then the AOO TOC should match the MS Word 2003 TOC
    When I save the file as DOC and reopen in AOO
    Then the TOC should remain the same
    When I reopen the DOC in MS Word 2003
    Then the TOC should display correctly
    When I save the file as ODT and reopen in AOO
    Then the TOC should match the original expectations

  Scenario: Verify Table row and column operations
    Given I have a writer document
    When I insert a table with 5 rows and 4 columns
    And I insert 2 rows and 4 columns
    Then the table should have 7 rows and 8 columns
    When I delete 3 rows and 2 columns
    Then the table should have 4 rows and 6 columns
    And I can close AOO successfully

  Scenario: Verify Table background color persistence
    Given I have a new writer document
    When I insert a table and set the background color
    And I save the document as ODT
    And I close and reopen the document
    Then the table background color should remain as set
    And I can close AOO successfully
