# Csoport: 31
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-671_TOC_-_Type_-_User-Defined.html
# Teszt: AOOTest-1971_Footnotes_Endnotes_shape.html

Feature: Index and Footnote/Endnote Handling in AOO Writer

Scenario: AOOTest-671 TOC - Type - User-Defined
  Given a new Text Document is created
  And some paragraphs, graphics, tables, objects, and shapes are inserted
  When the menu Create > Reference > Indexes and Tables... is selected in the Index/Table tab
  Then the Indexes and Tables dialog pops up
  When a title is input and User-Defined is selected from the Type combo box
  Then the Create from section changes
  When some options from the Create from section are checked and OK is clicked
  Then the User-Defined table is inserted just like the reference
  When steps 4 and 5 are repeated to insert another User-Defined Table
  Then the additional User-Defined table is inserted correctly
  And the manual label Importance is present

Scenario: AOOTest-1971 Footnotes and Endnotes shape - OOXML support
  Given an apache.org account is available to obtain the sample document
  And the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx is obtained from svn
  When the sample document is opened in MS Word 2007
  And the same document is opened in AOO
  Then the document opens successfully in AOO
  When the bookmark as cross reference is checked in the MS Word display and the AOO display
  Then the display in AOO Writer is the same as the display in MS Word
