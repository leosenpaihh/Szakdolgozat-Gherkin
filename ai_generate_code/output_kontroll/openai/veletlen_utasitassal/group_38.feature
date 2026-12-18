# Csoport: 38
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-82_TOCSettings-CommentOnTOC.html
# Teszt: AOOTest-1947_Cross_reference_footnote.html
# Teszt: AOOTest-1910_Animation-Emphasis-Basic-Black_Color_Teeter_Effect.html
# Teszt: AOOTest-70_TOCSettings-BuiltInFormat-Distinctive.html
# Teszt: AOOTest-274_Extend_Text__Cell_Properties_Alignment_Reference_edge.html
# Teszt: AOOTest-2184_Upgrade_Install_AOO_on_Linux.html
# Teszt: AOOTest-646_Writer_Chart_Title_Format_DLG_Alignment.html

Feature: AOO Tests

  Scenario Outline: Commenting on Table of Contents (TOC)
    Given a sample file is downloaded locally
    When the user starts AOO and opens the sample file
    Then the sample file should be opened successfully
    And the TOC in the first page should be checked and compared with that in MS Word 2003
    Then the TOC in AOO should be the same as that in MS Word 2003
    When the user saves it as DOC format
    Then it should save successfully
    When the user closes the new saved DOC file and repeats the steps for the new saved DOC file in AOO
    Then the results should be the same as corresponding steps
    When the user reopens the new saved DOC file in MS Word 2003
    Then the TOC should display well, the same as the original doc file in MS Word 2003
    When the user opens the original sample file in AOO writer
    Then the sample file should be opened successfully
    When the user saves it as ODT format, closes it, and reopens the new saved ODT file in AOO
    Then the TOC in AOO should be the same as that in MS Word 2003

  Scenario Outline: Cross-reference Footnote Support
    Given a sample document requires an apache.org account to view
    When the user opens the sample document in MS Word 2007
    Then it should be displayed successfully
    When the user opens it in AOO
    Then it should be opened successfully
    When the user checks the bookmark as cross-reference
    Then it should display the same between MS Word and AOO Writer

  Scenario Outline: Black Color Teeter Basic Emphasis Animation Effect Support
    Given a sample document requires an apache.org account to view
    When the user opens the sample document in MS PowerPoint 2007 and plays it
    Then the animation effect should be visible
    When the user opens it in AOO
    Then it should be opened successfully
    When the user plays it
    Then it should display the same between MS PowerPoint and AOO Impress

  Scenario Outline: Verify Built-in TOC Styles
    Given the sample file is available at a provided link
    When the user checks the TOC in the first page and compares with that in MS Word 2003
    Then the TOC in AOO should be the same as that in MS Word 2003
    And the jump function should work well
    When the user updates the TOC
    Then the TOC after update should be the same as before update

  Scenario Outline: Text Cell Properties Alignment Verification
    Given a spreadsheet is created
    When the user inputs texts into a cell and selects it
    Then the input should be successful
    When the user opens the 'Format Cells' dialog and activates the Alignment tab
    Then the reference edge option should be applied successfully
    When the user changes text degrees and repeats this step
    Then the texts should be rotated properly
    When the user selects a cell range covering the previously mentioned cell
    Then the selected cells should be correct
    When the user checks degrees in the Text and Cell Properties dialog
    Then no option should be selected if multiple reference edge options exist in the selected range
    When the user selects a reference edge option and clicks OK
    Then the specific option should be applied successfully
    When the user undoes and redoes actions several times
    Then undo and redo should perform properly
    When the user saves and closes the file
    And reopens the file
    Then it should be saved properly

  Scenario Outline: Upgrading and Installing AOO on Linux
    When the user navigates to the Apache OpenOffice file and launches the unpacking and installation program
    Then the Installation Preparation window should be displayed
    When the user clicks Next
    Then the Select Folder window should be displayed
    When the user accepts the destination folder name and clicks Unpack
    Then the AOO Installation Wizard should be displayed
    When the user completes the Customer Information form and clicks Next
    Then the Setup Type window should be displayed
    When the user selects a setup type and clicks Next
    Then the Ready to Install the Program window should be displayed
    When the user clicks Install
    Then the Installation Wizard Completed window should be displayed
    When the user clicks the Finish button
    Then AOO should be installed on the system
    When the user launches AOO from the desktop shortcut or startup group item
    Then AOO should be launched successfully

  Scenario Outline: Chart Title Formatting in Writer
    Given a new Text Document is created
    When the user creates a chart in the document
    Then the chart should be created successfully
    When the user opens the Titles dialog
    Then the dialog should show up correctly
    When the user inputs a value in the input field for the X axis in Secondary Axes
    Then the input should be registered successfully
    When the user presses the OK button
    Then the dialog should close correctly
    When the user right clicks on the new created title
    Then the context menu should show up correctly
    When the user selects Format Title
    Then the Secondary X Axis Title dialog should show up correctly
    When the user switches to the Alignment tab and inputs a value
    Then the input should be registered
    When the user presses the Reset button
    Then the modifications should be dropped
    When the user checks the checkbox for Vertically stacked
    Then it should be checked successfully
    When the user presses the OK button
    Then the dialog should close correctly
    When the user opens the Format Selection dialog
    Then it should show up correctly
    When the user presses Cancel
    Then the dialog should close correctly
