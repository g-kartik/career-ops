#import "template.typ.md": *

#let name = "G Karthik Raja"
#let email = "gkartikraja@gmail.com"
#let paper-size = "a4" // "us-letter" for US/Canada

#show: resume.with(
  author: name,
  email: email,
  linkedin: "linkedin.com/in/g-kartik",
  font: "Lato",
  paper: paper-size,
  author-position: center,
  personal-info-position: center,
)

== Headline
A backend developer with 5+ years of experience working at a product based startup with end to end ownership of the backend system including its design, development, infrastructure, security, data and performance.

== Work Experience
#work(
  title: "Backend Developer",
  location: "New Delhi (Remote)",
  company: "Mindkosh AI",
  dates: dates-helper(start-date: "June 2021", end-date: "Present"),
)

#subheading[Cloud and Infrastructure]
- Reduced new-region deployment time by 80% by abstracting AWS resources into reusable Pulumi components, eliminating manual console work
- Built a low latency asynchronous AWS Lambda pipeline for browser streaming of point cloud files using Potree converter
- Reduced developer onboarding time by 90% by building dev container CI-published for both amd64 and arm64 architectures, ensuring dev/prod runtime parity


#subheading[Performance and Backend]
- Improved annotation write latency by 63% and number of queries by 65% by eliminitating N+1 queries and refactoring for a flat api structure
- Reduced the number of steps required to create test data by 50% by integrating custom django model managers with factory boy
- Built a spec-driven pytest API test suite that validates every request and response against an OpenAPI 3 spec compiled from TypeSpec, so any deviation between implementation and contract fails the test

#subheading[Security and Auth]
- Designed and developed two-stage token based authentication for multi-tenant API with role based access control using custom session table and django-rules
- Eliminated login-CSRF attack on the password login endpoint by implementing double-submit cookie validation, blocking forced account substitution attacks that standard CSRF protections don't cover

#subheading[Data Platform]
- Designed and developed end to end, asynchronous, concurrent, and scalable data ingestion system using S3, Event Bridge, SQS, Lambda and Celery
- Preserved legacy 3D annotation data across a live schema migration by writing incremental migration tests with django-test-migrations, catching data-correctness regressions before production

== Skills
- #label[Languages]: Python, SQL, Bash, UML, TypeSpec
- #label[Backend]: Django, Django REST Framework, Celery, Pytest, Pydantic, PostgreSQL, Redis, OpenAPI, Arazzo
- #label[Cloud and Infrastructure]: AWS (Lambda, SQS, S3, EventBridge, CloudWatch, Organizations), Azure Blob, GCS, Pulumi IaC, Docker, Docker Compose, DevContainers, Traeffik

== Education
#edu(
  institution: "Shri Vaishnav Institute of Technology and Science",
  location: "Indore, Madhya Pradesh",
  degree: "B.E. in Electrical and Electronics Engineering",
)
