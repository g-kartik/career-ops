#import "template.typ": *

#show: resume.with(
  name: "G Karthik Raja",
  title: "Senior Lead Software Engineer — Python Backend",
  email: "gkartikraja@gmail.com",
  linkedin: "linkedin.com/in/g-kartik",
  location: "Remote India",
)

#section("Professional Summary")
Backend software engineer with 5+ years of experience leading end-to-end design, development, infrastructure, security, and data performance at product startup Mindkosh AI. Specialized in high-scale Python back-end microservices, distributed asynchronous data ingestion architectures on AWS, query profiling, and automated CI/CD validation standards.

#section("Core Competencies")
#competency-item(
  "Backend & Performance",
  "Python, Django, FastAPI, PostgreSQL, N+1 Query Elimination, OpenAPI 3 / TypeSpec, REST Microservices",
)
#competency-item(
  "Distributed Data Platform",
  "Asynchronous Ingestion Pipelines, AWS (S3, EventBridge, SQS, Lambda), Celery, Point Cloud Streaming",
)
#competency-item(
  "Cloud & DevOps Automation",
  "Infrastructure as Code (Pulumi), Multi-Region Deployment, Docker, Multi-Arch DevContainers, CI/CD",
)
#competency-item(
  "Security & System Resiliency",
  "Two-Stage Token RBAC, Login-CSRF Mitigation, Zero-Downtime Live Schema Migrations (django-test-migrations)",
)

#section("Work Experience")
#job(
  company: "Mindkosh AI",
  role: "Backend Developer",
  location: "New Delhi (Remote)",
  dates: "June 2021 – Present",
)[
  - Improved annotation write latency by 63% and number of queries by 65% by eliminating N+1 queries and refactoring for a flat API structure
  - Designed and developed end-to-end, asynchronous, concurrent, and scalable data ingestion system using S3, EventBridge, SQS, Lambda, and Celery
  - Built a spec-driven pytest API test suite that validates every request and response against an OpenAPI 3 spec compiled from TypeSpec, ensuring strict contract verification
  - Reduced new-region deployment time by 80% by abstracting AWS resources into reusable Pulumi components, eliminating manual console work
  - Designed and developed two-stage token-based authentication for multi-tenant API with role-based access control using custom session table and django-rules
  - Eliminated login-CSRF attack on the password login endpoint by implementing double-submit cookie validation, blocking forced account substitution attacks
  - Preserved legacy 3D annotation data across a live schema migration by writing incremental migration tests with django-test-migrations, catching data-correctness regressions before production
  - Built a low-latency asynchronous AWS Lambda pipeline for browser streaming of point cloud files using Potree converter
  - Reduced developer onboarding time by 90% by building dev container CI-published for both amd64 and arm64 architectures, ensuring dev/prod runtime parity
  - Reduced the number of steps required to create test data by 50% by integrating custom Django model managers with Factory Boy
]

#section("Education")
#edu(
  degree: "B.E. in Electrical and Electronics Engineering",
  institution: "Shri Vaishnav Institute of Technology and Science",
  location: "Indore, Madhya Pradesh",
  year: "",
)

#section("Skills")
#skill-item("Languages", "Python, SQL, Bash, UML, TypeSpec")
#skill-item("Backend & Frameworks", "Django, Django REST Framework, FastAPI, Celery, Pytest, Pydantic, PostgreSQL, Redis, OpenAPI, Arazzo")
#skill-item("Cloud & DevOps", "AWS (Lambda, SQS, S3, EventBridge, CloudWatch, Organizations), Azure Blob, GCS, Pulumi IaC, Docker, DevContainers, Traefik")
