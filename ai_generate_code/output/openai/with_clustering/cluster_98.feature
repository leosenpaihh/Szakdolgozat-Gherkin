# Cluster: 98
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 98
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-397_FFC252FFCSC_XML_Datarange0235Ignore_blank_-_Date_00026.html
Feature: Data Validation in OpenOffice

  Background:
    Given the application is launched

  Scenario: Verify Ignore Blank - Date functionality
    When I open the sample file 'FFC252FFCSC_XML_Datarange0235.xml'
    Then the sample file is opened correctly
    When I select any cell of the table
    And I double click it and delete its content
    Then the content can be deleted successfully
    When I open the sample file 'FFC252FFCSC_XML_Datarange0235.xls'
    Then the sample file is opened correctly
    When I repeat the same action
    Then the content can be deleted successfully

