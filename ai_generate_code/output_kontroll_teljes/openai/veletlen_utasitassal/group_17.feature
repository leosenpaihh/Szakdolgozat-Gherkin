# Csoport: 17
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-697_Create_Table_with_Dont_split_table.html
# Teszt: AOOTest-201_List_Style-Level_2-add_Paragraph_style.html

Feature: Create Table and List Style in Apache OpenOffice

  Background:
    Given the user is using Apache OpenOffice Writer

  Scenario Outline: Create a table with specific settings
    When the user creates a new text document
    And the user selects menu Table -> Insert -> Table
    Then the "Create Table" dialog pops up
    And the user checks on "Column Header" check box
    And the user changes Columns and Rows to "<columns_rows>"
    And the user checks on "Don't split table"
    And the user changes "The first (n) rows" to "<first_n_rows>"
    And the user clicks the OK button
    Then the "Create Table" dialog closes and the table is created successfully
    And the user inputs some string in the first two rows
    Then the string's style is "Bold" and the alignment is "Center"
    And the user performs undo/redo multiple times
    Then undo/redo is performed correctly
    And the user moves the table to the bottom of the page
    And the user inputs more string in the third row
    Then the entire page is moved to the next page successfully
    And the user performs undo/redo multiple times
    Then undo/redo is performed correctly

    Examples:
      | columns_rows | first_n_rows |
      | 5            | 2             |

  Scenario: List style of added paragraph style
    When the user launches Apache OpenOffice and creates a new writer document
    Then the document opens successfully
    And the user inputs some text
    And the user enables "styles list" dialog by pressing "F11"
    And the user selects "Numbering style" in style type list box
    Then many styles will be shown in the style box
    And the user selects "Bullet 1" style
    And the user clicks "Modify..." button in the style box
    Then the "Numbering style" dialog pops up
    And the "paragraph styles" become enabled
    And the user selects one paragraph style as "Heading 1" and clicks "OK" button
    Then the "heading 1" is set successfully
    And the user switches to paragraph style in the style type box
    And the user applies "heading 1" to the text
    Then the application is successful
    And the user saves the document to an ODT file
    And the user reopens it with Apache OpenOffice
    Then the paragraph style is the same as in the previous step
