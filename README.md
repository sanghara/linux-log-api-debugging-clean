# Linux Log API Debugging

## Project Overview
This project is a **sample Flask web application** built to simulate **real-world cloud support scenarios** for Linux systems.  
It focuses on **API debugging, log monitoring, and performance analysis**, which are common tasks in tech support or DevOps roles.

The project demonstrates:
- Deploying a Flask API on Linux
- Logging system activity and errors
- Monitoring API request flow and latency
- Automating log analysis with a Bash script

---

## Features

1. **Flask API Endpoints**
   - `/` → Home endpoint, verifies the API is running  
   - `/api/data` → Returns sample data; simulates a slow response to analyze latency  
   - `/api/error` → Intentionally triggers an error (division by zero) to demonstrate log error handling

2. **Logging**
   - All API requests and errors are logged to `app.log`
   - Logging format includes timestamp, log level, and message

3. **Log Analysis Script**
   - `analyze_logs.sh` parses `app.log` to generate a summary:
     - Total requests
     - Successful requests (HTTP 200)
     - Client errors (HTTP 4xx)
     - Server errors (HTTP 5xx)
     - Application errors
     - Slow endpoints

4. **Virtual Environment**
   - Uses a **Python virtual environment (`api-lab-env`)** to manage dependencies
   - Dependencies are stored in `requirements.txt`
   - Ensures the project can be run **cleanly on any system** without system conflicts

---

## Setup Instructions

### 1. Clone the Repository
```bash
git clone https://github.com/sanghara/linux-log-api-debugging-new.git
cd linux-log-api-debugging-new
