# Csoport: 65
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-1959_Animation-Extrance-Color_Typewriter_Effect.html
# Teszt: AOOTest-345_Sort_Options_Include_formats.html
# Teszt: AOOTest-66_TOCSettings-BuiltInFormat-Modern.html

Feature: Animation and Document Feature Verification

  Scenario: Verify Color Typewriter Effect Entrance Animation in Impress
    Given the sample document "FFCMS2007FFCSD_Animation_ColorTypewriter0010.pptx" is available
    When the user opens the document in AOO Impress
    Then the document opens successfully
    And playing the presentation by main menu or pressing F5 displays the same animation as in MS PowerPoint 2007

  Scenario Outline: Sort Options Include Formats
    Given the application is launched and a spreadsheet document is created
    And data with different Currency settings is entered
    When the user selects "<sortBy>" in the "<sortOption>" list and chooses Ascending
    Then the data is sorted ascending "<formatBehavior>" its format
    And Undo and Redo operations work correctly for several times
    When the original data is copied to another sheet
    And the user selects "<sortBy>" in the "<sortOption>" list and chooses Ascending
    Then the data is sorted ascending without its format
    And Undo and Redo operations work correctly for several times
    When the document is saved, closed, and reopened
    Then the data sort is not lost

    Examples:
      | sortBy | sortOption    | formatBehavior |
      | Units  | Sort by       | including      |
      | Units  | Sort first by | excluding      |

  Scenario: Verify Modern Built-in TOC Format
    Given the sample document with a predefined TOC is available
    When the user checks the TOC on the first page in AOO
    Then the TOC looks the same as in MS Word 2003
    And Ctrl+Click on a TOC entry jumps to the corresponding main content
    When the TOC is updated
    Then the TOC after update is the same as before update
