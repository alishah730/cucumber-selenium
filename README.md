# Cucumber Selenium Java Maven Test Project

A minimal test automation project using Cucumber BDD, Selenium WebDriver, Java, and Maven to run automated browser tests.

## Project Overview

This project demonstrates a simple Google search test using:
- **Cucumber** - BDD framework for writing tests in Gherkin syntax
- **Selenium WebDriver** - Browser automation
- **Java** - Programming language
- **Maven** - Build and dependency management
- **Chromium** - Headless browser for test execution

## Prerequisites

Before running the tests, ensure you have the following installed:

### Required Software

1. **Java JDK 8 or higher**
   ```bash
   java -version
   ```

2. **Maven**
   ```bash
   mvn -version
   ```
   
   To install Maven on Ubuntu/WSL:
   ```bash
   sudo apt update
   sudo apt install maven -y
   ```

3. **Chromium Browser**
   ```bash
   chromium --version
   ```
   
   To install Chromium on Ubuntu/WSL:
   ```bash
   sudo apt install chromium-browser -y
   ```

## Project Structure

```
cucumber-selenium-test/
├── pom.xml                                    # Maven configuration
├── README.md                                  # This file
└── src/
    └── test/
        ├── java/
        │   └── com/
        │       └── test/
        │           ├── runners/
        │           │   └── TestRunner.java    # Cucumber test runner
        │           └── steps/
        │               └── SearchSteps.java   # Step definitions
        └── resources/
            └── features/
                └── search.feature             # Feature file with test scenario
```

## Running the Tests

### Quick Start

Run all tests with a single command:

```bash
mvn clean test
```

### Step-by-Step Execution

1. **Clean previous builds:**
   ```bash
   mvn clean
   ```

2. **Compile the project:**
   ```bash
   mvn compile
   ```

3. **Run tests:**
   ```bash
   mvn test
   ```

### Expected Output

When tests run successfully, you should see:

```
[INFO] Tests run: 1, Failures: 0, Errors: 0, Skipped: 0
[INFO] BUILD SUCCESS
```

The test will:
1. Open Chromium browser in headless mode
2. Navigate to google.com
3. Search for "cucumber"
4. Verify search results are displayed
5. Close the browser

## Test Details

### Feature File
Location: `src/test/resources/features/search.feature`

```gherkin
Feature: Google Search
  As a user
  I want to search on Google
  So that I can find information about Cucumber

  Scenario: Search for Cucumber on Google
    Given I am on the Google homepage
    When I search for "cucumber"
    Then I should see search results
```

### Step Definitions
Location: `src/test/java/com/test/steps/SearchSteps.java`

Implements the Given/When/Then steps using Selenium WebDriver.

### Test Runner
Location: `src/test/java/com/test/runners/TestRunner.java`

JUnit test runner configured to execute Cucumber scenarios.

## Configuration

### Browser Configuration

The test runs in **headless mode** by default (no visible browser window). This is configured in `SearchSteps.java`:

```java
ChromeOptions options = new ChromeOptions();
options.setBinary("/snap/chromium/current/usr/lib/chromium-browser/chrome");
options.addArguments("--headless=new");
options.addArguments("--no-sandbox");
options.addArguments("--disable-dev-shm-usage");
```

### Maven Dependencies

Key dependencies in `pom.xml`:
- Cucumber Java 7.14.0
- Cucumber JUnit 7.14.0
- Selenium Java 4.15.0
- WebDriverManager 5.6.2
- JUnit 4.13.2
- Cucumber Reporting 5.7.7 (Masterthought)

### Reporting Configuration

The project uses **Masterthought Cucumber Reporting** plugin for enhanced HTML reports.

**Plugin Configuration in pom.xml:**
```xml
<plugin>
    <groupId>net.masterthought</groupId>
    <artifactId>maven-cucumber-reporting</artifactId>
    <version>5.7.7</version>
    <executions>
        <execution>
            <id>execution</id>
            <phase>verify</phase>
            <goals>
                <goal>generate</goal>
            </goals>
            <configuration>
                <projectName>Cucumber Selenium Test</projectName>
                <outputDirectory>${project.build.directory}/cucumber-reports</outputDirectory>
                <inputDirectory>${project.build.directory}/cucumber-reports</inputDirectory>
                <jsonFiles>
                    <param>**/*.json</param>
                </jsonFiles>
            </configuration>
        </execution>
    </executions>
</plugin>
```

