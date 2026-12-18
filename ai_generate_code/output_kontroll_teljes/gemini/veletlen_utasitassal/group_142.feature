# Csoport: 142
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-179_PureText-Underline.html
# Teszt: AOOTest-706_Nested_Table_-_Copy_row_to_other_row.html
# Teszt: AOOTest-1792_TextWrapping.html
# Teszt: AOOTest-1840_Animation-Emphasis-Basic-Fold_Effect.html
# Teszt: AOOTest-794_AutoText_-_Add_the_same_path.html
# Teszt: AOOTest-330_Meta_character_for_Spreadsheet_regular_expression_HLOOKUP.html

Feature: Apache OpenOffice Testing

  Scenario: AOOTest-179 Pure Text Underline
    Given AOO is open
    And I create a new writer document
    When I input text and set underline style to "<style>" with color
    And I save to "<format>" and close and reopen
    Then the underline setting remains the same
    And I close AOO

    Examples:
      | style      | format |
      | DOUBLE     | odt    |
      | WAVE       | odt    |
      | SMALLWAVE  | odt    |
      | SINGLE     | odt    |
      | NONE       | odt    |
      | LONGDASH   | odt    |
      | DOUBLEWAVE | odt    |
      | DOUBLE     | doc    |
      | WAVE       | doc    |
      | SMALLWAVE  | doc    |
      | SINGLE     | doc    |
      | NONE       | doc    |
      | LONGDASH   | doc    |
      | DOUBLEWAVE | doc    |

  Scenario: AOOTest-706 Nested Table Copy Row
    Given I create a new Text Document
    And I create a table with an inner table containing data
    When I select rows in the inner table and copy
    And I paste the rows in the inner table
    Then the rows are pasted successfully
    And I perform Undo and Redo operations successfully

  Scenario: AOOTest-1792 Text Wrapping in OOXML
    Given I have a sample MS Excel document with text wrapping
    When I open the document in AOO Calc
    Then the cell text wrapping display is the same as in MS Excel 2007

  Scenario: AOOTest-1840 Animation Emphasis Basic Fold Effect
    Given I have a sample MS PowerPoint document with fold animation
    When I open the document in AOO Impress
    And I play the presentation
    Then the animation effect is the same as in MS PowerPoint 2007

  Scenario: AOOTest-794 Auto Text Add Duplicate Path
    Given I create a new Writer document
    And I open the Auto Text dialog
    When I navigate to the Paths dialog
    And I add a new path named "path1"
    And I attempt to add the same path "path1" again
    Then an information dialog pops up
    And the path is not added to the list repeatedly

  Scenario: AOOTest-330 Meta character for Spreadsheet regular expression HLOOKUP
    Given I launch AOO application
    And I open an ODS sample file containing regular expression formulas
    When I check the results of formulas using "*", "?", "^", "$", "+", ".", "\", "(", "{", "|", "}"
    Then the formulas work correctly as expected
    And saving the file as an Excel file is not supported
