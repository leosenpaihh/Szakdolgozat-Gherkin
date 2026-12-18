# Csoport: 17
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-697_Create_Table_with_Dont_split_table.html
# Teszt: AOOTest-201_List_Style-Level_2-add_Paragraph_style.html

Feature: Table Creation and List Style Management

  Scenario Outline: Create table with Don't split table option
    Given a new text document is open
    When the user selects menu Table->Insert->Table...
    Then the 'Create Table' dialog pops up
    When the user checks the 'Column Header' checkbox
    And the user changes Columns and Rows to '<value>'
    Then the change is successful
    When the user checks the 'Don't split table' checkbox
    And the user changes 'The first (n) rows' to '<rows>'
    Then the change is successful
    When the user clicks the OK button
    Then the 'Create Table' dialog closes and the table is created successfully
    When the user inputs some string in the first two rows
    Then the string's style is 'Bold' and the alignment is 'Center'
    When the user performs Undo/Redo several times
    Then Undo/Redo works correctly
    When the user moves the table to the bottom of the page
    And inputs more string in the third row to overflow the current page
    Then the entire page is moved to the next page successfully
    When the user performs Undo/Redo several times
    Then Undo/Redo works correctly

    Examples:
      | value | rows |
      | 5     | 2    |

  Scenario Outline: Import and export list style of added paragraph style
    Given Apache OpenOffice is launched and a new writer document is created
    When the user inputs some text and enables the "styles list" dialog by pressing "F11"
    And selects "Numbering style" in the style type list box
    Then many styles are shown in the style box
    When the user selects "Bullet 1" style
    And clicks the "Modify..." button in the style box
    Then the "Numbering style" dialog pops up and the "paragraph styles" becomes enabled
    When the user selects paragraph style "Heading 1" and clicks the OK button to close the dialog
    Then the "Heading 1" is set successfully
    When the user switches to paragraph style in the style type box and applies "Heading 1" to the text
    Then the style is applied successfully
    When the user saves to an odt file and reopens it with AOO and checks the paragraph style
    Then the text in the document shows the same effect as after applying the style
