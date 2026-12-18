# Csoport: 50
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-385_Data_-_Validity_-_Criteria_-Decimal_-_equal_00061.html
# Teszt: AOOTest-206_List_Style-Level_7-add_Paragraph_style.html
# Teszt: AOOTest-1785_Animation-Emphasis-Basic-Brush_Color_Effect.html

Feature: Data Validity Decimal Criteria
  Scenario: Validate decimal input criteria for cell ranges
    Given a new spreadsheet
    And a cell range is selected
    When the user navigates to "Data -> Validity"
    And selects "Decimal" from the "Allow" dropdown in the "Criteria" tab
    And selects the "Error Alert" tab
    And checks "Show error message when invalid values are entered"
    And inputs an error message and clicks "OK"
    Then the "Validity" dialog is closed
    When the user inputs "0.33333333" into the range and presses "Enter"
    Then no message dialog should appear
    When the user inputs "=1/3" into the range and presses "Enter"
    Then no message dialog should appear
    When the user inputs "0.3" into the range and presses "Enter"
    Then a stop message dialog appears
    When the user presses "Enter"
    Then the input from the previous step is not accepted
    When the user inputs "0.333333333" into the range and presses "Enter"
    Then a stop message dialog appears
    When the user presses "Enter"
    Then the input from the previous step is not accepted
    When the user inputs letters into the range and presses "Enter"
    Then a stop message dialog appears
    When the user presses "Enter"
    Then the input from the previous step is not accepted

Feature: List Style Level 7 Paragraph Style
  Scenario: Verify list style level 7 and paragraph style import/export
    Given the application is launched and a new writer document is created
    When the user inputs text and opens the "Styles and Formatting" dialog using "F11"
    And selects "List style" from the dialog toolbar
    And selects "List 4" style
    And selects "modify..." from the context menu to open the "Numbering style" dialog
    And selects a different numbering style and clicks "OK"
    And applies "List 4" style to selected paragraphs
    And promotes the selected paragraphs to level 7
    Then the modified numbering is applied successfully
    When the document is saved as an ODT file and reopened
    Then the text retains the same formatting as before saving

Feature: Animation Emphasis Basic Brush Color Effect
  Scenario: Check OOXML support for Brush Color Emphasis Animation
    Given the sample document "FFCMS2007FFCSD_Animation_35.pptx" is available
    When the document is opened in AOO
    Then the document opens successfully
    When the user plays the animation
    Then it displays the same effect as in MS PowerPoint
