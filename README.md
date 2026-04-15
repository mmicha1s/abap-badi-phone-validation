# SAP ABAP BAdI - Phone Number Validation

This repository contains a custom Business Add-In (BAdI) implementation for SAP Business Partner phone number validation. It was developed as a practical portfolio project after achieving the SAP Certified - Backend Developer - ABAP Cloud certification.

## About the Project
The project demonstrates how to extend SAP standard functionality using the modern ABAP Cloud extensibility framework. The BAdI intercepts the phone number input, cleans it of common special characters (spaces, dashes, pluses), and validates its length and content using standard ABAP string operations. 

If the validation fails, it triggers a custom error message using a dedicated Message Class.

## Technical Skills Demonstrated:
* **ABAP OO & Interfaces:** Implementation of custom interfaces (`zif_badi_phone_check`).
* **ABAP Extensibility:** Creation and configuration of Enhancement Spots and BAdI Implementations.
* **Message Handling:** Raising standard SAP errors via custom Message Classes (`zcl_badi_bp_msg`).
* **Test-Driven Development (TDD):** Full coverage with ABAP Unit Tests (`cl_abap_unit_assert`) testing various valid and invalid phone number scenarios.
