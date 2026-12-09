/**
 * @description Handler class for MLSPropertyListingTrigger
 * Enforces data quality and business rules for Realty Association & MLS Sync CRM.
 */
public with sharing class MLSPropertyListingTriggerHandler {
    public static void validateRecords(List<MLS_Property_Listing__c> records) {
        for (MLS_Property_Listing__c rec : records) {
            if (String.isBlank(rec.Name)) {
                rec.Name.addError('Record Name is required for MLS_Property_Listing__c.');
            }
        }
    }
}
