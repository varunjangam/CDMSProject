# 🚓 Crime Data Management System (CDMS)

The **Crime Data Management System** is a Java EE web-based application designed to manage crime-related data efficiently. It provides features for adding, viewing, updating, and deleting incident records through an intuitive interface.

---

## 📌 Features
- **User Authentication** – Secure login for admins.
- **Incident Management** – Add, view, update, and delete incidents.
- **Data Listing** – Display incidents in a structured table.
- **Easy Navigation** – Simple JSP pages for quick access.

---

## 🛠️ Tech Stack
- **Frontend**: JSP, HTML, CSS
- **Backend**: Java Servlets
- **Database**: MySQL
- **Server**: Apache Tomcat 8.5
- **IDE**: Eclipse

---
## 📂 Project Structure

CDMSProject/
├── src/
│ └── com.cdms.servlet/ # Java Servlets
├── WebContent/
│ ├── JSP Pages (login.jsp, incidents.jsp, add_incident.jsp, etc.)
│ └── WEB-INF/web.xml
└── README.md

---

##🚀 How to Run
Clone the Repository**
  bash
   git clone https://github.com/varunjangam/CDMSProject.git
Import into Eclipse

File → Import → Existing Projects into Workspace.

Configure Tomcat Server

Add project to Tomcat v8.5.

Setup Database

Create MySQL database and update DB credentials in servlet code.

Run on Server

Access the app via:
http://localhost:8080/CDMSProject
