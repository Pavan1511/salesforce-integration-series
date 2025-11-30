/**
 * @description       : 
 * @author            : ChangeMeIn@UserSettingsUnder.SFDoc
 * @group             : 
 * @last modified on  : 11-30-2025
 * @last modified by  : ChangeMeIn@UserSettingsUnder.SFDoc
**/
public class IntegrationSeriesDay1 {

    // GET: Fetch user list
    public static ReqresWrapper getUserList(String userLimit, String pageNumber) {
        ReqresWrapper rw = new ReqresWrapper();

        Http http = new Http();
        HttpRequest req = new HttpRequest();

        req.setMethod('GET');
        req.setHeader('content-type', 'application/json');
        req.setEndpoint('callout:reqres_nc/users?page=' + pageNumber + '&per_page=' + userLimit);

        HttpResponse res = http.send(req);

        if (res.getStatusCode() == 200) {
            rw = (ReqresWrapper) JSON.deserialize(res.getBody(), ReqresWrapper.class);
        }
        return rw;
    }

    // POST: Create User
    public static String createUser(String name, String job) {
        Map<String, String> bodyMap = new Map<String, String>{
            'name' => name,
            'job'  => job
        };

        HttpRequest req = new HttpRequest();
        Http http = new Http();

        req.setMethod('POST');
        req.setHeader('Content-Type', 'application/json');
        req.setEndpoint('callout:reqres_nc/users');
        req.setBody(JSON.serialize(bodyMap));

        HttpResponse res = http.send(req);
        return res.getBody();
    }
}
