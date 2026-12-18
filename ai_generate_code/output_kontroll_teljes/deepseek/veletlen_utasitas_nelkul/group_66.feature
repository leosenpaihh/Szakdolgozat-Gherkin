# Csoport: 66
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-244_Graphic_Bullet-complext.html
# Teszt: AOOTest-664_TOC_-_Create_from_-_Outline.html

Feature: Graphic bullet import and editing

Scenario: Import MS Word 2003 document with graphic bullets into Symphony
Given the purpose is the MS Word 2003 Document containing graphic bullets can be imported into Symphony correctly
When launch AOO and open the sample file
Then can open the sample file
When go to page8 and check the complex graphic bullet
Then it should be same with MS 2003 office
When select some graphic bullet and modify to other format graphic bullet
Then bullet will be modified correctly
When select one graphic bullet and delete it
Then can delete successfully
When insert some text between two line text which have different graphic bullets
Then bullet will be added automatically beyond this text
When select some complex bullets and increase indent many times and then decrease indent many times
Then can increase\decrease indent correctly
When undo all previous steps then redo all previous steps
Then redo\undo correctly
When save the sample file in *.doc type and reopen it with AOO
Then can open it and all graphic bullet is shown correctly
When save the sample file in *.odt type and reopen it with AOO
Then can open it and all graphic bullet is shown correctly

Feature: TOC create from outline

Scenario: Create TOC from outline
Given New a Text Document
When input 3 paragraphs and apply Heading 1-3 style to them for each paragraph
When select menu Insert->Indexes and Tables->Indexes and Tables in Index/Table tab
Then Indexes and Tables dialog pops up
When check off Outline and OK
Then TOC is inserted and 3 paragraphs are not in the TOC
When reopen Indexes and Tables dialog by editing the TOC and check on Outline and OK
Then TOC is inserted and 3 paragraphs are in the TOC
