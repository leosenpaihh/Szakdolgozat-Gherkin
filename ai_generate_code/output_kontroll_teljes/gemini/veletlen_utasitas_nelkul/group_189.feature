# Csoport: 189
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1816_Underline_style.html
# Teszt: AOOTest-1825_Columns_two_and_left.html
# Teszt: AOOTest-1954_Animation-Extrance-Checkerboard_Down_Direction_Effect.html
# Teszt: AOOTest-273_Extend_Text__Cell_Properties_Alignment_Asian_layout_mode.html
# Teszt: AOOTest-85_TOC-MarkText-HeadingStyles.html
# Teszt: AOOTest-91_Table-Insert_Delete_Row_Column.html
# Teszt: AOOTest-93_Table-Background_color.html

Feature: OOXML Underline Style Support
  Scenario: Check OOXML MS Word support with feature Underline style
    Given I have an apache.org account to get sample document
    When I open the sample document FFCMS2007FFCSW_CharacterStyle_underlineStyle0000.docx in MS Word 2007
    And I open the same document in AOO
    Then it can be opened successfully
    And the display in AOO Writer should be the same as in MS Word

Feature: OOXML Columns Support
  Scenario: Check OOXML MS Word support with feature Columns two and left
    Given I have an apache.org account to get sample document
    When I open the sample document FFCMS2007FFCSW_Columns_paragraph0000.docx in MS Word 2007
    And I open the same document in AOO
    Then it can be opened successfully
    And the display in AOO Writer should be the same as in MS Word

Feature: OOXML Animation Support
  Scenario: Check OOXML MS PowerPoint support with Checkerboard Down Direction Effect
    Given I have an apache.org account to get sample document
    When I open the sample document FFCMS2007FFCSD_Animation_Checkerboard0020.pptx in MS PowerPoint 2007
    And I play the animation effect
    And I open the same document in AOO
    Then it can be opened successfully
    And it displays same between MS PowerPoint and AOO Impress

Feature: Spreadsheet Text Cell Properties Alignment
  Scenario: Verify text cell properties alignment Asian layout mode
    Given I have a new spreadsheet
    And I check Show UI elements for East Asian writings in Language Settings
    When I input contents into cells and select them
    And I enter Format Cells dialog and active Alignment tab
    Then clicking on Vertically stacked changes state between Checked and Unchecked
    And Text degrees and Reference edge are disabled when Vertically stacked is checked
    When I set Vertically stacked to Checked and click OK
    Then texts in selected cells should be vertically stacked
    When I select cells and enter Format Cells dialog
    And I click on Asian layout mode several times
    Then state of Asian layout mode changes between Checked and Unchecked
    When I check Asian layout mode and click OK
    Then texts in selected cells should display properly
    When I select multiple cells with different states
    Then state of Asian layout mode is Don't care
    When I set Asian layout mode as Don't care
    Then cells should keep original state respectively

Feature: TOC Mark Text Heading Styles
  Scenario: Verify TOC entry with Custom and Built-in heading styles
    Given I download sample file locally
    When I start AOO and open sample file
    Then the TOC should be the same as in MS Word 2003
    When I save the file as DOC format and reopen in AOO
    Then the result should be same as original
    And it should display well when opened in MS Word 2003
    When I open original file and save as ODT format
    And I close and reopen the ODT file in AOO
    Then the TOC in AOO should be same as in MS Word 2003

Feature: Table Row Column Operations
  Background:
    Given I open AOO
  Scenario: Insert and delete table rows and columns
    When I insert a table with 5 rows and 4 columns
    Then table can be inserted successfully
    When I insert 2 rows and 4 columns
    Then row count should be 7 and column count should be 8
    When I delete 3 rows and 2 columns
    Then row count should be 4 and column count should be 6
    And I close AOO

Feature: Table Background Color
  Background:
    Given I open AOO
  Scenario: Verify table background color setting
    When I create a new writer document
    And I insert a table and set background color
    And I save to odt, close, and reopen the document
    Then the table background color should be preserved
    And I close AOO
