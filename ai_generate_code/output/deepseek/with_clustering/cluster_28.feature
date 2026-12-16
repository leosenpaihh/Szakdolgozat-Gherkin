# Cluster: 28
# AI: DEEPSEEK
# Tesztesetek száma: 5

Feature: Apply Bullets, Numbering, Outline, and Graphic styles to paragraphs

  Background:
    Given a new Text Document is created
    And some paragraphs are input

  Scenario Outline: Apply and change styles from the menu
    Given the cursor is in one paragraph
    When the user selects menu Format - Bullets and Numbering in the <tab> tab
    Then the <style> style is applied to the paragraph
    When the user reopens the Bullets and Numbering dialog, selects another <style> style, and clicks OK
    Then the new <style> style is applied to the paragraph
    When the user selects multiple paragraphs and applies <style>
    Then the <style> style is applied to the paragraphs
    When the user applies different <style> styles to other paragraphs
    Then the <style> styles are applied to the paragraphs

    Examples:
      | tab       | style     |
      | Bullets   | Bullets   |
      | Numbering | Numbering |
      | Graphics  | Graphic   |

  Scenario: Apply and remove default Bullets style from toolbar
    Given the Context Sensitive bar is shown
    And the cursor is in one paragraph
    When the user clicks the Bullets icon from the toolbar
    Then the default Bullets style is applied to the paragraph
    When the user clicks the Bullets icon from the toolbar again
    Then the Bullets style is removed
    When the user selects multiple paragraphs and clicks the Bullets icon from the toolbar
    Then the default Bullets style is applied to the paragraphs
    When the user clicks the Bullets icon from the toolbar again
    Then the default Bullets styles are removed

  Scenario: Apply Outline style and create sub levels
    Given the cursor is in one paragraph
    When the user selects menu Format - Bullets and Numbering in the Outline tab
    Then the Outline style is applied to the paragraph
    When the user moves the cursor to the end of the paragraph, presses Enter, and presses Tab
    Then Level 2 is created
    When the user inputs some text, presses Enter, and presses Tab
    Then Level 3 is created
    When the user repeats the previous step several times
    Then the sub levels are created
    When the user selects all levels and applies another Outline
    Then the Outline style is applied to the paragraphs