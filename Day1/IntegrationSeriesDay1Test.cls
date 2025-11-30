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
        Test.setMock(HttpCalloutMock.class, new ReqresMock());

        ReqresWrapper response =
            IntegrationSeriesDay1.getUserList('2', '1');

        System.assertNotEquals(null, response);
        System.assertEquals(1, response.page);
        System.assertEquals(2, response.per_page);
    }

    @isTest
    static void testCreateUser() {
        Test.setMock(HttpCalloutMock.class, new ReqresMock());

        String result =
            IntegrationSeriesDay1.createUser('Pavan', 'Developer');

        System.assert(result.contains('id'));
        System.assert(result.contains('Pavan'));
    }
}
