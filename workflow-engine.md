[← Portfolio](README.md)

# Workflow Engine

TypeScript · NestJS · PostgreSQL · Kafka

This service tracks work across multiple steps. I contribute to workflow templates, including intake and refill flows, and maintain environment-specific settings.

## Fictional example

A fictional request starts with an intake form. A complete form moves to review. An incomplete form stays open so the requester can supply missing information.

## How do you test a routing change?

Follow both branches from the same starting state. Check the next task and the recorded status together. If a second submission creates two review tasks, the final status alone can hide the error.
