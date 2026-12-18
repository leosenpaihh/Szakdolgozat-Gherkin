# Csoport: 28
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-673_Apply_Bullets_from_menu.html
# Teszt: AOOTest-678_Apply_Outline_to_paragraph.html
# Teszt: AOOTest-675_Apply_Graphic_to_paragraph.html
# Teszt: AOOTest-674_Apply_Bullets_from_toolbar.html
# Teszt: AOOTest-676_Apply_Numbering_from_menu.html

Feature: Bullets and Numbering Management

  Background:
    Given a new text document is opened
    And some paragraphs are inputted

  Scenario Outline: Apply formatting styles from menu
    When I move the cursor in one paragraph
    And I select menu Format then Bullets and Numbering and the <tab> tab
    Then the <style_type> style is applied to the paragraph
    When I reopen Bullets and Numbering dialog and select another style and OK
    Then the new <style_type> style is applied to the paragraph
    When I select multiple paragraphs and apply <style_type>
    Then the <style_type> style is applied to the paragraphs
    When I apply different <style_type> to other paragraphs
    Then the <style_type> styles are applied to the paragraphs

    Examples:
      | tab          | style_type |
      | Bullets      | Bullets    |
      | Numbering    | Numbering  |
      | Graphics     | Graphic    |

  Scenario: Apply Outline to paragraph
    When I move the cursor in one paragraph
    And I select menu Format then Bullets and Numbering in Outline tab
    Then the Outline style is applied to the paragraph
    When I move the cursor to the end of the paragraph and press Enter then Tab key
    Then Level 2 is created
    When I input some text and press Enter then Tab key
    Then Level 3 is created
    When I repeat the process to create sub levels
    And I select all levels and apply another Outline
    Then the Outline style is applied to the paragraphs

  Scenario: Apply Bullets from toolbar
    Given the Context Sensitive bar is shown
    When I move the cursor in one paragraph
    And I click Bullets icon from toolbar
    Then the default Bullets style is applied to the paragraph
    When I click Bullets icon from toolbar again
    Then the Bullets style is removed
    When I select multiple paragraphs
    And I click Bullets icon from toolbar
    Then the default Bullets style is applied to the paragraphs
    When I click Bullets icon from toolbar again
    Then the default Bullets styles are removed
