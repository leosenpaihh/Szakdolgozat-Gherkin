# Csoport: 28
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-673_Apply_Bullets_from_menu.html
# Teszt: AOOTest-678_Apply_Outline_to_paragraph.html
# Teszt: AOOTest-675_Apply_Graphic_to_paragraph.html
# Teszt: AOOTest-674_Apply_Bullets_from_toolbar.html
# Teszt: AOOTest-676_Apply_Numbering_from_menu.html

Feature: Document Formatting Features

  Background:
    Given I have a new text document
    And I have input some paragraphs

  Scenario Outline: Apply Bullets or Numbering styles
    When I move the cursor in one paragraph
    And I select menu Format - Bullets and Numbering in <tab>
    Then the <style> style is applied to the paragraph

    Examples:
      | tab       | style                  |
      | Bullets   | Bullets               |
      | Numbering | Numbering             |
      | Graphics  | Graphic               |

  Scenario Outline: Manage multiple paragraphs with styles
    When I select multiple paragraphs
    And I apply <style>
    Then the <style> style is applied to the paragraphs

    Examples:
      | style                  |
      | Bullets               |
      | Numbering             |
      | Graphic               |

  Scenario Outline: Modify existing style
    When I reopen the Bullets and Numbering dialog
    And I select another <style> style
    And I press OK
    Then the new <style> style is applied to the paragraph

    Examples:
      | style     |
      | Bullets   |
      | Numbering |
      | Graphics  |

  Scenario: Remove Bullets or Numbering style
    When I click the Bullets icon from the toolbar
    Then the default Bullets style is applied to the paragraph
    When I click the Bullets icon from the toolbar again
    Then the Bullets style is removed

  Scenario: Apply different styles to various paragraphs
    When I select multiple paragraphs
    And I apply a different <style> to other paragraphs
    Then the <style> styles are applied to the paragraphs

    Examples:
      | style                  |
      | Bullets               |
      | Numbering             |
      | Graphic               |
