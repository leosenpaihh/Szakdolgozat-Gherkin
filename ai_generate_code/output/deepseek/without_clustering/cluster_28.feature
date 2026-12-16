# Cluster: 28
# AI: DEEPSEEK
# Tesztesetek száma: 5

# Source: AOOTest-673_Apply_Bullets_from_menu.html
Feature: Apply Bullets from menu

Scenario: Apply and change bullets style on paragraphs
  Given New a Text Document
  And Input some paragraphs
  When Move cursor in one paragraph, select menu Format-)Bullets and Numbering-)Bullets tab
  Then The Bullets style is applied to the paragraph
  When Reopen Bullets and Numbering dialog, select another style,OK
  Then The new Bullets style is applied to the paragraph
  When Select multi paragraph, apply Bullets
  Then The Bullets style is applied to the paragraphs
  When Apply different Bullets to other paragraphs
  Then The Bullets styles are applied to the paragraphs

# Source: AOOTest-678_Apply_Outline_to_paragraph.html
Feature: Apply Outline to paragraph

Scenario: Apply Outline styles and create sub levels in a text document
Given a new Text Document is created
And some paragraphs are input
When the cursor is moved into one paragraph and menu Format->Bullets and Numbering in the Outline tab is selected
Then the Outline style is applied to the paragraph
When the cursor is moved to the end of the paragraph, Enter is pressed, and Tab key is pressed
Then Level 2 is created
When some text is input, Enter is pressed, and Tab key is pressed
Then Level 3 is created
When step 4 is done several times
Then the sub levels are created
When all levels are selected and another Outline is applied
Then the Outline style is applied to the paragraphs

# Source: AOOTest-675_Apply_Graphic_to_paragraph.html
Feature: Apply Graphic to paragraph

Scenario: Apply graphic styles to paragraphs
  Given a new Text Document
  And some paragraphs are input
  When the cursor is moved in one paragraph
  And the menu Format-Bullets and Numbering is selected in the Graphics tab
  Then the Graphic style is applied to the paragraph
  When the Bullets and Numbering dialog is reopened
  And another Graphic style is selected and OK is clicked
  Then the new Graphic style is applied to the paragraph
  When multiple paragraphs are selected
  And a Graphic style is applied
  Then the Graphic style is applied to the paragraphs
  When a different Graphic is applied to other paragraphs
  Then the Graphic styles are applied to the paragraphs

# Source: AOOTest-674_Apply_Bullets_from_toolbar.html
Feature: Apply bullets from toolbar

  Scenario: Apply and remove bullets from toolbar
    Given New a Text Document
    And Input some paragraphs, make sure Context Sensitive bar is shown
    When Move cursor in one paragraph, click Bullets icon from toolbar
    Then The default Bullets style is applied to the paragraph
    When Click Bullets icon from toolbar again
    Then The Bullets style is removed
    When Select multi paragraph, click Bullets icon from toolbar
    Then The default Bullets style is applied to the paragraphs
    When Click Bullets icon from toolbar again
    Then The default Bullets styles are removed

# Source: AOOTest-676_Apply_Numbering_from_menu.html
Feature: Apply Numbering from menu

  Scenario: Apply and change numbering styles through the Bullets and Numbering dialog
    Given a new Text Document is created
    And some paragraphs are input
    When the cursor is moved in one paragraph and the menu Format-Bullets and Numbering is selected in the Numbering type tab
    Then the Numbering style is applied to the paragraph
    When the Bullets and Numbering dialog is reopened and another style is selected and OK is clicked
    Then the new Numbering style is applied to the paragraph
    When multiple paragraphs are selected and Numbering is applied
    Then the Numbering style is applied to the paragraphs
    When different Numbering is applied to other paragraphs
    Then the Numbering styles are applied to the paragraphs

  @manual
  Scenario: Manual verification
    Given the Importance is noted
    Then the results are verified manually

