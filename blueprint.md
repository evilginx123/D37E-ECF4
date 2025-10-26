
# Blueprint: Marriage Contract Registration App

## Overview

This application allows for the registration and management of Islamic marriage contracts overseen by Imam Abu Hafs Ezzuddin Jilali. It provides a clear and organized way to record all the necessary information for each contract.

## Features

*   **Contract Creation:** A user-friendly form to enter all the details of a new marriage contract.
*   **Contract List:** A screen that displays a list of all registered contracts.
*   **Contract Details:** A view to see the full details of a specific contract.

## Style and Design

*   **Theme:** A modern and clean theme using Material Design 3.
*   **Color Scheme:** A color scheme based on a seed color to generate a harmonious palette.
*   **Typography:** The `google_fonts` package will be used to provide custom, readable fonts.
*   **Layout:** The layout will be responsive and adapt to different screen sizes.

## Current Plan

1.  **Project Setup:**
    *   Add necessary dependencies: `provider` for state management, `google_fonts` for typography, and `intl` for date formatting.
    *   Create the main application structure with theme and routing.
2.  **Contract Model:**
    *   Create a Dart class to model the marriage contract data.
3.  **Home Screen:**
    *   Create a home screen to display a list of contracts.
    *   Add a floating action button to navigate to the "add contract" screen.
4.  **Add Contract Screen:**
    *   Create a form with text fields for all the required information:
        *   Husband's details
        *   Husband's representative's details
        *   Wife's details
        *   Wife's guardian's details
        *   Civil contract number
        *   Date of the religious contract
        *   Place of the contract
        *   Dowry information
        *   Witness 1 details
        *   Witness 2 details
    *   Add a "Save" button to store the new contract.
5.  **State Management:**
    *   Use the `provider` package to manage the list of contracts.

