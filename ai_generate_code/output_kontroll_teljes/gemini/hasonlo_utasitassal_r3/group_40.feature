# Csoport: 40
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-335_1M_Rows_Sort_Criteria_Sort_third_by.html
# Teszt: AOOTest-339_Sort_Criteria_Sort_third_by.html
# Teszt: AOOTest-337_Sort_Criteria_Sort_first_by.html
# Teszt: AOOTest-338_Sort_Criteria_Sort_second_by.html
# Teszt: AOOTest-350_Support_1024ColumnsSort_Criteria_Sort_first_by.html

Feature: Spreadsheet Data Sorting

Background:
Given the user has launched the application and created a spreadsheet document
And the user has input data into the spreadsheet

Scenario Outline: Sort criteria functionality
Given the user selects Data and then Sort from the main menu
Then the Sort dialog pops up
When the user selects an item in Sort by list and chooses <sort_by_order> then clicks OK
Then the data is sorted by the selected item <sort_by_order>
And the user performs Undo and Redo operations multiple times and verifies they work correctly
And the user saves and closes the document
When the user re-opens the document and selects the data and clicks Data and Sort
And the user updates the sort criteria in <then_by_field> to <then_by_order> and clicks OK
Then the data is sorted by <sort_by_order> in Sort by and by <then_by_order> in <then_by_field>
And the user clicks Data and Sort to verify the tiered sorting order
And the user performs Undo and Redo operations and verifies they work correctly
And the user saves and closes the document
Then the re-opened document maintains the sort order

Examples:
| sort_by_order | then_by_field | then_by_order |
| Ascending     | Then by       | Descending    |

Scenario Outline: Simple sort criteria functionality
Given the user selects Data and then Sort from the main menu
Then the Sort dialog pops up
When the user selects an item in Sort by list and chooses Ascending then clicks OK
Then the data is sorted by the selected item Ascending
And the user performs Undo and Redo operations multiple times and verifies they work correctly
And the user saves and closes the document
When the user re-opens the document and selects the data and clicks Data and Sort
And the user changes the item in Sort by list to <sort_by_order> and clicks OK
Then the data is sorted by the selected item <sort_by_order>

Examples:
| sort_by_order |
| Descending    |

Scenario Outline: Secondary sort criteria functionality
Given the user selects Data and then Sort from the main menu
Then the Sort dialog pops up
When the user selects an item in Sort by list and chooses Ascending then clicks OK
Then the data is sorted by the selected item Ascending
And the user performs Undo and Redo operations multiple times and verifies they work correctly
And the user saves and closes the document
When the user re-opens the document and selects the data and clicks Data and Sort
And the user selects an item in Then by list and chooses <then_by_order> then clicks OK
Then the data is sorted first by the initial item Ascending then sorted second by the selected item <then_by_order>

Examples:
| then_by_order |
| Descending    |
