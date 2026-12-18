# Cluster: 54
# AI: OPENAI
# Tesztesetek száma: 2

Feature: SpreadSheet Document Management

  Background:
    Given a new SpreadSheet document exists

  Scenario Outline: Manage Sheet in SpreadSheet
    When <action>
    Then <expected_result>

    Examples:
      | action                                               | expected_result                                         |
      | New a SpreadSheet document                           | The SpreadSheet document create successfully           |
      | Select a Sheet, then rename the Sheet name         | The Sheet name renamed successfully.                   |
      | Save the document                                    | Save successfully                                      |
      | Reopen the saved document, verify the sheet name    | Open the document successfully, the sheet name should same as changed name in step 2 |