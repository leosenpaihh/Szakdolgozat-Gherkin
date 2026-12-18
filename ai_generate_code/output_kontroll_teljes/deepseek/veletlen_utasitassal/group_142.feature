# Csoport: 142
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-179_PureText-Underline.html
# Teszt: AOOTest-706_Nested_Table_-_Copy_row_to_other_row.html
# Teszt: AOOTest-1792_TextWrapping.html
# Teszt: AOOTest-1840_Animation-Emphasis-Basic-Fold_Effect.html
# Teszt: AOOTest-794_AutoText_-_Add_the_same_path.html
# Teszt: AOOTest-330_Meta_character_for_Spreadsheet_regular_expression_HLOOKUP.html

Feature: Writer Underline Formatting

  Scenario: Set and verify underline styles and colors in Writer
    Given a new Writer document is created successfully
    When text is entered and underline is set to DOUBLE style with a line color
    And the underline setting is repeated 18 times with styles WAVE, SMALLWAVE, SINGLE, NONE, LONGDASH, and DOUBLEWAVE
    And the document is saved to ODT, closed, and reopened
    Then the underline settings match the settings from steps 2 and 3
    When the document is saved to DOC, closed, and reopened
    Then the underline settings match the settings from steps 2 and 3
    And AOO is closed successfully


Feature: Writer Nested Table Row Copy and Paste

  Scenario: Copy and paste rows within a nested table
    Given a new Text Document is created
    And a table is created with another table inside a cell containing data and formatting
    When rows of the inner table are selected and copied
    And the cursor is placed in the first cell of another row in the inner table and pasted
    Then the rows are pasted successfully
    When Undo and Redo are performed
    Then they succeed
    When the cursor is placed in the first cell of the last row in the inner table and pasted
    Then the rows are pasted successfully
    When Undo and Redo are performed
    Then they succeed
    When the cursor is placed in a middle cell of the inner table and pasted
    Then the data is pasted from the cell and data beyond the column are lost without adding columns
    When Undo and Redo are performed
    Then they succeed


Feature: Calc OOXML Cell Style Text Wrapping

  Scenario: Verify text wrapping in cell style from MS Excel 2007
    Given the sample document MS2007FFCSC_CellStyle_TextWrapping.xlsx is opened in MS Excel 2007
    When the sample document is opened in AOO Calc
    Then it opens successfully
    And the cell text wrapping display in AOO Calc matches the display in MS Excel


Feature: Impress OOXML Emphasis Fold Animation

  Scenario: Verify Fold basic emphasis animation effect from MS PowerPoint 2007
    Given the sample document FFCMS2007FFCSD_Animation_Fold0010.pptx is opened and played in MS PowerPoint 2007
    When the sample document is opened in AOO Impress
    Then it opens successfully
    When the presentation is played by main menu or F5
    Then the animation displays the same in AOO Impress as in MS PowerPoint


Feature: Writer AutoText Path Management

  Scenario: Add the same path twice in AutoText paths
    Given a new Writer document is created
    When the Edit > Auto Text menu is selected
    Then the Auto Text dialog pops up
    When the Path button is clicked
    Then the Select Paths dialog pops up
    When the Add button is clicked, a path is selected and named path1, and OK is clicked
    Then path1 is added to the list
    When OK is clicked and the Path button is clicked again
    Then path1 exists in the list
    When the Add button is clicked and the same path is added and OK is clicked
    Then an information dialog pops up
    When the OK button is clicked
    Then the path is not added to the list repeatedly
    When OK is clicked and the Select Paths dialog is reopened
    Then the path is not added to the list repeatedly


Feature: Calc Regular Expression Meta Characters in HLOOKUP

  Scenario: Verify meta characters work in HLOOKUP formulas
    Given AOO application is launched successfully
    When the ODS sample file is opened with AOO
    Then the sample file is loaded successfully
    And formulas with wildcard characters '*', '?', '^', '$', '+', '.', '\', '(', '{', '|', ')', '}' work correctly as expected
    When the sample file is saved as an Excel file
    Then it is not supported
