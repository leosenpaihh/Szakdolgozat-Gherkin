# Csoport: 0
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-733_Chart_ContextMenu_Legend.html
# Teszt: AOOTest-2012_Footnotes_Endnotes_table.html

Feature: Chart Context Menu and Footnotes & Endnotes Support

  Background:
    Given the necessary setup is complete

  Scenario Outline: Test context menu functionality on chart legend
    Given a new document is created and a chart is generated with data
    And chart elements like title, grid, and data series are enabled
    When the Legend is selected
    Then the chart area should be selected correctly
    When the mouse is right-clicked
    Then a context menu should pop up
    And if the chart is not 3D type, the 3D view will not display
    When "Format Legend" is selected
    Then the Legend dialog should be displayed
    When settings are adjusted in the dialog and "OK" is clicked
    Then the settings should be applied to the Legend correctly
    When steps are repeated to select the Legend and format
    Then the Position and Size dialog should pop up
    When changes are made in the Position and Size dialog and "OK" is clicked
    Then the settings should be applied correctly

  Scenario: Check OOXML (MS Word) support with Footnotes & Endnotes
    Given the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx is opened in MS Word 2007
    When the same document is opened in AOO
    Then it should be opened successfully
    When the bookmark as a cross reference is checked in both applications
    Then the display should be the same between MS Word and AOO Writer
