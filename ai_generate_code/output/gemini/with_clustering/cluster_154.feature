# Cluster: 154
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Insert Index and Tables dialog functionality

  Background:
    Given a new text document is opened
    And two paragraphs are input
    And the first paragraph is assigned Heading 1 style
    And the second paragraph is assigned Heading 2 style
    When the user navigates to Insert, Indexes and Tables, Indexes and Tables

  Scenario: Verify Preview checkbox functionality
    And the user checks the Preview checkbox
    Then the Insert Index/Table dialog should appear
    And the Preview should be displayed
    And the settings for Levels 2-10 should match Level 1

  Scenario: Verify default Character styles for TOC structure
    Then the Insert Index/Table dialog should appear
    And the LS and LE tokens in the Structure of the TOC should have default character styles
    And the settings for Levels 2-10 should match Level 1