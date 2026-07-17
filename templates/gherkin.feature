# BDD / Gherkin format
#
# One .feature file per module. Tag every scenario with its type and priority so the
# suite can be filtered (@negative, @edge, @ui, @api, @high). Keep the traceability
# tag (@BRD-3.1) — it is what makes the suite reviewable against requirements.
#
# Declarative over imperative: say "logs in as an active user", not "types into the
# #email input". Imperative Gherkin rots the moment the UI changes.

@auth
Feature: Authentication
  As a registered user
  I want to sign in with my credentials
  So that I can reach my dashboard

  Background:
    Given an active user "qa@example.com" exists

  @positive @high @BRD-3.1
  Scenario: Valid user logs in with correct credentials
    Given I am on the login page
    When I sign in as "qa@example.com" with a valid password
    Then I am redirected to the dashboard within 2 seconds
    And the header displays my name
    And a session cookie is set with the HttpOnly flag

  @negative @high @BRD-3.4
  Scenario: Account locks after five consecutive failed attempts
    Given I am on the login page
    When I submit an incorrect password 5 times
    Then my account is locked
    And I see the error "Account locked. Try again in 15 minutes."
    And signing in with the correct password is still rejected

  @negative @medium @BRD-3.2
  Scenario Outline: Malformed credentials are rejected before submission
    Given I am on the login page
    When I enter "<email>" as my email
    Then I see the inline error "<error>"
    And the sign-in button stays disabled

    Examples:
      | email             | error                       |
      | not-an-email      | Enter a valid email address |
      |                   | Email is required           |
      | qa@              | Enter a valid email address |

# Assumptions
#   1. Lockout duration is 15 minutes — BRD says "temporarily locked" without a value. Confirm with product.
#
# Open Questions
#   1. Does the lockout counter reset on successful login, or only on timer expiry?
