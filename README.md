# BACCUS

## Introduction

Baccus is City Bins schedule planning, time recording and holiday management tool for Drivers and Helpers.

## Key Features

| Feature | Description |
| ----------- | ----------- |
| Employee Records | Employee database, roles etc. |
| Plans | Planed route management, default vehicles, drivers |
| Schedules | Daily schedules, recording actual vehicles and drivers |
| Time Recording | Recording hours worked on daily schedules |
| Absences | Record absences planned and unplanned |
| Adjustments | Record deductions and bonus information for employees |
| Holiday Entitlements | Manage holiday entitlements per employee per period |
| Holiday Requests | Record holiday requests, approve or decline them. |
| Worksheets| Schedule daily and weekly worksheets |
| Payroll Reports| Monthly payroll report, payroll exception reports, agency hours report |
| Activity Reports| Daily and weekly activity report  |

## Application Framework

The application is built using the [Ruby On Rails](https://rubyonrails.org/)(Rails) framework. The framework is used by a number of companies including shopify, github, airbnb, twitch, soundcloud, zendesk, square, cookpad. Rails uses a standard Model-View-Controller (MVC) architecture. We are currently using Rails 7.0.

The application uses the [tailwindcss](https://tailwindcss.com/) framework for styling. Tailwindcss is a utility-first CSS framework for rapidly building custom user interfaces. It is used by a number of companies including Atlassian, Amazon, Microsoft, Apple, IBM, Salesforce, Shopify, Netflix, Twitter, Twitch, and Square.

## Database

The application uses a [PostgreSQL](https://www.postgresql.org/) database. PostgreSQL is a powerful, open source object-relational database system. It has more than 15 years of active development and a proven architecture that has earned it a strong reputation for reliability, data integrity, and correctness.

## Testing

The application uses Minitest for unit testing and Capybara for integration testing. Minitest is a complete testing suite for Ruby, supporting test-driven development (TDD), behaviour-driven development (BDD), mocking, and benchmarking. Capybara helps you test web applications by simulating how a real user would interact with your app.
The application currently has 509 unit and integration tests with 1728 assertions. It also has 83 system tests with 137 assertions.

## Deployment

The application is deployed via a tool called [hatchbox.io](https://hatchbox.io/) which is a platform as a service (PaaS) tool for deploying Ruby on Rails applications. Hatchbox takes care of the configuration of servers and deployment of the rails application. The server the application is deployed to is a [Digital Ocean](https://www.digitalocean.com/) droplet. Digital Ocean is a cloud infrastructure provider. The database is hosted on a Digital Ocean managed database cluster. A managed database cluster is a database cluster that is managed by Digital Ocean they take care of backups and maintenance of the database. 

### Deployment Instructions

To deploy the application you need to have a hatchbox account. Within scribe (see next section there are instructions on deploying application via hatchbox)

1. Log into hatchbox.io
2. Proviosion a new server on Digital Ocean with the following settings
- Web Server
- Cron Jobs 
- Redis Server 
- Background Worker
3. In Digitial Ocean create a managed database cluster for PostgreSQL
4. In Hatchbox create a new application by doing the following 
- Link to the main branch of the baccus github repository
- Link to the managed database server you created.
5. If you are deploying a test instance add enviroment variables for the following
- STAGING = true
6. Click Deploy

To deploy updates to the application do the following 

1. Merge chagnes in github to the Main Branch
2. In Hatchbox click Deploy

## User Manaual and Training

We have a [Scribe project](https://scribehow.com/workspace#documents__8DjF2gPKTVW5iFMxsnzP1A) that covers the main training and user manual for the application. 

## Application Structure

### Core Application

The application follows the standard Rails MVC architecture. The details of models, controllers and views are outwith scope of this document.

### Gems and Libraries

[Ruby gems](https://rubygems.org/) are used to extend the functionality of the application. The gems used in the application are listed in the Gemfile. The main gems used are as follows:

| Gem | Description |
| ----------- | ----------- |
| Devise | Devise is a flexible authentication solution for Rails based on Warden. It is used for user authentication. |
| caxlsx | caxlsx is a gem for creating excel spreadsheets. It is used for creating the payroll reports. |
| sidekiq | Sidekiq is a background processing framework for Ruby. It is used for running background jobs. |
| paper-trail | PaperTrail lets you track changes to your models' data. It is used for the audit trail feature. |
| prawn | Prawn is a pure Ruby PDF generation library. It is used for creating the worksheet reports. |
| pghero | PgHero provides a set of insights to help you optimize your PostgreSQL database. It is used for monitoring the database. |
| ransack | Ransack enables the creation of both simple and advanced search forms for your Ruby on Rails application. It is used for the search feature. |
| pagy | Pagy is a pagination gem. It is used for pagination. |
| view_component | ViewComponent is a framework for building reusable, testable & encapsulated view components in Ruby on Rails. It is on the views to help standardise the look and feel. |
| kredis | Kredis is a simple and fast Redis backed data types for Ruby. It is used to track user search parameters when moving between screens. |


### Background Jobs

The application utalises a few background jobs to perform tasks that would take too long to run in the foreground. The background jobs are managed by [Sidekiq](https://sidekiq.org/). Sidekiq is a background processing framework for Ruby. 

The background jobs are as follows

| Job | Description |
| ----------- | ----------- |
| CalculateEmployeeEntitlementUsedDaysJob | Executes when a change is made to employee record, entitlement records or absence records to check and update the employee used days for each entitlement period |
| CreateEmployeeEntitlementPeriodsJob | Creates entitlement periods for employees if they are not currently created |
| CreateSchedulesFromPlanOccurrencesJob | Creates schedules from plan occurrences for a specific date, the user will check this job of when they "Create Schedules" |
| UpdateEmployeeCarryForwardEntitlementPeriodsJob | Updates the carry forward entitlement period for employees from previous periods |
| UpdatePlanOccurrencesJob | Updates plan occurrences for the plans, this is will create the occurrences a number of weeks in advance so changes can be planned. |

### Javascript

The application uses the lightweight [stimulus](https://stimulus.hotwired.dev/) framework to to augment the HTML views with responsive features. 

The main javascript file is located in ```app/javascript/controllers/index.js```. This contains the main stimulus controllers we have developed. The perform simple duties for example to toggle views, perform hours calculations on the client for timesheets and to report the employee used days for entitlements when an absence is created. Stimulus controller ```context-highlight``` is used for right click context menu that appears on schedule screen to allow user to select a cell and highlight it.

We use [slim-select](https://slimselectjs.com/) for the employee select boxes as this extends the normal HTML select box functionality to provide us with a search within the select box.

## Development Getting Started

Instructions for installing and running the application locally are below. Installing rails ruby and postgresql instructions can be found [here](https://gorails.com/setup/macos/13-ventura). This includes instructions for installing on MAC and Windows. So far only MAC OS has been used.

To get started with the app, clone the repo. Then:

```bundle install``` to install the needed gems

```yarn install --check-files``` to install the needed yarn packages

```rails db:create``` to create the database

```rails db:migrate``` to migrate the database

```rails db:seed``` to seed the database with sample data

```rails test``` to run the tests

```rails test:system``` to run the system tests

```./bin/dev``` to start the server

## Restoring Production Database to Test Server

To restore the production database to the test server do the following we first need to take dump of production. 

You will need to log into the managed digital ocean database cluster and get the connection details for the database. You can do this by clicking on the database cluster and then clicking on the connection details tab. You will need the following details <<host>> <<user>> <<database_name>>. Then in terminal run the following command replacing the <<host>> <<user>> <<database_name>> with the details from the database cluster.

```pg_dump -h <<host>> -U <<user>> -p 25060 -Fc <<database_name>> > baccus.pgsql```

You will be prompted for the password for the database user. You can get this from the database cluster by clicking on the database cluster and then clicking on the users tab. (Copy and Past works fine for the password).

Next you need to restore this on the test server so you will need to log into hatchbox go to the test app and first get the SSH details so can use scp to copy the backup up, get the <<IPADDRESS>> and replace in the following command.

```scp baccus.pgsql deploy@<<IPADDRESS>>:~```

Once you have copied the database up SSH into the test server and run the following command to restore the database. The following settings can be got from the database section of the app section in hatchbox. You will need the <<user>> and <<database_name>>, replace in the following command and run from the server after you have ssh onto it.

```pg_restore -U <<user>> -W -h 127.0.0.01 -d <<database_name>> --clean --no-acl --no-owner baccus.pgsql```

You will be prompted for the password for the database user. You can get this from the same place on hatchbox as you got user and database_name. (Copy and Past works fine for the password).

This will restore the data and database to state from backup, if you have undeployed changes you may need to run a db migrate again just to apply database changes ```bundle exec rails db:migrate db:seed```

You could consider changing passwords to avoid confusion between production and test. 


## Useful Log Commands 

### Logs between two times

```journalctl << Get Value From Hatchbox>> --since "2025-04-01 12:27:53" --until "2025-04-01 12:27:55" ```

### Logs since ago minutes 

```journalctl << Get Value From Hatchbox>> --since "-60min" ```

### Logs since ago with Grep can grep 

```journalctl << Get Value From Hatchbox>> --since "-60min" | grep "FATAL" ```

### Other useful Grep search terms 

```grep "Error"```

```grep "POST"```

```grep "PATCH"```

```grep "500 Internal Server"```

