# Csoport: 50
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-385_Data_-_Validity_-_Criteria_-Decimal_-_equal_00061.html
# Teszt: AOOTest-206_List_Style-Level_7-add_Paragraph_style.html
# Teszt: AOOTest-1785_Animation-Emphasis-Basic-Brush_Color_Effect.html

Feature: Data Validity Decimal Criteria Validation

  Scenario: AOOTest-385 Data Validity Criteria Decimal equal
    Given a new spreadsheet document with a selected cell range
    When the user clicks menu Data - Validity and selects the Criteria tab
    And selects Decimal from the Allow list
    And selects the Error Alert tab and checks Show error message when invalid values are entered
    And inputs some messages in the Error message field and clicks OK
    Then the Validity dialog is closed
    When the user inputs 0.33333333 in the range and presses Enter
    Then no message dialog appears
    When the user inputs =1/3 in the range and presses Enter
    Then no message dialog appears
    When the user inputs 0.3 in the range and presses Enter
    Then a stop message dialog appears
    When the user presses Enter
    Then the number input in step 6 is not accepted
    When the user inputs 0.333333333 in the range and presses Enter
    Then a stop message dialog appears
    When the user presses Enter
    Then the number input in step 8 is not accepted
    When the user inputs letters in the range and presses Enter
    Then a stop message dialog appears
    When the user presses Enter
    Then the letters input in step 10 are not accepted


Feature: List Style Level 7 Add Paragraph Style

  Scenario: AOOTest-206 List Style Level 7 add Paragraph style
    Given the list style with added paragraph style can be imported and exported in AOO
    When the user launches Apache OpenOffice and creates a new Writer document
    Then the new document is created successfully
    When the user inputs some text and enables Styles and Formatting dialog by F11
    And selects List style from the toolbar at the top of the dialog
    Then many styles are shown in the style list box
    When the user selects List 4 style
    And clicks modify from the context menu
    Then the Numbering style dialog pops up
    When the user selects a different numbering style from the default one in the Numbering list box and clicks OK
    Then the dialog is closed
    When the user selects some paragraphs and double-clicks style List 4 in the Styles and Formatting dialog
    Then the selected paragraphs are set to default numbering
    When the user promotes the paragraphs selected in step 6 to level 7 by clicking the promote button from the toolbar 6 times
    Then the modified numbering from step 5 is applied to the text successfully
    When the user saves to an odt file and reopens it with AOO and checks the numbering
    Then the text in the document shows the same effect as the previous step


Feature: Animation Emphasis Basic Brush Color Effect

  Scenario: AOOTest-1785 Animation Emphasis Basic Brush Color Effect
    Given the sample document FFCMS2007FFCSD_Animation_35.pptx is available from the repository
    When the user opens the sample document in MS PowerPoint 2007 and plays it by main menu or F5
    Then the animation effect is displayed as in the attached screenshot
    When the user opens the sample document in AOO
    Then it is opened successfully
    When the user plays it by main menu or F5
    Then it displays the same between MS PowerPoint and AOO Impress
