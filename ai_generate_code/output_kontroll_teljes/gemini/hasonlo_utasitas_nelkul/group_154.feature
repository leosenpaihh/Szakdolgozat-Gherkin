# Csoport: 154
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-656_Default_jumping_TOC--Insert_index_and_Table_dialog_-_UI.html
# Teszt: AOOTest-655_Default_jumping_TOC--default_Character_style.html

Feature: Table of Contents Index and Tables Dialog

Scenario: Default jumping TOC - Insert index and Table dialog UI
Given a new text document
And I input two paragraphs
When I assign the first paragraph to Heading 1 style
And I assign the second paragraph to Heading 2 style
And I click Insert then Index and Tables then Indexes and Tables
Then the Insert Index/Table dialog should pop up
And I check the Preview check box
Then the preview should be displayed
And I check the level 2-10 settings
Then the settings should be the same as the initial setup

Scenario: Default jumping TOC - default Character style
Given a new text document
And I input two paragraphs
When I assign the first paragraph to Heading 1 style
And I assign the second paragraph to Heading 2 style
And I click Insert then Indexes and Tables then Indexes and Tables
Then the Insert Index/Table dialog should pop up
And I check the LS and LE tokens in the Structure of TOC
Then the Character Style should have the default value
And I check the level 2-10 settings
Then the settings should be the same as the initial setup
