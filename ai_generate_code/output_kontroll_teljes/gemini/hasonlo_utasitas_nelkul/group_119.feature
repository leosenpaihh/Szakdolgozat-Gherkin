# Csoport: 119
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-2047_Text_Input_Field-Microsoft_Word_binary_filter_2.html
# Teszt: AOOTest-2040_Text_Input_Field-Microsoft_Word_binary_filter.html

Feature: Text Input Field Microsoft Word binary filter

  Background:
    Given I have opened AOO Writer

  Scenario: AOOTest-2047 Text Input Field Microsoft Word binary filter 2
    Given I create a new field by navigating to Create, Field, Others
    Then the reference should be inserted in the frame successfully
    When I save the document as a .doc file and open it in MS Office
    Then the input fields should be exported as Microsoft Word FORMTEXT fields
    When I import Microsoft Word FILLIN fields and save as .doc
    Then they should be exported as Microsoft Word FILLIN fields unless help or tooltip text is filled

  Scenario: AOOTest-2040 Text Input Field Microsoft Word binary filter
    Given I create a new field by navigating to Create, Field, Others
    And I switch to the Functions tab
    And I select Input field in the Type list
    And I type the help tip text for the field
    And I click the Insert button and the OK button
    Then the reference should be inserted in the frame successfully
    When I save the document as a .doc file and open it in MS Office
    Then the input fields should be exported as Microsoft Word FORMTEXT fields
    When I import Microsoft Word FILLIN fields and save as .doc
    Then they should be exported as Microsoft Word FILLIN fields unless help or tooltip text is filled
