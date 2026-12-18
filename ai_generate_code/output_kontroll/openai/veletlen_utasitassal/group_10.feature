# Csoport: 10
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-745_Adjust_chart_Chart_type_Net.html
# Teszt: AOOTest-1911_Animation-Emphasis-Basic-Red_Color_Teeter_Effect.html
# Teszt: AOOTest-1962_Footnotes_Endnotes_column.html
# Teszt: AOOTest-378_Cell_is_not_locked_after_switch_from_validity_cell_to_source_cells.html
# Teszt: AOOTest-68_TOCSettings-BuiltInFormat-Formal.html

Feature: AOO Test Cases

  Background:
    Given the user has access to the application and necessary sample documents

  Scenario Outline: Verify chart creation and editing functionality
    Given the user launches the application and creates a new document
    And the user inputs data as follows:
      | Item         | Units | Counts | Total   |
      | Binders      | 3.00  | 38     | 114.00  |
      | Desk         | 5.00  | 47     | 235.00  |
      | PEN          | 8.00  | 34     | 272.00  |
      | Pen Sets     | 12.00 | 15     | 180.00  |
      | Pencils      | 1.00  | 55     | 55.00   |
    When the user selects a range from the data and clicks Insert -> Chart
    And the user clicks the Finish button
    And the user double-clicks the chart to enter chart edit mode
    Then the user checks that the chart type dialog pops up
    And the user checks 'Net' in the left panel
    And the user selects a type from the type list
    And the user checks the option 'Stack series' and chooses 'On top' or 'Percent'
    And the user clicks OK
    And the user saves and closes the document then reopens it
    Then the user verifies that the chart setting is not lost

  Scenario Outline: Verify animation support in AOO
    Given the user opens the sample document "<SampleDocument>"
    When the user plays the animation effect
    Then the user verifies it can be opened successfully in AOO
    And the user plays it again in AOO
    Then the user verifies the display is the same between MS PowerPoint and AOO Impress

  Examples:
    | SampleDocument                                            |
    | FFCMS2007FFCSD_Animation_Teeter0020.pptx                |

  Scenario Outline: Verify footnotes and endnotes support in AOO
    Given the user opens the sample document "<SampleDocument>"
    When the user checks the bookmark as cross reference
    Then the user verifies the display in step 2 is the same as in step 1 in AOO Writer

  Examples:
    | SampleDocument                                        |
    | MS2007FFCSW_CrossReference_Bookmark0000.docx       |

  Scenario: Verify cell editability after validity switch
    Given the user opens the sample file
    When the user selects a value for Cell F19
    And the user selects F14 (Any cell from Cell F14 to F17)
    And the user tries to enter edit mode
    Then the user verifies cells in sheet1 are editable
    And the user repeats several times

  Scenario: Verify built-in TOC styles in AOO
    Given the user opens the sample file
    When the user checks the TOC in the first page
    Then the user compares it with that in MS Word 2003
    And the user verifies that the jump function works well
    When the user updates the TOC
    Then the user verifies the TOC after update is the same as before update
