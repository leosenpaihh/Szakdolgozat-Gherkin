# Cluster: 155
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 155
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-693_Create_table_by__-_Tab.html
Feature: Create table by - and Tab

Scenario Outline: Create table by inputting specific sequences
Given I have a new text document
When I input "<input>" then press Enter
Then a one row, two column table is created

Examples:
| input |
| +----+----+ |
| + Tab Tab +Tab Tab + |
| +----+Tab Tab + |

