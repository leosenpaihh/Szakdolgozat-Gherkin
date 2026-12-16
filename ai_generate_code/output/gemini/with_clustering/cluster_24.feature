# Cluster: 24
# AI: GEMINI
# Tesztesetek száma: 6

Feature: Data Validity Criteria

Background:
Given a new spreadsheet
And I select a cell range
And I open the Data Validity dialog
And I select the Criteria tab

Scenario Outline: Validate data entry based on defined criteria
When I select <allow_type> from the Allow dropdown
And I configure the Error Alert to show a message for invalid values
And I click OK
And I input <input_value> into the range
And I press Enter
Then I should see <expected_result>

Examples: Data Validity Rules
| allow_type    | input_value | expected_result          |
| Text length   | 15          | No message dialog        |
| Text length   | 10          | No message dialog        |
| Text length   | 9           | A stop message dialog    |
| Text length   | " "         | A stop message dialog    |
| Time          | 27:00       | No message dialog        |
| Time          | 21:00       | No message dialog        |
| Time          | 1.125       | No message dialog        |
| Time          | 0.875       | No message dialog        |
| Time          | 03:00:01    | A stop message dialog    |
| Time          | 20:59:59    | A stop message dialog    |
| Time          | 1.126       | A stop message dialog    |
| Time          | 0.874       | A stop message dialog    |
| Time          | letters     | A stop message dialog    |
| Time          | 24:00       | No message dialog        |
| Time          | 12:00       | A stop message dialog    |
| Date          | 02/01/08    | No message dialog        |
| Date          | 01/02/08    | No message dialog        |
| Date          | 01/01/08    | A stop message dialog    |
| Date          | 12/31/07    | A stop message dialog    |
| Decimal       | 0.33333333  | No message dialog        |
| Decimal       | =1/3        | No message dialog        |
| Decimal       | 0.3         | A stop message dialog    |
| Decimal       | 0.333333333 | A stop message dialog    |
| Decimal       | letters     | A stop message dialog    |
| Date          | 12/31/07    | No message dialog        |
| Date          | 03/02/08    | No message dialog        |
| Date          | 01/01/08    | A stop message dialog    |
| Date          | 03/01/08    | A stop message dialog    |
| Date          | 01/02/08    | A stop message dialog    |
| Date          | 02/29/08    | A stop message dialog    |
| Date          | letters     | A stop message dialog    |
| Whole Numbers | 99          | No message dialog        |
| Whole Numbers | 100         | No message dialog        |
| Whole Numbers | 101         | A stop message dialog    |
| Whole Numbers | 45.5        | A stop message dialog    |
| Whole Numbers | letters     | A stop message dialog    |