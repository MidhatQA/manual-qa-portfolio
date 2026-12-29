# Basic API Testing Checklist

- Confirm endpoint and HTTP method against approved API documentation.
- Check status code and response time against requirements.
- Validate response body, data types, mandatory fields and values.
- Check headers and content type.
- Check authentication and authorization behaviour.
- Test valid, invalid, missing, null, boundary and unexpected values.
- Verify error response structure and useful messages.
- Check that repeated requests do not create unintended duplicate actions.
- Verify data consistency through approved test database access where available.
- Never publish tokens, passwords, private URLs, or real customer data.

## Common status codes
- 200 OK — request succeeded.
- 201 Created — resource created.
- 400 Bad Request — invalid request.
- 401 Unauthorized — authentication missing/invalid.
- 403 Forbidden — authenticated but not permitted.
- 404 Not Found — resource/route not found.
- 500 Internal Server Error — unexpected server-side error.