**TestRunner Configuration:**
```java
@CucumberOptions(
    features = "src/test/resources/features",
    glue = "com.test.steps",
    plugin = {
        "pretty",                                          // Console output
        "html:target/cucumber-reports/cucumber.html",     // Basic HTML
        "json:target/cucumber-reports/cucumber.json",     // JSON for Masterthought
        "junit:target/cucumber-reports/cucumber.xml"      // JUnit XML
    },
    monochrome = true
)
```

## Troubleshooting

### Common Issues

1. **Maven not found**
   ```bash
   sudo apt install maven -y
   ```

2. **Chromium not found**
   ```bash
   sudo apt install chromium-browser -y
   ```

3. **Java not found**
   ```bash
   sudo apt install default-jdk -y
   ```

4. **Tests timeout or fail**
   - Check internet connection (test requires access to google.com)
   - Ensure Chromium is properly installed
   - Try running with verbose output: `mvn test -X`

### WSL-Specific Notes

If running on Windows Subsystem for Linux (WSL):
- Headless mode is required (GUI browsers won't work without X server)
- The project is pre-configured for headless execution
- Chromium snap package is used for browser automation

## Test Reports

This project generates multiple test report formats for comprehensive test analysis.

### Available Report Formats

After running tests with `mvn clean verify`, the following reports are generated:

#### 1. Cucumber HTML Reports (Masterthought)
**Location:** `target/cucumber-reports/cucumber-html-reports/`

A rich, interactive HTML report with:
- Feature overview with pass/fail statistics
- Step-by-step execution details
- Screenshots and embeddings support
- Trend analysis and charts
- Tags and scenario filtering

**Main Reports:**
- `overview-features.html` - Feature summary
- `overview-steps.html` - Step execution details
- `overview-failures.html` - Failed scenarios
- `overview-tags.html` - Tag-based view
- `report-feature_*.html` - Individual feature reports

**To view:** Open `target/cucumber-reports/cucumber-html-reports/overview-features.html` in a browser

#### 2. Standard Cucumber HTML Report
**Location:** `target/cucumber-reports/cucumber.html`

Basic Cucumber HTML report with scenario results.

#### 3. Cucumber JSON Report
**Location:** `target/cucumber-reports/cucumber.json`

Machine-readable JSON format for:
- CI/CD integration
- Custom report generation
- Third-party tool integration

#### 4. Cucumber XML Report (JUnit format)
**Location:** `target/cucumber-reports/cucumber.xml`

JUnit-compatible XML format for:
- Jenkins integration
- CI/CD pipelines
- Test management tools

#### 5. Surefire Reports
**Location:** `target/surefire-reports/`

Maven Surefire plugin reports:
- JUnit XML reports
- Plain text summaries

### Generating Reports

**Generate all reports:**
```bash
mvn clean verify
```

**Run tests only (without enhanced reports):**
```bash
mvn clean test
```

**View reports in browser:**

Using helper scripts:
```bash
# Linux/WSL
./view-reports.sh

# Windows
view-reports.bat
```

Manual approach:
```bash
# From WSL, open in Windows browser
explorer.exe target/cucumber-reports/cucumber-html-reports/overview-features.html

# Linux
xdg-open target/cucumber-reports/cucumber-html-reports/overview-features.html

# macOS
open target/cucumber-reports/cucumber-html-reports/overview-features.html
```

### Report Features

The Masterthought Cucumber Reports include:

- **Dashboard View** - Overall test execution statistics
- **Feature Breakdown** - Detailed view of each feature
- **Step Analysis** - Individual step execution times
- **Failure Analysis** - Quick access to failed scenarios
- **Tag Filtering** - Filter scenarios by tags
- **Trend Charts** - Visual representation of test results
- **Responsive Design** - Mobile-friendly interface

### CI/CD Integration

The JSON and XML reports can be integrated with:
- **Jenkins** - Using Cucumber Reports Plugin
- **GitLab CI** - JUnit XML report integration
- **GitHub Actions** - Test result annotations
- **Azure DevOps** - Test result publishing
- **TeamCity** - XML report processing

## Detailed Reporting Guide

For comprehensive information about test reports, see [REPORTS.md](REPORTS.md)

Quick links:
- View main report: `target/cucumber-reports/cucumber-html-reports/overview-features.html`
- CI/CD integration examples
- Report customization options
- Troubleshooting guide

## Extending the Tests

### Adding New Scenarios

1. Add new scenarios to `search.feature`
2. Implement corresponding step definitions in `SearchSteps.java`
3. Run `mvn test` to execute

### Testing Different Websites

Modify the URL in `SearchSteps.java`:
```java
driver.get("https://your-website.com");
```

## License

This is a sample project for demonstration purposes.

## Support

For issues or questions:
1. Check the Troubleshooting section
2. Review Maven output for error details
3. Ensure all prerequisites are installed
