/**
 * @description       : 
 * @author            : ChangeMeIn@UserSettingsUnder.SFDoc
 * @group             : 
 * @last modified on  : 11-30-2025
 * @last modified by  : ChangeMeIn@UserSettingsUnder.SFDoc
**/
public class ReqresWrapper {
    public Integer page;
    public Integer per_page;
    public Integer total;
    public Integer total_pages;
    public List<UserData> data;

    public class UserData {
        public Integer id;
        public String email;
        public String first_name;
        public String last_name;
        public String avatar;
    }
}
