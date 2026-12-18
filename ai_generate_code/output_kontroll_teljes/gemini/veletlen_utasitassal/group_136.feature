# Csoport: 136
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-675_Apply_Graphic_to_paragraph.html
# Teszt: AOOTest-639_Writer_2D_Chart_ChartWall_BordersTab_Via_ContextMenu_OK.html

Feature: Graphic and Chart formatting in Writer

  Background:
    Given a new text document is opened

  Scenario: Apply graphic to paragraph
    Given some paragraphs are input
    When I move the cursor in a paragraph and select Format then Bullets and Numbering with Graphic tab
    Then the Graphic style is applied to the paragraph
    When I reopen Bullets and Numbering dialog and select another Graphic style
    Then the new Graphic style is applied to the paragraph
    When I select multiple paragraphs and apply a Graphic style
    Then the Graphic style is applied to the paragraphs
    When I apply a different Graphic to other paragraphs
    Then the Graphic styles are applied to the paragraphs

  Scenario Outline: Configure 2D Chart Wall borders
    Given a 2D chart is inserted into the document
    When I double click the chart to open the Chart Wall dialogue and go to the borders tab
    And I set the line style to <style>
    Then the style in the preview area changes
    When I set the border color to <color>
    Then the border color in the preview area changes
    When I set the border width to <width>
    Then the width of the border updates
    When I set the transparency to <transparency>
    Then the border transparency updates
    And I click OK
    Then all selected styles are applied to the chart successfully
    And undo and redo operations work correctly

    Examples:
      | style | color | width | transparency |
      | Solid | Red   | 1pt   | 0%           |
      | Dashed| Blue  | 2pt   | 50%          |
      | Dotted| Green | 3pt   | 100%         |
