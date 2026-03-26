# Docker-IdentityIQ Setup Options

This project provides two deployment options for IdentityIQ:

## 🎯 Core IdentityIQ Setup (Minimal)

**File**: `docker-compose.core.yml`

### Components
- **IdentityIQ Application** (`iiq-tomcat`) - The main IdentityIQ application
- **MySQL Database** (`iiq-mysql`) - Core database for IdentityIQ

### What You Get
- ✅ Fully functional IdentityIQ 8.1-8.4 deployment
- ✅ Web interface at http://localhost:8080/identityiq/
- ✅ Database persistence
- ✅ Custom object imports
- ✅ Patch management

### What You Don't Get
- ❌ LDAP directory service
- ❌ HR/Employee database
- ❌ Web administration tools
- ❌ Email testing server

### Usage
```bash
# Start core IdentityIQ setup
docker-compose -f docker-compose.core.yml up

# Stop core setup
docker-compose -f docker-compose.core.yml down
```

### Access Information
- **IdentityIQ**: http://localhost:8080/identityiq/
  - Admin user: `spadmin`
  - Admin password: `admin`
- **MySQL**: localhost:3306
  - Admin user: `root`
  - Admin password: `root`

---

## 🏢 Full Enterprise Setup (Complete)

**File**: `docker-compose.full.yml` (or original `docker-compose.yml`)

### Components
- **IdentityIQ Application** (`iiq-tomcat`) - The main IdentityIQ application
- **MySQL Database** (`iiq-mysql`) - Core database for IdentityIQ
- **OpenLDAP** (`iiq-openldap`) - Directory service for user management
- **phpLDAPadmin** (`iiq-ldapadmin`) - LDAP administration interface
- **phpMyAdmin** (`iiq-mysqladmin`) - MySQL administration interface
- **MailHog** (`iiq-mailhog`) - SMTP server for email testing
- **MySQL Employee DB** (`iiq-mysql-employee`) - HR/Employee database

### What You Get
- ✅ Everything from Core setup
- ✅ LDAP directory service with sample users
- ✅ HR/Employee database with test data
- ✅ Web-based administration tools
- ✅ Email testing and development server
- ✅ Complete enterprise identity management environment

### Usage
```bash
# Start full enterprise setup
docker-compose -f docker-compose.full.yml up

# Or use the original file
docker-compose up

# Stop full setup
docker-compose -f docker-compose.full.yml down
```

### Access Information
- **IdentityIQ**: http://localhost:8080/identityiq/
  - Admin user: `spadmin`
  - Admin password: `admin`
- **MySQL (Core)**: localhost:3306
  - Admin user: `root`
  - Admin password: `root`
- **MySQL (Employee)**: localhost:3307
  - Admin user: `root`
  - Admin password: `root`
- **phpMyAdmin**: http://localhost:8070
- **OpenLDAP**: localhost:389
  - Admin user: `cn=admin,dc=my-company,dc=com`
  - Admin password: `root`
- **phpLDAPadmin**: https://localhost:6443
- **MailHog**: http://localhost:8025

---

## 🔄 Migration Between Setups

### From Core to Full
```bash
# Stop core setup
docker-compose -f docker-compose.core.yml down

# Start full setup (data will be preserved)
docker-compose -f docker-compose.full.yml up
```

### From Full to Core
```bash
# Stop full setup
docker-compose -f docker-compose.full.yml down

# Start core setup (data will be preserved)
docker-compose -f docker-compose.core.yml up
```

---

## 📋 Requirements

Both setups require:
1. [Docker](https://www.docker.com/get-started) installed
2. IdentityIQ zip archive from [Compass](https://community.sailpoint.com/t5/IdentityIQ-Server-Software/ct-p/IdentityIQ)
3. `.env` file configured with:
   - `IIQ_VERSION` (e.g., 8.4)
   - `IIQ_PATCH` (e.g., p1 or empty)
   - `IIQ_CUSTOM_WAR` (yes/no)

---

## 🎯 Which Setup Should You Choose?

### Choose Core Setup If:
- You want a minimal IdentityIQ deployment
- You have your own LDAP/AD infrastructure
- You don't need HR data integration
- You want to minimize resource usage
- You're doing basic IdentityIQ development/testing

### Choose Full Setup If:
- You want a complete identity management environment
- You need LDAP directory services
- You want HR data integration capabilities
- You need web administration tools
- You're doing comprehensive IdentityIQ development/testing
- You want to test email functionality

---

## 🔧 Customization

Both setups support the same customization options:
- Custom IdentityIQ WAR files
- Custom object imports
- Patch management
- Environment variable configuration

The only difference is the number of supporting services included.
