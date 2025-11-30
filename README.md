# salesforce-integration-series
Most professional &amp; scalable (Day1, Day2, Day3…).
# Integration Series – Day 1

### *No-Auth API Integration using ReqRes*

This is **Day 1** of the *Salesforce Integration Series Project*, where we learn API integration step-by-step.
On Day 1, we cover **basic REST API callouts with no authentication** using the public API:
👉 https://reqres.in

---

## ✅ What You Will Learn

- How to create **Apex callouts** (GET & POST)
- How to deserialize JSON responses into Apex classes
- How to structure integration code
- How to use **Named Credentials**
- How to write **Mock classes** for testing

---

## 📁 Files Included (Day 1)

| File                            | Description                                  |
| ------------------------------- | -------------------------------------------- |
| `IntegrationSeriesDay1.cls`     | Apex class with GET + POST callout to ReqRes |
| `ReqresWrapper.cls`             | Wrapper class for mapping JSON data          |
| `IntegrationSeriesDay1Test.cls` | Test class with HTTP mock                    |
| `ReqresMock.cls`                | Mock class returning fake API response       |

---

## 🔗 API Used – ReqRes

Public API for testing REST operations:

- **GET Users** → `/api/users?page=1`
- **POST Create User** → `/api/users`

---

## 🚀 How to Run

1. Create a **Named Credential**

   - Name: `reqres_nc`
   - URL: `https://reqres.in/api`
   - Auth: **None**

2. Deploy all Day1 files into Salesforce.
3. Run tests → expect **100% coverage**.

---

## 📝 Next Steps (Day 2 Preview)

- PATCH + DELETE operations  
- Error handling  
- LWC to display API results  

