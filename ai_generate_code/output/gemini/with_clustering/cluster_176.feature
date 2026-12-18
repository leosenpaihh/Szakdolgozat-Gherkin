# Cluster: 176
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Text and Cell Properties - Font Effects

  Background:
    Given a new spreadsheet is created

  Scenario Outline: Verify overline color application in Font Effects
    Given I input text into a cell and select it
    When I enter the Format Cells dialog and activate the Font Effects tab
    And I select an overlining option "<Overlining>"
    Then the overline color should be enabled if overlining is not "(Without)" or blank
    And the overline color should be disabled if overlining is "(Without)" or blank
    When I select an overline color "<Color>" and click OK
    Then the overline color should be applied to the cell
    And the settings should persist after saving and reopening the file

    Examples:
      | Overlining | Color |
      | (Without)  | Automatic |
      | Single     | Red       |
      | Double     | Blue      |

  Scenario Outline: Verify individual words effect for overlining, strikethrough, and underlining
    Given I input words into a cell and select the cell
    When I enter the Format Cells dialog and activate the Effects tab
    And I set the effect "<EffectType>" to "<EffectOption>"
    Then the Individual words check box should be enabled
    When I check the Individual words box and click OK
    Then the "<EffectType>" should be applied to individual words in the cell
    And the settings should persist after saving and reopening the file

    Examples:
      | EffectType    | EffectOption |
      | Overlining    | Single       |
      | Strikethrough | Single       |
      | Underlining   | Single       |