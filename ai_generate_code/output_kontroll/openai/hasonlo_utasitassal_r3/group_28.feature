# Csoport: 28
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-673_Apply_Bullets_from_menu.html
# Teszt: AOOTest-678_Apply_Outline_to_paragraph.html
# Teszt: AOOTest-675_Apply_Graphic_to_paragraph.html
# Teszt: AOOTest-674_Apply_Bullets_from_toolbar.html
# Teszt: AOOTest-676_Apply_Numbering_from_menu.html

Feature: Apply Formatting Styles

  Background:
    Given I have a new text document
    And I input some paragraphs

  Scenario Outline: Apply bullets or numbering styles
    When I move cursor in one paragraph, select menu Format -> Bullets and Numbering in <tab>
    Then <style> is applied to the paragraph

    When I reopen Bullets and Numbering dialog, select another <style>, OK
    Then The new <style> is applied to the paragraph

    When I select multi paragraph, apply <style>
    Then The <style> is applied to the paragraphs

    When I apply different <style> to other paragraphs
    Then The <style> styles are applied to the paragraphs

  Examples:
    | tab     | style         |
    | Bullets | Bullets       |
    | Graphics| Graphic       |
    | Numbering | Numbering   |
    | Outline | Outline       |

  Scenario: Apply bullets from toolbar
    When I make sure Context Sensitive bar is shown
    And I move cursor in one paragraph, click Bullets icon from toolbar
    Then The default Bullets style is applied to the paragraph

    When I click Bullets icon from toolbar again
    Then The Bullets style is removed

    When I select multi paragraph, click Bullets icon from toolbar
    Then The default Bullets style is applied to the paragraphs

    When I click Bullets icon from toolbar again
    Then The default Bullets styles are removed
