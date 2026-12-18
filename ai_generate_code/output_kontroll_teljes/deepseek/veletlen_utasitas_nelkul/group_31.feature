# Csoport: 31
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-671_TOC_-_Type_-_User-Defined.html
# Teszt: AOOTest-1971_Footnotes_Endnotes_shape.html

Feature: Index and Table Insertion

  Scenario: Insert User-Defined table of contents
    Given a new Text Document is created
    When some paragraphs, graphics, tables, objects, and shapes are inserted
    And the menu Create->Reference->Indexes and Tables... is selected in the Index/Table tab
    Then the Indexes and Tables dialog pops up
    When a title is input and User-Defined is selected from the Type combo box
    Then the Create from section is changed
    When some options from the Create from section are checked and OK is clicked
    Then a User-Defined table is inserted
    When steps 4 and 5 are repeated to insert another User-Defined table
    Then the User-Defined table is inserted successfully

  Scenario: Check OOXML Footnotes and Endnotes shape support
    Given an apache.org account is available to get the sample document
    When the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx is opened in MS Word 2007
    Then the display shows the bookmark as a cross reference
    When the same document is opened in AOO
    Then it can be opened successfully
    When the bookmark as a cross reference is checked in step 1 and step 2
    Then the display in step 2 is the same as the display in step 1
    And it displays the same between MS Word and AOO Writer
