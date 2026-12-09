/**
 * @description Domain trigger for MLS_Property_Listing__c (Realty Association & MLS Sync CRM)
 * Rule: Validates Listing Price > 0 and requires MLS External ID on all synced property listings.
 */
trigger MLSPropertyListingTrigger on MLS_Property_Listing__c (before insert, before update) {
    if (Trigger.isBefore && (Trigger.isInsert || Trigger.isUpdate)) {
        MLSPropertyListingTriggerHandler.validateRecords(Trigger.new);
    }
}
