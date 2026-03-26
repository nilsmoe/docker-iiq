# HR Database Setup and Data Restoration Scripts

This directory contains isolated scripts for setting up a MariaDB server and restoring HR data from the docker-IdentityIQ project.

## 📋 Overview

The original docker-IdentityIQ project had MariaDB server creation and HR data restoration embedded within the Tomcat container's entrypoint script. These scripts have been extracted and isolated for independent use.

## 🗂️ Script Files

### 1. `setup-mariadb-server.sh`
**Purpose**: Sets up a standalone MariaDB server for HR data
**Features**:
- Installs MariaDB server if not present
- Secures the MariaDB installation
- Creates `employees` database
- Creates `hradmin` user with full privileges
- Tests database connectivity

**Usage**:
```bash
sudo ./setup-mariadb-server.sh
```

**Requirements**:
- Root privileges (for MariaDB installation)
- Ubuntu/Debian-based system (for apt package management)

### 2. `restore-hr-data.sh`
**Purpose**: Restores HR data from `test_db.tar.gz` to an existing MariaDB database
**Features**:
- Extracts HR data from compressed archive
- Executes SQL files to create tables and insert data
- Verifies data restoration
- Creates HR admin user if needed
- Provides connection information

**Usage**:
```bash
./restore-hr-data.sh
```

**Requirements**:
- MariaDB server already running
- `employees` database already created
- `hr-data/test_db.tar.gz` file present

### 3. `setup-hr-database-complete.sh`
**Purpose**: Complete solution that combines both MariaDB setup and HR data restoration
**Features**:
- Performs all steps from both individual scripts
- Single command execution
- Comprehensive error handling
- Detailed status reporting

**Usage**:
```bash
sudo ./setup-hr-database-complete.sh
```

**Requirements**:
- Root privileges
- Ubuntu/Debian-based system
- `hr-data/test_db.tar.gz` file present

## 🔧 Configuration

All scripts use the following default configuration:

```bash
MYSQL_USER="root"
MYSQL_PASSWORD="root"
MYSQL_HOST="localhost"
MYSQL_PORT="3306"
DATABASE_NAME="employees"
HR_DATA_ARCHIVE="hr-data/test_db.tar.gz"
```

## 📊 Expected Database Structure

After successful restoration, the `employees` database will contain:

- **employees** table - Employee basic information
- **departments** table - Department information
- **dept_emp** table - Employee-department relationships
- **dept_manager** table - Department manager assignments
- **titles** table - Employee job titles
- **salaries** table - Employee salary information

## 🔐 User Accounts

The scripts create the following database users:

1. **Root User**:
   - Username: `root`
   - Password: `root`
   - Privileges: Full database access

2. **HR Admin User**:
   - Username: `hradmin`
   - Password: `Password1234`
   - Privileges: Full access to `employees` database

## 🚀 Quick Start

### Option 1: Complete Setup (Recommended)
```bash
sudo ./setup-hr-database-complete.sh
```

### Option 2: Step-by-Step Setup
```bash
# Step 1: Setup MariaDB server
sudo ./setup-mariadb-server.sh

# Step 2: Restore HR data
./restore-hr-data.sh
```

## 🔍 Verification

After successful setup, verify the installation:

```bash
# Test database connection
mysql -u hradmin -pPassword1234 -h localhost -P 3306 employees -e "SHOW TABLES;"

# Check record counts
mysql -u hradmin -pPassword1234 -h localhost -P 3306 employees -e "SELECT COUNT(*) FROM employees;"
```

## 🌐 Web Access

If you're running the full docker-IdentityIQ environment, you can access the database via:

- **phpMyAdmin**: http://localhost:8070
  - Host: `iiq-mysql-employee`
  - User: `root`
  - Password: `root`

## 🛠️ Troubleshooting

### Common Issues

1. **Permission Denied**:
   ```bash
   chmod +x *.sh
   ```

2. **MariaDB Installation Fails**:
   ```bash
   sudo apt-get update
   sudo apt-get install -y mariadb-server
   ```

3. **Database Connection Fails**:
   ```bash
   sudo systemctl start mariadb
   sudo systemctl status mariadb
   ```

4. **HR Data Archive Missing**:
   Ensure `hr-data/test_db.tar.gz` exists in the project directory.

### Logs and Debugging

- Check MariaDB logs: `sudo journalctl -u mariadb`
- Check script output for detailed error messages
- Verify file permissions and paths

## 📝 Differences from Original Implementation

### Original (Embedded in Docker)
- MariaDB client installation in Tomcat container
- HR data restoration in MySQL employee container
- Tightly coupled with Docker environment

### Isolated Scripts
- Standalone MariaDB server setup
- Independent HR data restoration
- Can be used outside Docker environment
- Better error handling and verification
- More detailed logging and status reporting

## 🔄 Integration with Docker Environment

To use these scripts with the existing Docker environment:

1. **Replace the original `hr-data/init-db.sh`**:
   ```bash
   cp restore-hr-data.sh hr-data/init-db.sh
   ```

2. **Modify the Tomcat entrypoint** to remove MariaDB installation:
   ```bash
   # Remove these lines from docker/tomcat/entrypoint.sh:
   # apt-get install -y mariadb-server
   # service mariadb start
   ```

## 📞 Support

For issues or questions:
1. Check the troubleshooting section above
2. Review script output for error messages
3. Verify all prerequisites are met
4. Ensure proper file permissions and paths
