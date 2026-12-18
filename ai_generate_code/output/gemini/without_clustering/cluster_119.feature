# Cluster: 119
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-2047_Text_Input_Field-Microsoft_Word_binary_filter_2.html
Feature: Text Input Field Microsoft Word binary filter

  Scenario: Verify Input Field behavior in Microsoft Word binary format
    Given AOO Writer is started successfully
    When a new field is created via Create Field Others
    Then the reference is inserted in the Frame successfully
    And the document is saved as a .doc file
    And the input field is checked in Microsoft Office
    Then Input Fields are exported as Microsoft Word FORMTEXT fields

  Scenario: Verify Microsoft Word FILLIN field import and export
    Given a Microsoft Word FILLIN field is imported
    When the document is saved as a .doc file
    And the input field is checked in Microsoft Office
    Then the field is exported as a Microsoft Word FILLIN field
    But the export format remains FILLIN only if the Input Field's help text or tooltip text is empty

# Source: AOOTest-2040_Text_Input_Field-Microsoft_Word_binary_filter.html
Feature: Microsoft Word binary filter for input fields

  Background:
    Given I have started AOO Writer successfully

  Scenario: Create and save input field in MS Word format
    When I create a new field by selecting "Input field" in the "Functions" tab
    And I type the help tip text and click Insert
    And I save the document as a .doc file
    Then the input field should be exported as a Microsoft Word FORMTEXT field

  Scenario Outline: Import and export Microsoft Word FILLIN fields
    When I import a Microsoft Word FILLIN field
    And I save as .doc file
    Then the field should be exported as a Microsoft Word FILLIN field provided the help text is <help_text_status>

    Examples:
      | help_text_status |
      | empty            |

