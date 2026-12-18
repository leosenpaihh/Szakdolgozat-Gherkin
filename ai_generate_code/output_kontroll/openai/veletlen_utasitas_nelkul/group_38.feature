# Csoport: 38
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-82_TOCSettings-CommentOnTOC.html
# Teszt: AOOTest-1947_Cross_reference_footnote.html
# Teszt: AOOTest-1910_Animation-Emphasis-Basic-Black_Color_Teeter_Effect.html
# Teszt: AOOTest-70_TOCSettings-BuiltInFormat-Distinctive.html
# Teszt: AOOTest-274_Extend_Text__Cell_Properties_Alignment_Reference_edge.html
# Teszt: AOOTest-2184_Upgrade_Install_AOO_on_Linux.html
# Teszt: AOOTest-646_Writer_Chart_Title_Format_DLG_Alignment.html

Feature: TOC Settings and Support Verification

  Background:
    Given Need an apache.org account to get sample documents

  Scenario: Verify comment against TOC in AOO
    Given Start AOO and open sample file
    Then Sample file was opened successfully
    Given Check the TOC in first page, and compare it with that in MS Word 2003
    Then - TOC in AOO is same as that in MS Word 2003
    Given Save it as DOC format
    Then Save as successfully
    Given Close the new saved DOC file and repeat step 1, 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    Given Reopen the new saved DOC file in MS Word 2003
    Then - TOC display well, same as original doc file in MS Word 2003
    Given Open original sample file in AOO writer
    Then Sample file was opened successfully
    Given Save it as ODT format, close and reopen the new saved ODT file in AOO
    Then - TOC in AOO is same as that in MS Word 2003

  Scenario: Check OOXML support with Cross reference in AOO
    Given Open the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn in MS Word 2007
    Then 
    Given Open it in AOO
    Then It can be opened successfully
    Given Check the bookmark as cross reference in step 1 and step 2
    Then It displays same between MS Word and AOO Writer

  Scenario: Check OOXML support with Black Color Teeter Animation Effect in AOO
    Given Open the sample document FFCMS2007FFCSD_Animation_Teeter0010.pptx from svn in MS PowerPoint 2007
    Then 
    Given Play it by main menu
    Then It displays same between MS PowerPoint and AOO Impress

  Scenario: Verify Built-in TOC styles in AOO
    Given Check the TOC in first page and compare it with that in MS Word 2003
    Then - the TOC in AOO is same with that in MS Word 2003
    Given Update TOC
    Then TOC after update is same as before update

  Scenario: Verify text cell properties alignment reference edge in AOO
    Given New a spreadsheet
    Then New spreadsheet is created
    Given Input texts into a cell, then select the cell
    Then 
    Given Enter 'Format Cells' dialog then active Alignment tab page
    Then 
    Given Select an option of reference edge, then click OK button
    Then Specific option should be applied
    Given Change text degrees (via sidebar, or dialog)
    Then Texts should be rotated properly
    Given Repeat step 5 several times
    Then Ditto
    Given Repeat steps 2 to 6 several times, try different reference edge options
    Then Ditto
    Given Select a cell range which covers the cell mentioned in step 2
    Then Cells are selected
    Given Check degrees in Text and Cell Properties dialog
    Then None option is selected if there are more than one reference edge options in selected range
    Given Select an option of reference edge, then click OK button
    Then Specific option should be applied
    Given Undo several times, then redo several times
    Then Undo and redo should perform properly
    Given Save and close file
    Then 
    Given Re-open the file and check
    Then File should be saved properly

  Scenario: Install AOO on Linux
    Given Either using Windows Explorer or Mozilla/Netscape's Download Manager, navigate to the Apache OpenOffice file
    Then The Installation Preparation window is displayed
    Given Click Next
    Then The Select Folder window is displayed
    Given Accept the destination folder name displayed or enter a new name and click Unpack
    Then The AOO 4.x Installation Wizard is displayed
    Given Click Next
    Then The Customer Information window appears
    Given Complete Customer Information form and click Next
    Then The Setup Type window is displayed
    Given Select a setup type and click Next
    Then The Ready to Install the Program window is displayed
    Given Click the Back button to return previous windows to change options, or click Install to begin installation
    Then The Installation Wizard Completed window is displayed
    Given In Ready to Install the Program window, follow the instructions based on current version
    Then 
    Given Click the Finish button
    Then AOO is installed on your system
    Given Launch AOO either from desktop shortcut or from startup group item
    Then AOO is launched

  Scenario: Format Chart Title Alignment in AOO
    Given New a Text Document
    Then 
    Given Create a chart with any type in the new created document
    Then 
    Given Choose item via Main Menu - Insert - Titles
    Then The dialog 'Titles' show up correctly
    Given Input 'This case' in the input field 'X axis' in Secondary Axes
    Then 
    Given Press push button 'OK'
    Then The dialog closed correctly
    Given Pick up the new created title and right click on it
    Then The context menu show up correctly
    Given Choose item 'Format Title...'
    Then The dialog 'Secondary X Axis Title' show up correctly
    Given Switch to tab page 'Alignment'
    Then 
    Given Input '135' in the spin box 'Degrees'
    Then 
    Given Press push button 'Reset'
    Then The modification was dropped
    Given Check the check box 'Vertically stacked'
    Then 
    Given Press push button 'OK'
    Then The dialog 'Secondary X Axis Title' closed correctly
    Given Choose item via Main Menu - Format - Format Selection...
    Then The Dialog 'Secondary X Axis Title' should be show up correctly
    Given Press push button 'Cancel'
    Then The dialog 'Secondary X Axis Title' closed correctly
