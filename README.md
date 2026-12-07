# Robot Framework UI Automation

UI test automation framework built with **Robot Framework**, **Browser Library (Playwright)**, and **Python**. The project uses a Page Object Model (POM), JSON-based test data, and Pabot for parallel execution. Jenkins is used to run the tests from the GitHub repository and publish execution results.

## Technology stack

| Technology | Purpose | Current project version / setup |
|---|---|---|
| Python | Programming language and runtime | 3.14.10 |
| Robot Framework | UI test automation framework | 7.5.1 |
| Browser Library | Playwright browser automation for Robot Framework | 21.1.0 |
| Pabot | Parallel Robot Framework execution | 5.2.2 |
| Playwright | Browser automation engine used by Browser Library | Installed through Browser Library initialization |
| Jenkins | CI pipeline and test result publishing | Installed on Windows; uses Java 21 |
| Git / GitHub | Source control | Private GitHub repository, `main` branch |

## Framework structure

```text
Robot-Framework-UI-Automation/
├── Jenkinsfile
├── requirements.txt
├── libraries/
│   └── json_data.py
├── resources/
│   ├── common/
│   │   ├── assertions.resource
│   │   ├── browser_setup.resource
│   │   └── logging.resource
│   ├── pages/
│   │   ├── login/
│   │   │   ├── login_page.resource
│   │   │   └── login_variables.py
│   │   ├── inventory/
│   │   │   ├── inventory_page.resource
│   │   │   └── inventory_variables.py
│   │   ├── cart/
│   │   │   ├── cart_page.resource
│   │   │   └── cart_variables.py
│   │   └── checkout/
│   │       ├── checkout_page.resource
│   │       └── checkout_variables.py
│   └── variables/
│       └── config.resource
├── testdata/
│   ├── users.json
│   └── checkout.json
└── tests/
    └── ui/
        ├── login_tests.robot
        ├── inventory_tests.robot
        ├── cart_tests.robot
        └── checkout_tests.robot
```

> The tree describes the intended/current framework layout. Adjust names in this README if the repository structure changes.

## Framework design

- **Page Object Model:** Page actions and page-level validations are kept in the matching page resource file.
- **Test organization:** Test cases are maintained in `.robot` suite files under `tests/ui/`.
- **Reusable keywords:** Shared browser setup, assertions, and logging are kept under `resources/common/`.
- **Locators:** XPath is the chosen locator strategy. Static page locators are maintained in the matching page's Python variable file.
- **Test data:** User and checkout data are stored in JSON files under `testdata/` and read through the shared JSON data helper.
- **Parallel execution:** Pabot runs suites in parallel. The project uses the default suite-level split; `--testlevelsplit` is intentionally not used.

## Prerequisites

For the current Windows setup:

- Windows 10/11
- Python 3.14.10
- Git
- Java 21 (required by the local Jenkins installation)
- Jenkins, if running tests through CI

The Python packages used by this project are Robot Framework, Robot Framework Browser, and Robot Framework Pabot.

## Local setup

Clone the repository:

```powershell
git clone https://github.com/kunalnawade2497-glitch/Robot-Framework-UI-Automation.git
cd Robot-Framework-UI-Automation
```

Install the project requirements:

```powershell
python -m pip install -r requirements.txt
python -m pip install robotframework-pabot==5.2.2
```

Initialize Browser Library and install its browser dependencies:

```powershell
python -m Browser.entry init
```

Check the installed tools:

```powershell
python --version
python -m robot --version
python -m pabot.pabot --version
```

If the machine has multiple Python installations, use the intended Python executable explicitly rather than relying on whichever `python` is first on `PATH`.

## Running tests locally

### Run all UI test suites with Robot Framework

```powershell
python -m robot --outputdir results tests/ui/
```

### Run all UI test suites with Pabot

The example below uses four workers and keeps Pabot's default suite-level distribution:

```powershell
python -m pabot.pabot --processes 4 --command python -m robot --end-command --outputdir results tests/ui/
```

### Run one suite

```powershell
python -m robot --outputdir results tests/ui/login_tests.robot
```

### Run headless

Pass the `HEADLESS` variable at runtime. For example:

```powershell
python -m pabot.pabot --processes 4 --command python -m robot --end-command --variable HEADLESS:True --outputdir results tests/ui/
```

For a visible local browser, use `--variable HEADLESS:False` if that matches the framework configuration.

## Environment configuration

Environment and browser settings are maintained in:

