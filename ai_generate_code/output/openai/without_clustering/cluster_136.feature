# Cluster: 136
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-659_Default_jumping_TOC--Save_and_open_for_TOC.html
Feature: Jumping TOC Functionality

  Background:
    Given a document with two pages
    And the first paragraph assigned to Heading 1 style
    And the second paragraph assigned to Heading 2 style

  Scenario: Save and open document with TOC
    When I input two paragraphs in page 1 and then two paragraphs in page 2
    And I click 'Insert-)Indexes and Tables-)Indexes and Tables...'
    Then the Insert Index/Table dialog should pop up
    And I click the OK button
    Then a default Index and Table should be inserted correctly
    And I save the document
    Then the document should save correctly
    And I reopen the document
    Then the document should open correctly

  Scenario: Test TOC functionality
    When I move the mouse on the third TOC item
    And I press the Ctrl key and then click any part of the third item
    Then it should jump to the first paragraph of page 2

# Source: AOOTest-654_Default_jumping_TOC--CtrlClick_will_do_jumping_in_multi-pages.html
Feature: Test jumping Table of Contents functionality with Ctrl click 

Background: 
  Given there is a document with two pages
  And the first paragraph is assigned to Heading 1 style
  And the second paragraph is assigned to Heading 2 style

Scenario: Ctrl click on third TOC item should jump to first paragraph of page 2
  When the Insert Index/Table dialog appears
  And the OK button is clicked
  Then a default Index and Table should be inserted correctly
  When the mouse is moved on the third TOC item
  And the Ctrl key is pressed and any part of the third item is clicked
  Then it should jump to the first paragraph of page 2

Scenario: Click on fourth TOC item should not jump
  When the mouse is moved on the fourth TOC item
  And any part of the item is clicked
  Then there should be no jumping
  When the Ctrl key is pressed and any part of the fourth item is clicked
  Then it should jump to the second paragraph of page 2

