/**
 * @description       : 
 * @author            : ChangeMeIn@UserSettingsUnder.SFDoc
 * @group             : 
 * @last modified on  : 11-30-2025
 * @last modified by  : ChangeMeIn@UserSettingsUnder.SFDoc
**/
@isTest
global class ReqresMock implements HttpCalloutMock {

    global HttpResponse respond(HttpRequest req) {
        HttpResponse res = new HttpResponse();
        res.setHeader('Content-Type', 'application/json');
        res.setStatusCode(200);

        if (req.getMethod() == 'GET') {
            res.setBody('{
                "page": 1,
                "per_page": 2,
                "total": 12,
                "total_pages": 6,
                "data": []
            }');
        } else if (req.getMethod() == 'POST') {
            res.setBody('{
                "name": "Pavan",
                "job": "Developer",
                "id": "123",
                "createdAt": "2024-01-01T00:00:00Z"
            }');
        }

        return res;
    }
}
