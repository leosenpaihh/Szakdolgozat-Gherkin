# Csoport: 63
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-339_Sort_Criteria_Sort_third_by.html
# Teszt: AOOTest-2002_Animation-Extrance-Fly_In_From_Top_Effect.html

Feature: Document Sorting and Animation Effects

  Background:
    Given the application is launched
    And a sc document is created

  Scenario Outline: Verify sorting functionality
    When input some data 
    And click Data-)Sort in the main menu
    Then sort dialog pops up
    When select "<sort_by_item>" in 'Sort by' list and choose "<sort_order>" then click OK
    Then verify data is sorted by the selected item "<sort_by_item>" <sort_order>
    When undo * redo for several times
    Then work correctly
    When save and close document
    When re-open document
    And select the data and click Data-)Sort again
    When change another item in 'Then by' list to "<then_by_item>" and choose "<then_order>" and click OK
    Then verify data is sorted first by the selected item "<sort_by_item>" ascending then sorted by selected item "<then_by_item>" <then_order>
    When click Data-)Sort
    Then verify data is sorted first by the selected item "<sort_by_item>" ascending then sorted by selected item "<then_by_item>" <then_order> then sorted by selected item "<sort_by_second_item>" <second_order>
    When undo * redo 
    Then work correctly
    When save and close document
    When reopen document
    Then verify data sort is not lost

    Examples:
      | sort_by_item    | sort_order  | then_by_item    | then_order | sort_by_second_item | second_order |
      | Item1           | Ascending   | Item2           | Descending | Item3              | Descending    |

  Scenario: Verify animation effect support
    Given the sample document "FFCMS2007FFCSD_Animation_Fly0040.pptx" is opened in MS PowerPoint 2007
    When play it by main menu or press F5
    Then see animation effect
    When open it in AOO
    Then it can be opened successfully
    When play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress
