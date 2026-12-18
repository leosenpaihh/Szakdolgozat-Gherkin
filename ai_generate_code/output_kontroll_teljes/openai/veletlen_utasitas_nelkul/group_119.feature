# Csoport: 119
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-674_Apply_Bullets_from_toolbar.html
# Teszt: AOOTest-1953_Animation-Extrance-Checkerboard_Across_Direction_Effect.html

Feature: Apply Bullets from Toolbar

  Background:
    Given I have a new text document

  Scenario: Apply and remove bullets in a single paragraph
    When I input some paragraphs
    And I ensure the Context Sensitive bar is shown
    And I move the cursor in one paragraph
    And I click the Bullets icon from the toolbar
    Then the default Bullets style is applied to the paragraph
    And I click the Bullets icon from the toolbar again
    Then the Bullets style is removed

  Scenario: Apply bullets to multiple paragraphs
    When I select multiple paragraphs
    And I click the Bullets icon from the toolbar
    Then the default Bullets style is applied to the paragraphs
    And I click the Bullets icon from the toolbar again
    Then the default Bullets styles are removed

Feature: Checkerboard Across Direction Effect in AOO

  Background:
    Given I need an apache.org account to get the sample document

  Scenario: Check OOXML support for animation
    When I open the sample document FFCMS2007FFCSD_Animation_Checkerboard0010.pptx in MS PowerPoint 2007
    And I play it by main menu or press F5
    Then I see the animation effect
    When I open it in AOO
    Then it can be opened successfully
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress
