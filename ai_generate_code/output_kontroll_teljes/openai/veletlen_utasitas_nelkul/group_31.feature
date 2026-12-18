# Csoport: 31
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-671_TOC_-_Type_-_User-Defined.html
# Teszt: AOOTest-1971_Footnotes_Endnotes_shape.html

Feature: User-Defined Table Insertion and Footnotes&Endnotes Support

Background:
  Given the user has AOO installed
  And the user has access to the internet

Scenario: Insert a User-Defined Table
  When the user creates a new text document
  And the user inserts some paragraphs, graphics, tables, objects, shapes
  And the user selects menu Create - Reference - Indexes and Tables... in Index/Table tab
  Then the Indexes and Tables dialog pops up
  When the user inputs a title and selects User-Defined from Type combo box
  Then the Create from section is changed
  When the user checks on some options from Create from section and clicks OK
  Then a User-Defined table is inserted

Scenario Outline: Insert multiple User-Defined Tables
  When the user performs step 4 and step 5 to insert another User-Defined Table
  Then the User-Defined table is inserted

Examples:
  | Manual | Importance: |
  |        |              |

Scenario: Check Footnotes and Endnotes Support
  Given the user needs an apache.org account to get the sample document
  When the user opens the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn in MS Word 2007
  Then it should open successfully in MS Word 2007
  When the user opens the document in AOO
  Then it should open successfully
  When the user checks the bookmark as cross reference in step 1 and step 2
  Then the display in step 2 should be the same as the display in step 1
