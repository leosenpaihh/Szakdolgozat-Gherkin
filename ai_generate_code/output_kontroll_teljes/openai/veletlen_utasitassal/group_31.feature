# Csoport: 31
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-671_TOC_-_Type_-_User-Defined.html
# Teszt: AOOTest-1971_Footnotes_Endnotes_shape.html

Feature: User-Defined Table Insertion and Footnotes/Endnotes Support

  Background:
    Given a user is logged in with an apache.org account

  Scenario Outline: Inserting User-Defined Tables
    Given the user creates a new text document
    When the user inserts some paragraphs, graphics, tables, objects, and shapes
    And the user selects menu Create-Reference-Indexes and Tables in the Index/Table tab
    Then the Indexes and Tables dialog pops up
    When the user inputs a title and selects User-Defined from the Type combo box
    Then the Create from section is changed
    When the user checks on some options from the Create from section and clicks OK
    Then a User-Defined table is inserted as expected
    And the user repeats the previous steps to insert another User-Defined table

  Scenario: Checking OOXML(MS Word) support with Footnotes and Endnotes
    Given the user opens the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx in MS Word 2007
    When the user opens the same document in AOO
    Then it can be opened successfully
    And the user checks the bookmark as a cross reference to see if the display is the same in both applications
    Then it displays the same between MS Word and AOO Writer
