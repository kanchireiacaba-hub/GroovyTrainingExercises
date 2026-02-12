Feature: GCash Login and Send Money

  # ---------------- LOGIN ----------------

  Scenario: Successful login with valid MPIN
    Given the GCash app is installed
    And the user opens the GCash app
    When the user enters a valid mobile number
    And the user enters a valid MPIN
    Then the user should be logged in successfully
    And the GCash dashboard should be displayed

  Scenario: Login with incorrect MPIN
    Given the GCash app is installed
    And the user opens the GCash app
    When the user enters a valid mobile number
    And the user enters an incorrect MPIN
    Then an error message "Incorrect MPIN" should be displayed
    And the user should remain on the login screen

  Scenario: Login with unregistered mobile number
    Given the GCash app is installed
    And the user opens the GCash app
    When the user enters an unregistered mobile number
    Then an error message "Mobile number not registered" should be displayed
    And login should be denied

  Scenario: Login with empty credentials
    Given the GCash app is installed
    And the user opens the GCash app
    When the user does not enter a mobile number
    And the user does not enter an MPIN
    Then a validation message should be displayed
    And login should not proceed

  # ---------------- SEND MONEY ----------------

  Scenario: Successful send money to another GCash user
    Given the user is logged in to the GCash app
    And the user is on the GCash dashboard
    When the user selects "Send Money"
    And the user enters a valid recipient mobile number
    And the user enters a valid amount
    And the user confirms the transaction
    Then the money should be sent successfully
    And a transaction success message should be displayed

  Scenario: Send money with insufficient balance
    Given the user is logged in to the GCash app
    And the user is on the GCash dashboard
    When the user selects "Send Money"
    And the user enters a valid recipient mobile number
    And the user enters an amount greater than available balance
    And the user confirms the transaction
    Then an error message "Insufficient balance" should be displayed
    And the transaction should fail

  Scenario: Send money to invalid mobile number
    Given the user is logged in to the GCash app
    And the user is on the GCash dashboard
    When the user selects "Send Money"
    And the user enters an invalid recipient mobile number
    And the user enters a valid amount
    Then an error message "Invalid recipient number" should be displayed
    And the transaction should not proceed

  Scenario: Send money with empty amount
    Given the user is logged in to the GCash app
    And the user is on the GCash dashboard
    When the user selects "Send Money"
    And the user enters a valid recipient mobile number
    And the user does not enter an amount
    Then a validation message should be displayed
    And the transaction should not proceed
