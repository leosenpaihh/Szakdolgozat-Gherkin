# Csoport: 28
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-673_Apply_Bullets_from_menu.html
# Teszt: AOOTest-678_Apply_Outline_to_paragraph.html
# Teszt: AOOTest-675_Apply_Graphic_to_paragraph.html
# Teszt: AOOTest-674_Apply_Bullets_from_toolbar.html
# Teszt: AOOTest-676_Apply_Numbering_from_menu.html

Feature: Document Formatting

  Background: 
    Given a New a Text Document
    And Input some paragraphs

  Scenario Outline: Apply formatting styles
    When Move cursor in one paragraph, select menu Format-)Bullets and Numbering <tab>
    Then The <style> is applied to the paragraph
    And Reopen Bullets and Numbering dialog, select another <style>, OK
    Then The new <style> is applied to the paragraph
    When Select multi paragraph, apply <style>
    Then The <style> is applied to the paragraphs
    And Apply different <style> to other paragraphs
    And Manual
    And Importance:

    Examples: 
      | tab              | style         |
      | Bullets tab      | Bullets style |
      | Outline tab      | Outline style |
      | Graphics tab     | Graphic style  |
      | Numbering type tab| Numbering style |

  Scenario: Apply Bullets from toolbar
    Given a New a Text Document
    And Input some paragraphs, make sure Context Sensitive bar is shown
    When Move cursor in one paragraph, click Bullets icon from toolbar
    Then The default Bullets style is applied to the paragraph
    When Click Bullets icon from toolbar again
    Then The Bullets style is removed
    When Select multi paragraph, click Bullets icon from toolbar
    Then The default Bullets style is applied to the paragraphs
    When Click Bullets icon from toolbar again
    Then The default Bullets styles are removed
    And Manual
    And Importance:
