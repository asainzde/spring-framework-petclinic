# Functional Requirements Gatherer Context — spring-framework-petclinic

## Domain: Veterinary Clinic Management

**PetClinic** is a Spring Framework reference/demo application. The domain models a veterinary clinic:

- **Owner** — a person who brings their pets to the clinic; has first name, last name, address, city, telephone
- **Pet** — an animal owned by an owner; has name, birth date, and type (PetType)
- **PetType** — species/category of a pet: cat, dog, lizard, snake, bird, hamster
- **Visit** — a clinic appointment/consultation for a specific pet; has date and description
- **Vet** — a veterinarian; has first name, last name, and zero or more specialties
- **Specialty** — area of expertise for a vet (e.g., radiology, dentistry, surgery)

## Existing Features

- Search owners by last name
- View owner details with their pets and visit history
- Create and edit owners
- Add pets to an owner (with type and birth date)
- Edit existing pets
- Add visits to a pet
- Browse veterinarian list (rendered as HTML; also available as JSON at `/vets.json` and XML at `/vets.xml`)

## Key Constraints for Requirements

- This is a **reference/demo application** — changes should demonstrate Spring Framework patterns clearly
- **No Spring Boot** — all configuration is XML-based; do not propose Spring Boot features
- **No modern frontend frameworks** — UI is JSP-based (HTML forms, no React/Angular/Vue/SPA-style routing)
- All user actions go through HTML form submissions (GET/POST) to Spring MVC controllers
- Database schema changes require SQL file updates for H2, MySQL, and PostgreSQL
- The `change_scope` for most features is `frontend` (UI only) or `backend+frontend` (data model + UI)
- Pure `backend` scope is rare — only applies if adding a new endpoint with no UI equivalent

## Vocabulary Reference

Use these exact terms (they match the model classes and existing UI):
`owner`, `pet`, `pet type`, `visit`, `vet`, `specialty`
