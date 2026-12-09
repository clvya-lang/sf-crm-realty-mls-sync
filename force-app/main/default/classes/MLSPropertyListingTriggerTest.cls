@IsTest
private class MLSPropertyListingTriggerTest {
    @IsTest
    static void testValidInsert() {
        MLS_Property_Listing__c rec = new MLS_Property_Listing__c(Name = 'Test MLSPropertyListing Record');
        Test.startTest();
        insert rec;
        Test.stopTest();

        MLS_Property_Listing__c inserted = [SELECT Id, Name FROM MLS_Property_Listing__c WHERE Id = :rec.Id];
        System.assertEquals('Test MLSPropertyListing Record', inserted.Name, 'Record should insert cleanly.');
    }
}
