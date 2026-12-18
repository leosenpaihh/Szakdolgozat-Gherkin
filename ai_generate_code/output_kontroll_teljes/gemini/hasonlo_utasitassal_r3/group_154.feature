# Csoport: 154
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-656_Default_jumping_TOC--Insert_index_and_Table_dialog_-_UI.html
# Teszt: AOOTest-655_Default_jumping_TOC--default_Character_style.html

Feature: Table of Contents configuration in Index and Tables dialog

Background:
Given a new text document is opened
And two paragraphs are input
And the first paragraph is assigned Heading 1 style
And the second paragraph is assigned Heading 2 style
And the "Insert > Indexes and Tables > Indexes and Tables" dialog is opened

Scenario: Verify preview functionality in Index and Tables dialog
When the "Preview" checkbox is checked
Then the preview should be displayed
And the level 2-10 settings should reflect the preview configuration

Scenario: Verify default character styles in Index and Tables dialog
When the "Structure" section of the TOC is viewed
Then the "LS" and "LE" tokens should have default character styles
And the level 2-10 character styles should match the level 1 settings
