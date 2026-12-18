# Csoport: 119
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-674_Apply_Bullets_from_toolbar.html
# Teszt: AOOTest-1953_Animation-Extrance-Checkerboard_Across_Direction_Effect.html

Feature: Apply Bullets from toolbar

  Background:
    Given I have a new Text Document

  Scenario Outline: Toggle bullets on text
    Given I have input some paragraphs and the context sensitive bar is shown
    When I select <selection_type>
    And I click the Bullets icon from the toolbar
    Then the default Bullets style is applied to the <selection_type>
    When I click the Bullets icon from the toolbar again
    Then the Bullets style is removed from the <selection_type>

    Examples:
      | selection_type   |
      | one paragraph    |
      | multi paragraphs |

Feature: Animation Entrance Checkerboard Across Direction Effect

  Scenario: Verify OOXML Checkerboard Across Direction Effect in AOO Impress
    Given I have the sample document FFCMS2007FFCSD_Animation_Checkerboard0010.pptx
    When I open the document in AOO
    Then it is opened successfully
    And playing the animation by main menu displays the same effect as in MS PowerPoint 2007
