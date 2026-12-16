# Cluster: 28
# AI: OPENAI
# Tesztesetek száma: 5

# Source: AOOTest-673_Apply_Bullets_from_menu.html
Feature: Apply Bullets from Menu

  Background:
    Given a new text document is created
    And some paragraphs are inputted

  Scenario: Apply bullets to a single paragraph
    When the cursor is moved in one paragraph
    And the menu Format -> Bullets and Numbering -> Bullets tab is selected
    Then the Bullets style is applied to the paragraph

  Scenario: Change bullets style in dialog
    When the Bullets and Numbering dialog is reopened
    And another style is selected
    And OK is clicked
    Then the new Bullets style is applied to the paragraph

  Scenario: Apply bullets to multiple paragraphs
    When multiple paragraphs are selected
    And bullets are applied
    Then the Bullets style is applied to the paragraphs

  Scenario: Apply different bullets to other paragraphs
    When different Bullets styles are applied to other paragraphs
    Then the Bullets styles are applied to the paragraphs

  Scenario: Importance of bullets
    Given the importance of bullets is noted
    Then the significance of using bullets is recognized

# Source: AOOTest-678_Apply_Outline_to_paragraph.html
Feature: Apply Outline to Paragraph

  Background:
    Given a new text document

  Scenario: Applying Outline styles to paragraphs
    When I input some paragraphs
    And I move the cursor in one paragraph and select the menu Format - Bullets and Numbering in the Outline tab
    Then the Outline style is applied to the paragraph
    When I move the cursor to the end of the paragraph, press Enter and then press the Tab key
    Then Level 2 is created
    When I input some text, press Enter and then press the Tab key
    Then Level 3 is created
    When I repeat the previous step several times
    Then the sub levels are created
    When I select all levels and apply another Outline
    Then the Outline style is applied to the paragraphs

# Source: AOOTest-675_Apply_Graphic_to_paragraph.html
Feature: Apply Graphic to Paragraph

  Background: 
    Given a new text document created

  Scenario: Apply graphic style to a single paragraph
    When input some paragraphs
    And move cursor in one paragraph and select menu Format -> Bullets and Numbering in Graphics tab
    Then the graphic style is applied to the paragraph

  Scenario: Change graphic style for a paragraph
    When reopen the Bullets and Numbering dialog and select another graphic style
    And click OK
    Then the new graphic style is applied to the paragraph

  Scenario: Apply graphic style to multiple paragraphs
    When select multiple paragraphs
    And apply graphic style
    Then the graphic style is applied to the paragraphs

  Scenario: Apply different graphic styles to other paragraphs
    When apply different graphic to other paragraphs
    Then the graphic styles are applied to the paragraphs

  Scenario: Manual importance
    Given importance is noted

# Source: AOOTest-674_Apply_Bullets_from_toolbar.html
Feature: Apply Bullets from Toolbar

  Background:
    Given I have opened a new text document

  Scenario: Applying and Removing Bullet Styles
    When I input some paragraphs
    Then the context-sensitive bar should be shown
    
    When I move the cursor in one paragraph and click the Bullets icon from the toolbar
    Then the default Bullets style should be applied to the paragraph
    
    When I click the Bullets icon from the toolbar again
    Then the Bullets style should be removed
    
    When I select multiple paragraphs and click the Bullets icon from the toolbar
    Then the default Bullets style should be applied to the paragraphs
    
    When I click the Bullets icon from the toolbar again
    Then the default Bullets styles should be removed

# Source: AOOTest-676_Apply_Numbering_from_menu.html
Feature: Apply Numbering from Menu

  Background:
    Given a text document is created
    And some paragraphs are inputted

  Scenario: Apply Numbering to a single paragraph
    When the cursor is moved in one paragraph
    And the menu Format is selected
    And Bullets and Numbering in the Numbering type tab is chosen
    Then the Numbering style is applied to the paragraph

  Scenario: Change Numbering style for a paragraph
    When the Bullets and Numbering dialog is reopened
    And another style is selected
    And OK is clicked
    Then the new Numbering style is applied to the paragraph

  Scenario: Apply Numbering to multiple paragraphs
    When multiple paragraphs are selected
    And Numbering is applied
    Then the Numbering style is applied to the paragraphs

  Scenario: Apply different Numbering to other paragraphs
    When different Numbering is applied to other paragraphs
    Then the Numbering styles are applied to the paragraphs

  Scenario: Manual Input
    Given the importance of manual input is considered
    Then it is noted

