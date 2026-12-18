# Csoport: 26
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-660_TOC_-_Background_-_Color.html
# Teszt: AOOTest-665_TOC_-_Entries_Structures.html
# Teszt: AOOTest-661_TOC_-_Background_-_Graphic.html

Feature: Table of Contents Generation

  Background:
    Given a new Text Document
    
  Scenario Outline: Insert and edit Table of Contents
    When I input 3 paragraphs and apply Heading 1-3 style to them for each paragraph
    And I select menu Insert -) Indexes and Tables -) Indexes and Tables -) <tab>
    Then the Indexes and Tables dialog pops up
    And I select <type> from <tab> and confirm
    Then the TOC is inserted
    And I edit the TOC, select <tab> tab, apply <style>, and confirm
    Then it is successfully applied

  Examples:
    | tab       | type      | style                           |
    | Background| Color     | other color                     |
    | Entries   | Entries   | other style to the buttons      |
    | Background | Graphic   | Area option                     |
    | Background | Graphic   | Position option, Left           |
