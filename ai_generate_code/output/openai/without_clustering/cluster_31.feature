# Cluster: 31
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-207_List_Style-Level_8-add_Paragraph_style.html
Feature: List Style with Added Paragraph Style

  Background:
    Given the user launches Apache OpenOffice and creates a new writer document

  Scenario: Exporting and importing list style with added paragraph style
    When the user inputs some text
    And enables "style list" by pressing "F11"
    And switches to "Numbering styles" type
    And selects "Numbering list 4"
    Then the user can select it
    
    When the user clicks the "Modify..." button in the style list box
    And the "Numbering styles" dialog pops up
    And switches to "options" tab
    And clicks "level 8"
    Then the "paragraph style" is enabled

    When the user selects "heading2" or another paragraph style
    And clicks the "ok" button to close the dialog
    Then the paragraph style is applied

    When the user switches to "paragraph styles" in style type box
    And applies the selected paragraph style to the text
    Then it applies successfully

    When the user saves the document to an ODT file
    And reopens it with AOO
    Then the paragraph style should be the same as the setting in the previous step

# Source: AOOTest-209_List_Style-Level_10-add_Paragraph_style.html
Feature: List Style with Added Paragraph Style Import and Export

  Background: 
    Given the user has launched Apache OpenOffice and created a new writer document

  Scenario: Import and export the list style with added paragraph style
    When the user inputs some text and enables "style list" by pressing "F11"
    And switches to "Numbering styles" and selects "Numbering list 5"
    Then the selection is successful
    When the user clicks "Modify..." button to enable "Numbering style" dialog
    And switches to "options" tab and selects "level 10"
    Then the "paragraph style" becomes enabled
    When the user selects one paragraph style as "index" or other styles and clicks "ok" button to close the dialog
    Then the paragraph style is applied on level 10
    When the user switches to "paragraph style" in the style list box
    And applies the paragraph style selected in step 4 on the text
    Then the application is successful
    When the user saves to odt file and reopens it with AOO
    And checks the paragraph style
    Then it is the same as the setting in step 4

