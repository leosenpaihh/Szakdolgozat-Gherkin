# Csoport: 119
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-674_Apply_Bullets_from_toolbar.html
# Teszt: AOOTest-1953_Animation-Extrance-Checkerboard_Across_Direction_Effect.html

Feature: Bullet Application and Animation Testing

  Background:
    Given a user is using AOO application

  Scenario Outline: Applying and removing bullets from the toolbar
    Given the user creates a new text document
    When the user inputs some paragraphs
    And the context-sensitive bar is shown
    And the user moves the cursor in one paragraph
    And the user clicks the bullets icon from the toolbar
    Then the default bullets style is applied to the paragraph
    When the user clicks the bullets icon from the toolbar again
    Then the bullets style is removed
    When the user selects multiple paragraphs
    And the user clicks the bullets icon from the toolbar
    Then the default bullets style is applied to the paragraphs
    When the user clicks the bullets icon from the toolbar again
    Then the default bullets styles are removed

  Scenario: Checking animation support for Checkerboard Across Direction Effect
    Given the user has an apache.org account to access sample documents
    When the user opens the sample document FFCMS2007FFCSD_Animation_Checkerboard0010.pptx in MS PowerPoint 2007
    And the user plays it by the main menu
    Then the animation effect is displayed
    When the user opens it in AOO
    Then it can be opened successfully
    When the user plays it by the main menu
    Then the animation displays the same between MS PowerPoint and AOO Impress
