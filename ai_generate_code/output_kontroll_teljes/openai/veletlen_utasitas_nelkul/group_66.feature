# Csoport: 66
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-244_Graphic_Bullet-complext.html
# Teszt: AOOTest-664_TOC_-_Create_from_-_Outline.html

Feature: AOO Test Cases for Document Handling

Background: 
  Given I have AOO installed

Scenario: Importing MS Word 2003 Document with Graphic Bullets
  When I launch AOO and open the sample file
  Then I can open the sample file
  When I go to page 8 and check the complex graphic bullet
  Then it should be the same with MS 2003 office
  When I select some graphic bullets and modify them to another format
  Then the bullets will be modified correctly
  When I select one graphic bullet and delete it
  Then I can delete it successfully
  When I insert some text between two lines of text which have different graphic bullets
  Then the bullet will be added automatically beyond this text
  When I select some complex bullets and increase indent many times
  And I then decrease indent many times
  Then I can increase and decrease indent correctly
  When I undo all previous steps and then redo all previous steps
  Then I can redo and undo correctly
  When I save the sample file in *.doc type and reopen it with AOO
  Then I can open it and all graphic bullets are shown correctly
  When I save the sample file in *.odt type and reopen it with AOO
  Then I can open it and all graphic bullets are shown correctly

Scenario: Creating TOC from Outline
  When I create a new Text Document
  And I input 3 paragraphs and apply Heading 1-3 style to them
  When I select menu Insert -> Indexes and Tables -> Indexes and Tables in Index/Table tab
  Then the Indexes and Tables dialog pops up
  When I check off Outline and click OK
  Then TOC is inserted and 3 paragraphs are not in the TOC
  When I reopen the Indexes and Tables dialog by editing the TOC and check on Outline and click OK
  Then TOC is inserted and 3 paragraphs are in the TOC
