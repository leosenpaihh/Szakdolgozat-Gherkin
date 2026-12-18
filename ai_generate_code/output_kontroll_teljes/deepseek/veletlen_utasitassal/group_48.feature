# Csoport: 48
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-1898_Comments_table.html
# Teszt: AOOTest-202_List_Style-Level_3-add_Paragraph_style.html

Feature: OpenOffice Writer test cases

  Scenario: Check OOXML MS Word support with Comments in table
    Given the sample document "FFCMS2007FFCSW_Comment_fortable0000.docx" from svn is opened in MS Word 2007
    When the document is opened in AOO
    Then it can be opened successfully
    And the comments for the table display the same between MS Word and AOO Writer

  Scenario Outline: List style of added paragraph style can be imported and exported successfully
    Given Apache OpenOffice is launched and a new Writer document is created
    When some text is input and the "styles list" dialog is enabled by "F11"
    And "Numbering style" is selected in the style type list box
    Then many styles will be shown in the style box
    When the "<listStyle>" style is selected
    And the "Modify..." button is clicked and the "Numbering style" dialog pops up
    Then the "paragraph styles" become enabled
    When one paragraph style "<paragraphStyle>" is selected and the "OK" button is clicked to close the dialog
    Then the "<paragraphStyle>" is set successfully
    When the paragraph style is switched to in the style type box and "<paragraphStyle>" is applied to the text
    Then it is applied successfully
    When the document is saved to an odt file and reopened with AOO and the paragraph style is checked
    Then the text in the document shows the same effect as after applying the style

    Examples:
      | listStyle | paragraphStyle |
      | Bullet 2  | Heading 1      |
