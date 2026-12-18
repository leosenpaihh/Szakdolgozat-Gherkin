# Csoport: 48
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1898_Comments_table.html
# Teszt: AOOTest-202_List_Style-Level_3-add_Paragraph_style.html

Feature: Comment and Paragraph Style Management in Apache OpenOffice

  Background:
    Given I have an apache.org account to access sample documents

  Scenario: Check OOXML (MS Word) support with feature Comments in AOO
    When I open the sample document "FFCMS2007FFCSW_Comment_fortable0000.docx" in MS Word 2007
    Then it should be opened successfully
    When I open the same document in Apache OpenOffice
    Then it should be opened successfully
    And the comments for the table in MS Word and AOO Writer should display the same

  Scenario: Import and export list style of added paragraph style in AOO
    When I launch Apache OpenOffice and create a new Writer document
    Then it should be created successfully
    When I input some text and enable the "styles list" dialog
    Then many styles should be shown in the style box
    When I select "Bullet 2" style
    And I click "Modify..." button in the style box
    Then the "paragraph styles" should become enabled
    When I select "Heading 1" as a paragraph style and click "OK" button to close the dialog
    Then the "heading 1" should be set successfully
    When I apply "heading 1" to the text
    Then it should be applied successfully
    When I save the document to an ODT file and reopen it with AOO
    Then the text in the document should show the same effect as after applying "heading 1"
