# Csoport: 48
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1898_Comments_table.html
# Teszt: AOOTest-202_List_Style-Level_3-add_Paragraph_style.html

Feature: Test cases for Apache OpenOffice

  Scenario: Check OOXML(MS Word) support with feature Comments (table), in AOO
    Given need apache.org account to get sample document
    When Open the sample document FFCMS2007FFCSW_Comment_fortable0000.docx from svn(https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/comments/) in MS Word 2007 (see attached FFCMS2007FFCSW_Comment_fortable0000.jpg)
    And Open it in AOO
    Then It can be opened successfully
    When Check the comments for table in step 1 and step 2, to see display in step 2 is the same with display in step 1
    Then It displays same between MS Word and AOO Writer

  Scenario: The list style of added paragraph style can be imported in AOO,and exported successfully.
    Given launch Apache OpenOffice,new a writer document
    Then new successfully
    When input some text,enable "styles list" dialog by "F11",and select "Numbering style" in style type list box
    Then many styles will be shown in the style box
    When select "Bullet 2" style
    And click "Modify..." button in the style box,and the "Numbering style" dialog pop up,
    Then the "paragraph styles" become enabled
    When selelct one paragraph style as "Heading 1" and click "OK" button to close the dialog
    Then the "heading 1 " is setting sucessfully.
    When switch to paragraph style in the style type box, and apply "heading 1" to text
    Then apply successfully
    When save to odt file and reopen it with AOO,and check the paragraph style
    Then the text in the document shown same effect with step 6
    And Manual
    And Importance:
