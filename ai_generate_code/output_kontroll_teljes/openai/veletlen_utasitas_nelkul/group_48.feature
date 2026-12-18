# Csoport: 48
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1898_Comments_table.html
# Teszt: AOOTest-202_List_Style-Level_3-add_Paragraph_style.html

Feature: OOXML Comments Support and List Style Import in AOO

  Background:
    Given the user has an apache.org account to get the sample document

  Scenario: Check OOXML Comments support with feature Comments (table)
    When the user opens the sample document FFCMS2007FFCSW_Comment_fortable0000.docx in MS Word 2007
    Then it can be opened successfully
    When the user opens it in AOO
    Then it can be opened successfully
    When the user checks the comments for the table in MS Word and AOO
    Then it displays the same between MS Word and AOO Writer

  Scenario: Import and export list style of added paragraph style in AOO
    When the user launches Apache OpenOffice and creates a new writer document
    Then the new document is created successfully
    When the user inputs some text and enables the "styles list" dialog by "F11"
    Then many styles are shown in the style box
    When the user selects "Bullet 2" style
    When the user clicks "Modify..." button in the style box
    Then the "Numbering style" dialog pops up
    And the "paragraph styles" become enabled
    When the user selects one paragraph style as "Heading 1" and clicks "OK" button to close the dialog
    Then the "Heading 1" is set successfully
    When the user switches to paragraph style in the style type box and applies "Heading 1" to text
    Then it is applied successfully
    When the user saves it to an odt file and reopens it with AOO
    Then the text in the document shows the same effect with the previous step
