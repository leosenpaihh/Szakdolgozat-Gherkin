# Cluster: 93
# AI: DEEPSEEK
# Tesztesetek száma: 3

Feature: Table of Contents creation and configuration

  Scenario Outline: Create TOC with outline or index marks and protected changes
    Given a new text document is created
    When the user enters <paragraphs> and applies <style> to each paragraph
    And the user opens the Indexes and Tables dialog
    And the user sets the TOC title to "<title>"
    And the user selects "<type>" from the Type combo box
    And the user checks "<option>" and sets "<level>" and clicks OK
    Then the TOC is inserted and <expected> are <presence> in the TOC
    When the user reopens the Indexes and Tables dialog by editing the TOC
    And the user toggles "<option>" to "<new_option>" and clicks OK
    Then the TOC content <modifiable> be modified

    Examples:
      | paragraphs | style | title | type | option | level | expected | presence | new_option | modifiable |
      | 10 paragraphs | Heading 1-10 | My TOC | Table of Contents | Protected against manual changes | 5 | 10 levels | included | unchecked | cannot |
      | 3 paragraphs | Heading 1-3 | My TOC | Table of Contents | Outline | 3 | 3 paragraphs | not included when unchecked and included when checked | checked | can |
      | 3 paragraphs | Heading 1-3 | My TOC | Table of Contents | Index marks | 3 | 3 paragraphs | not included when unchecked and included when checked | checked | can |