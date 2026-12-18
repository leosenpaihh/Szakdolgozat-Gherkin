# Csoport: 171
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1948_Cross_reference_heading.html
# Teszt: AOOTest-657_Default_jumping_TOC--Modify_the_TOC.html
# Teszt: AOOTest-1841_Animation-Emphasis-Basic-Grow_Shrink_Both_Direction_Tiny_Amount_Effect.html

Feature: Cross reference heading support in AOO

Scenario: Check OOXML support with Cross reference heading feature
Given the sample document MS2007FFCSW_CrossReference_Bookmark0000.docx from svn is opened in MS Word 2007
When the document is opened in AOO
Then it can be opened successfully
And the bookmark as cross reference display in AOO Writer is the same as in MS Word

Feature: Default jumping TOC modification

Scenario: Modify TOC after changing heading style
Given a new Text Document is created
When two paragraphs are input and the first is assigned Heading 1 style and the second Heading 2 style
Then the styles are assigned correctly
When Insert Index and Tables Indexes and Tables dialog is opened
Then Insert Index/Table dialog pops up
When OK button is clicked
Then a default Index and Table is inserted correctly
When the second paragraph style is changed to Heading 3
And the TOC is right clicked and Update is selected
Then the TOC updates correctly and the Heading 2 changes to Heading 3 in the TOC item

Feature: Animation Emphasis Grow Shrink Both Direction Tiny Amount Effect support in AOO

Scenario: Check OOXML support with Grow/Shrink Both Direction Tiny Amount Basic Emphasis Animation Effect
Given the sample document FFCMS2007FFCSD_Animation_GrowShrink0010.pptx from svn is opened in MS PowerPoint 2007 and played by main menu or F5
When the document is opened in AOO
Then it can be opened successfully
When it is played by main menu or F5
Then it displays the same between MS PowerPoint and AOO Impress
