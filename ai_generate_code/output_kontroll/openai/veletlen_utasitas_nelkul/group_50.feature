# Csoport: 50
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1806_Character_space.html
# Teszt: AOOTest-1807_Font_color.html
# Teszt: AOOTest-649_Writer_Chart_Title_Format_DLG_Font.html

Feature: OOXML Support in AOO

  Background:
    Given I have an apache.org account to access sample documents

  Scenario: Check OOXML (MS Word) support with feature Character space
    When I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterSpacing0000.docx in MS Word 2007
    Then the document should display correctly
    When I open it in AOO
    Then it can be opened successfully
    When I check the character styles in step 1 and step 2
    Then the display in step 2 should be the same as the display in step 1

  Scenario: Check OOXML (MS Word) support with feature Font color
    When I open the sample document FFCMS2007FFCSW_CharacterStyle_Font0000.docx in MS Word 2007
    Then the document should display correctly
    When I open it in AOO
    Then it can be opened successfully
    When I check the character styles in step 1 and step 2
    Then the display in step 2 should be the same as the display in step 1

  Scenario: Validate Chart Title Format Dialog in Writer
    When I create a new Text Document
    And I create a chart with any type in the new created document
    And I choose item via Main Menu - Insert - Titles
    Then the dialog 'Titles' should show up correctly
    When I input 'This case' in the input field 'X axis'
    And I press push button 'OK'
    Then the dialog should close correctly
    When I pick up the new created title and right click on it
    Then the context menu should show up correctly
    When I choose item 'Format Title...'
    Then the dialog 'X Axis Title' should show up correctly
    When I switch to tab page 'Font'
    And I choose 'Candara' in list box 'Font'
    And I choose 'Bold Italic' in list box 'Style'
    And I choose '15' in the list box 'Size'
    And I press push button 'Reset'
    Then all the changes given in previous steps should be discarded
    When I repeat the previous steps
    And I press push button 'OK'
    Then the dialog 'X Axis Title' should close correctly
    When I choose item via Main Menu - Format - Format Selection
    Then the dialog 'X Axis Title' should show up correctly
    When I press push button 'Cancel'
    Then the dialog 'X Axis Title' should close correctly
