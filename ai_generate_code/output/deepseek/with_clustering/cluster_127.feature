# Cluster: 127
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Edit input fields in read-only mode

  Background:
    Given Start AOO Writer
    Then Start Successfully

  Scenario: In-place editing of Input Field in read-only mode
    When Create a new field by "Create->Field->Others...", Switch to Functions Tab, Select "Input field" in the Type list area, type the text that you want to display as a help tip when you rest the mouse pointer over the field, Click Insert button, Click OK button
    Then The reference was inserted in Frame successfully
    When Save as .odt file and change file property to read-only
    And Open the document in read-only mode
    And Edit input fields
    Then Enable to edit of Input Fields in read-only mode
    When Check the field shadings for Input Fields
    Then Also the field shadings for Input Fields are visible in read-only mode

  Scenario: In-place editing of User Variable Input Field in read-only mode
    When Create a new field by "Create->Field->Others..."
    Then The reference was inserted in Frame successfully
    When Save as .odt file and change file property to read-only
    And Open the document in read-only mode
    And Edit input fields
    Then Enable to edit of Input Fields in read-only mode
    When Check the field shadings for Input Fields
    Then Also the field shadings for Input Fields are visible in read-only mode