# Csoport: 63
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-339_Sort_Criteria_Sort_third_by.html
# Teszt: AOOTest-2002_Animation-Extrance-Fly_In_From_Top_Effect.html

Feature: Data Sorting and Animation Effects

  Scenario: Sort data using multiple criteria
    Given I have created a sc document with data
    When I open the Sort dialog from the Data menu
    And I sort by "<sort_by_item>" in "Ascending" order
    And I save and close the document
    And I re-open the document
    And I open the Sort dialog and set "Then by" to "<then_by_item_1>" in "Descending" order
    And I open the Sort dialog and set "Then by" to "<then_by_item_2>" in "Descending" order
    Then the data should be sorted by "<sort_by_item>" ascending, "<then_by_item_1>" descending, and "<then_by_item_2>" descending
    And undo and redo operations should work correctly
    And the sort order should be preserved after saving and reopening the document

    Examples:
      | sort_by_item | then_by_item_1 | then_by_item_2 |
      | Column A     | Column B       | Column C       |

  Scenario: Verify Fly In From Top entrance animation
    Given a sample document "FFCMS2007FFCSD_Animation_Fly0040.pptx"
    When I open the document in AOO
    Then the document should open successfully
    And playing the animation should display the same effect as in MS PowerPoint