```text
resources/variables/config.resource
```

The framework currently supports the environment names `qa` and `staging`. The selected environment can be passed at runtime, for example:

```powershell
python -m robot --variable ENV:qa tests/ui/
```

**Current limitation:** The QA and staging URLs in the existing configuration both point to the SauceDemo application. Set the actual staging URL in `config.resource` before using `staging` for a separate environment.

## Test data

Test data is stored as JSON under `testdata/`.

- `users.json` contains login test data, including valid, invalid, and locked-user scenarios.
- `checkout.json` contains product and customer details used by checkout tests.

Keep environment-specific or sensitive data out of source control. Do not commit passwords, access tokens, or other secrets to JSON files or the Jenkinsfile.

## Jenkins integration

The repository contains a `Jenkinsfile`. The Jenkins job is configured as **Pipeline script from SCM** and uses the Git repository's `main` branch.

Current pipeline behaviour:

1. Checks the Python installation.
2. Removes previous test results from the `results` folder.
3. Runs all suites under `tests/ui/` using Pabot.
4. Passes the selected environment and headless browser setting to Robot Framework.
5. Publishes Robot Framework results from `results/output.xml` using the Robot Framework Jenkins plugin.

### Jenkins build parameters

| Parameter | Default | Choices | Purpose |
|---|---|---|---|
| `TEST_ENV` | `qa` | `qa`, `staging` | Selects the environment passed to Robot Framework as `${ENV}` |
| `PABOT_PROCESSES` | `4` | `4`, `3`, `2`, `1` | Controls the number of Pabot worker processes |

The Jenkins Pabot command uses the global Python installation on the current Windows machine. In this setup, its executable is:

```text
C:\Python314\python.exe
```

The Jenkins command explicitly tells Pabot how to start Robot Framework because the Jenkins Windows service account could not find the `robot` executable through its `PATH`:

```powershell
--command C:\Python314\python.exe -m robot --end-command
```

### GitHub credentials

The GitHub repository is private. Jenkins accesses it over HTTPS using a GitHub Personal Access Token stored in **Jenkins Credentials**. Do not put the token in this README, the Jenkinsfile, or source control.

### Build triggering

Builds are currently started manually using **Build Now** or **Build with Parameters**. Poll SCM, Build Periodically, and GitHub webhooks are not configured.

## Test reports

Robot Framework and Pabot generate these files in the `results/` directory:

| File | Description |
|---|---|
| `output.xml` | Machine-readable execution results used by the Jenkins Robot Framework plugin |
| `report.html` | High-level execution summary |
| `log.html` | Detailed test execution log |

The Robot Framework Jenkins plugin reads `output.xml` and displays test results and trends in Jenkins. The HTML reports are also available from the build's published report links.

For the local Jenkins installation, a **Resource Root URL** is configured so JavaScript and styles in the HTML reports can load while keeping Jenkins' normal Content Security Policy protections enabled. Do not disable Jenkins CSP globally as a workaround.

## Naming conventions

Test cases use the following pattern:

```text
TC_001: Verify Login With Valid User
TC_002: Verify Login With Invalid User
```

Numbering restarts within each module's test suite file.

## Troubleshooting notes

### Pabot cannot find the Robot executable on Jenkins

Use Pabot's `--command` option to launch Robot through the configured Python executable:

```powershell
--command C:\Python314\python.exe -m robot --end-command
```

### Browser does not open visibly in Jenkins

Jenkins runs as a Windows service and may not have an interactive desktop. Run browser tests in headless mode by passing:

```powershell
--variable HEADLESS:True
```

### HTML report appears blank or shows JavaScript/CSP errors

Check the Jenkins Resource Root URL configuration. Avoid globally relaxing Jenkins' Content Security Policy.

## Security

- Keep the GitHub repository private unless there is a deliberate reason to make it public.
- Store GitHub tokens and other secrets in Jenkins Credentials.
- Never commit tokens, passwords, or sensitive test data.
- Use read-only repository permissions for Jenkins checkout where possible.

## Current project status

- Core UI automation modules: implemented and tested.
- JSON-based test data: implemented and tested.
- Pabot parallel execution: tested; default suite-level distribution is used.
- Jenkins GitHub checkout: working.
- Jenkins execution of UI suites: working.
- Jenkins build parameters for environment and Pabot worker count: working.
- Robot Framework result publishing and HTML report viewing in Jenkins: working.
- Automatic build triggers: intentionally not configured; builds are started manually.
