# ABWRE Real Estate & MLS Sync CRM

[![Deploy to Salesforce](https://raw.githubusercontent.com/afawcett/githubsfdeploy/master/src/main/webapp/resources/img/deploy.png)](https://githubsfdeploy.herokuapp.com?owner=clvya-lang&repo=sf-crm-abwre-real-estate)

**Category:** Resume Portfolio (Association of Black Women in Real Estate)  
**Salesforce API Version:** 68.0 (Winter '27)

## Overview
Real estate professional association CRM featuring automated MLS property-listing synchronization, member brokerage tracking, and ETL sync job monitoring.

## Architecture & Included Components
- **Custom Objects & Fields:**
- **`MLS_Property_Listing__c`** (MLS Property Listing): 4 custom fields
- **`MLS_Sync_Job_Log__c`** (MLS Sync Job Log): 4 custom fields
- **Lightning App & Tabs:** Custom Lightning App (`ABWRE Real Estate & MLS Sync CRM`) with dedicated tabs and a Lightning Record Page (`FlexiPage`)
- **Apex Automation & Tests:** `MLSPropertyListingTrigger`, `MLSPropertyListingTriggerHandler`, and `MLSPropertyListingTriggerTest` (Validates Listing Price > 0 and requires MLS External ID on all synced property listings.)
- **Record-Triggered Flow:** Automated after-save Flow on `MLS_Sync_Job_Log__c` (Flags failed or partial MLS sync jobs for immediate developer triage.)
- **Synthetic Sample Data:** Relational JSON data tree in `data/sample-data-plan.json`

## Data Model (Entity-Relationship Diagram)
```mermaid
erDiagram
    MLS_Property_Listing {
        string Name
        text MLS_External_Id
        currency Listing_Price
        picklist Property_Status
        text Zip_Code
    }
    MLS_Sync_Job_Log {
        string Name
        number Records_Upserted
        number Duration_Minutes
        picklist Sync_Status
        date Run_Date
    }
```

## Quick Deploy, Seed & Test in a Scratch Org
```bash
git clone https://github.com/clvya-lang/sf-crm-abwre-real-estate.git
cd sf-crm-abwre-real-estate
sf org create scratch -f config/project-scratch-def.json -a sf-crm-abwre-real-estate -d 14
sf project deploy start -o sf-crm-abwre-real-estate
sf org assign permset -n sf_crm_abwre_real_estate_Admin -o sf-crm-abwre-real-estate
sf data import tree -p data/sample-data-plan.json -o sf-crm-abwre-real-estate
sf apex run test -n MLSPropertyListingTriggerTest -r human -o sf-crm-abwre-real-estate
sf org open -o sf-crm-abwre-real-estate
```
