/**
 * @description       : 
 * @author            : ChangeMeIn@UserSettingsUnder.SFDoc
 * @group             : 
 * @last modified on  : 11-30-2025
 * @last modified by  : ChangeMeIn@UserSettingsUnder.SFDoc
**/
@isTest
private class IntegrationSeriesDay1Test {

    @isTest
    static void testGetUsers() {
        // Set Mock Response
        Test.setMock(HttpCalloutMock.class, new ReqresMock());

        // Call method
        ReqresWrapper response = IntegrationSeriesDay1.getUserList('2', '1');

        // Assertions
        System.assertNotEquals(null, response, 'Response should not be null');
        System.assertEquals(1, response.page, 'Page number mismatch');
        System.assertEquals(2, response.per_page, 'Per page mismatch');
        System.assertEquals(0, response.data.size(), 'Expected empty data list');
    }

    @isTest
    static void testCreateUser() {
        // Set Mock Response
        Test.setMock(HttpCalloutMock.class, new ReqresMock());

        // Call method
        String result = IntegrationSeriesDay1.createUser('Pavan', 'Developer');

        // Assertions
        System.assert(result.contains('"id"'), 'Response must contain id');
        System.assert(result.contains('"Pavan"'), 'Response must contain name');
        System.assert(result.contains('"Developer"'), 'Response must contain job');
    }
}