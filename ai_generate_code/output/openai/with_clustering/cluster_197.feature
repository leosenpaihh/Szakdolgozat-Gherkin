# Cluster: 197
# AI: OPENAI
# Tesztesetek száma: 3

Feature: Spreadsheet Document Filtering

  Background:
    Given a spreadsheet document

  Scenario Outline: Create spreadsheet document and input data
    When <action> 
    And input the following data in range A1:C24:
      | Month | Sales |
      | <value1> | <value2> |
      | <value3> | <value4> |
      | <value5> | <value6> |
      | <value7> | <value8> |
      | <value9> | <value10> |
      | <value11> | <value12> |

    Examples:
      | action                                       | value1 | value2 | value3 | value4 | value5 | value6 | value7 | value8 | value9 | value10 | value11 | value12 |
      | Create a spreadsheet document then create   | Jan    | 1200   | Jan    | 1500   | Jan    | 1800   | Jan    | 1600   | Jan    | 1200    | Jan     | 1500    |
      | Create a spreadsheet document then input     | Jan    | 1200   | Jan    | 1500   | Jan    | 1800   | Jan    | 1600   | Jan    | 1200    | Jan     | 1500    |
      | Create a new spreadsheet document and input  | Jan    | 1200   | Jan    | 1500   | Jan    | 1800   |         |         |         |         |         |         |