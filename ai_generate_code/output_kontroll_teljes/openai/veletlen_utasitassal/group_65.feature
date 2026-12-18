# Csoport: 65
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1959_Animation-Extrance-Color_Typewriter_Effect.html
# Teszt: AOOTest-345_Sort_Options_Include_formats.html
# Teszt: AOOTest-66_TOCSettings-BuiltInFormat-Modern.html

Feature: Animation and Sort Options Verification

  Background:
    Given the user has an apache.org account to access sample documents

  Scenario Outline: Verify Color Typewriter Effect Animation in AOO
    Given the user opens the sample document "<sample_document>" in MS PowerPoint 2007
    When the user plays the presentation
    Then the animation effect should be visible
    And the user opens the same document in AOO
    Then it should open successfully
    When the user plays the presentation in AOO
    Then the animation effect should display the same as in MS PowerPoint

    Examples:
      | sample_document                                             |
      | FFCMS2007FFCSD_Animation_ColorTypewriter0010.pptx       |

  Scenario Outline: Sort Options Include Formats Verification
    Given the user launches the application and creates a new document
    When the user inputs data including format "<data_format>"
    Then the sort dialog should pop up
    When the user selects "Units" in 'Sort by' list and chooses 'Ascending'
    Then the data should be sorted by the selected item in ascending order including the format
    When the user undoes and redoes several times
    Then it should work correctly
    When the user copies the original data to another sheet
    When the user selects "Units" in 'Sort first by' list and chooses 'Ascending'
    Then the data should be sorted by the selected item in ascending order without its format
    When the user undoes and redoes several times
    Then it should work correctly
    When the user saves and closes the document
    When the user reopens the document
    Then the data sort should not be lost

    Examples:
      | data_format                      |
      | different Currency setting       |

  Scenario: Verify Built-in TOC Styles in AOO
    Given the sample file is available at "<sample_file>"
    When the user checks the TOC in the first page 
    Then the TOC in AOO should be the same as in MS Word 2003
    And the jump function should work well in AOO
    When the user updates the TOC
    Then the TOC after the update should be the same as before the update

    Examples:
      | sample_file                                                   |
      | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=8 |
