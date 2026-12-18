# Csoport: 17
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-697_Create_Table_with_Dont_split_table.html
# Teszt: AOOTest-201_List_Style-Level_2-add_Paragraph_style.html

Feature: Create Table with Don't split table
  Scenario: AOOTest-697 Create Table with Don't split table
    Given New a Text Document
    When Select menu   Table-)Insert-)Table...
    Then 'Create Table' dialog pops up
    When Check on 'Column Header' check box
    And Change Columns and Rows to '5'
    Then Change successfully
    When Check on 'Don't split table'
    And Change the 'The first (n) rows' to 2
    Then Change successfully
    When Click OK button
    Then 'Create Table' dialog closed and the table was created successfully
    When Input some string in the first two rows
    Then The string's style is 'Bold' and the alignment is 'Center'
    When Undo/Redo some times 
    Then Undo/Redo correctly
    When Move the Table to the bottom of the page
    And Input more string in the third rows to let the page can not contains it in the current page.
    Then The entire page was be moved to the next page successfully.
    When Undo/Redo some times 
    Then Undo/Redo correctly

Feature: List Style-Level 2-add Paragraph style
  Scenario: AOOTest-201 List Style-Level 2-add Paragraph style
    Given The list style of added paragraph style can be imported in AOO,and exported successfully.
    When launch Apache OpenOffice, new a writer document
    Then new successfully
    When input some text,enable "styles list" dialog by "F11",and select "Numbering style" in style type list box
    Then many styles will be shown in the style box
    When select "Bullet 1" style
    And click "Modify..." button in the style box,and the "Numbering style" dialog pop up,
    Then the "paragraph styles" become enabled
    When selelct one paragraph style as "Heading 1" and click "OK" button to close the dialog
    Then the "heading 1 " is setting sucessfully.
    When switch to paragraph style in the style type box, and apply "heading 1" to text
    Then apply successfully
    When save to odt file and reopen it with AOO,and check the paragraph style
    Then the text in the document shown same effect with step 6
