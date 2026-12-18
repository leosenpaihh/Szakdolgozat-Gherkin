# Csoport: 28
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-673_Apply_Bullets_from_menu.html
# Teszt: AOOTest-678_Apply_Outline_to_paragraph.html
# Teszt: AOOTest-675_Apply_Graphic_to_paragraph.html
# Teszt: AOOTest-674_Apply_Bullets_from_toolbar.html
# Teszt: AOOTest-676_Apply_Numbering_from_menu.html

Feature: Text Formatting in AOO

  Background:
    Given New a Text Document
    And Input some paragraphs

  Scenario Outline: Apply Bullets and Numbering
    When Move cursor in one paragraph, select menu Format-)Bullets and Numbering-)<tab>
    Then The <style> style is applied to the paragraph
    When Reopen Bullets and Numbering dialog, select another <style>, OK
    Then The new <style> style is applied to the paragraph
    When Select multi paragraph, apply <style>
    Then The <style> style is applied to the paragraphs
    When Apply different <style> to other paragraphs
    Then The <style> styles are applied to the paragraphs

    Examples:
      | tab       | style    |
      | Bullets   | Bullets  |
      | Numbering | Numbering |
      | Graphics   | Graphic  |

  Scenario: Apply Bullets from toolbar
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

  Scenario: Apply Outline to paragraphs
    When Move cursor in one paragraph, select menu Format-)Bullets and Numbering in Outline tab
    Then The Outline style is applied to the paragraph
    When Move cursor to the end of the paragraph, Enter, press Tab key
    Then Level 2 is created
    When Input some text, Enter, press Tab key
    Then Level 3 is created
    When Do step 4 several times
    Then The sub levels are created
    When Select all levels, apply another Outline
    Then The Outline style is applied to the paragraphs

  Scenario: Apply Graphic to paragraphs
    When Move cursor in one paragraph, select menu Format-)Bullets and Numbering in Graphics tab
    Then The Graphic style is applied to the paragraph
    When Reopen Bullets and Numbering dialog, select another Graphic style, OK
    Then The new Graphic style is applied to the paragraph
    When Select multi paragraph, apply Graphic style
    Then The Graphic style is applied to the paragraphs
    When Apply different Graphic to other paragraphs
    Then The Graphic styles are applied to the paragraphs

  Scenario: Apply Numbering from menu
    When Move cursor in one paragraph, select menu Format-)Bullets and Numbering in Numbering type tab
    Then The Numbering style is applied to the paragraph
    When Reopen Bullets and Numbering dialog, select another style, OK
    Then The new Numbering style is applied to the paragraph
    When Select multi paragraph, apply Numbering
    Then The Numbering style is applied to the paragraphs
    When Apply different Numbering to other paragraphs
    Then The Numbering styles are applied to the paragraphs
