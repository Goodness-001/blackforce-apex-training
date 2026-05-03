# Session 1 — Architecture Reflection

## Q1: What is multi-tenancy and why does it mean Apex has governor limits?

Multi-tenancy means that thousands of different companies all share the same 
Salesforce servers and infrastructure at the same time. Because resources are 
shared, one customer's code cannot consume too many resources and slow down 
the system for everyone else. Governor limits are Salesforce's way of enforcing 
boundaries — for example, only 100 SOQL queries are allowed per transaction — 
so that every customer gets a fair share of the shared resources.

## Q2: What is the difference between declarative and programmatic customisation?

Declarative customisation means building features using point-and-click tools 
in Salesforce Setup without writing any code. For example, creating a Validation 
Rule that prevents saving a record if a required field is empty. Programmatic 
customisation means writing actual code to build more complex logic. For example, 
writing an Apex trigger that automatically creates OnboardingTask__c records 
every time a new Employee__c record is created.

## Q3: Why do we use Git instead of making changes directly in the org?

Making changes directly in a Salesforce org is risky because there is no history 
and no way to undo mistakes. Git tracks every single change, who made it, and when. 
If something breaks, you can roll back to a previous working version instantly. 
Branches allow developers to work on new features without affecting the working 
production code, making development safer and more organised.