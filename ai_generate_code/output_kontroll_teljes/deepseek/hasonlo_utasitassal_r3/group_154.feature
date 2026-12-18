# Csoport: 154
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-656_Default_jumping_TOC--Insert_index_and_Table_dialog_-_UI.html
# Teszt: AOOTest-655_Default_jumping_TOC--default_Character_style.html

Feature: Default jumping TOC - Insert Index and Tables dialog UI

  Scenario: Toggle preview checkbox and verify level settings
    Given a new text document is open
    And two paragraphs are entered
    And the first paragraph is assigned Heading 1 style
    And the second paragraph is assigned Heading 2 style
    When the user opens the Insert Index and Tables dialog
    Then the Insert Index/Table dialog should pop up
    When the user unchecks the Preview checkbox
    Then the preview should be hidden
    When the user checks the Preview checkbox
    Then the preview should be shown
    And the Level 2-10 settings should remain unchanged

  Scenario: Verify default character style tokens in TOC structure
    Given a new text document is open
    And two paragraphs are entered
    And the first paragraph is assigned Heading 1 style
    And the second paragraph is assigned Heading 2 style
    When the user opens the Insert Index and Tables dialog
    Then the Insert Index/Table dialog should pop up
    And the LS and LE tokens in the Structure of TOC should have default character style values
    And the Level 2-10 character style values should match the default values
