# Generate DB schema from OpenAPI Spec file

## How to generate postgresql schema:

- Install Java OpenJDK 21+

- Install OpenAPI Generator using pip: 
```bash
    pip install openapi-generator-cli
``` 
- Generate DB Schema: 
```bash
    openapi-generator-cli generate -i API-Endpoints.yaml -g postgresql-schema -o ./db_schema
``` 

__Important__

After schema generation manual adaptions are necessary:
- Schema creates only simple table entities for the DTOs of each service.
- No primary or foreign keys are defined
- Only one table for one DTO - if a DTO is shared by different services with different context but the same data strcuture, there will be only one table generated. This may need adaptions if the results of those services should be stored in separate tables.

