# Customer System API

Mule 4 system API project based on `customer-sys-api.raml`. The API accepts `GET /api/customer?customerId=CUST-1001`, calls the configured XML customer service, and maps its XML response to the RAML Customer JSON representation.

## Compatibility

- Anypoint Studio 7.20 project layout
- Mule Runtime 4.8.3, Java 17
- APIkit for RAML and HTTP Connector dependencies are declared in `pom.xml`

## Assumed external XML contract

The upstream API is not specified. The transform currently supports a `<Customer>` root, or `<GetCustomerResponse><Customer>...`, with `CustomerId`, `FirstName`, `LastName`, `Email`, optional `Phone`, `Status`, and optional `Address` child fields. Update `src/main/resources/dwl/xml-to-customer.dwl` to match the actual upstream schema/namespaces. Configure the upstream host, protocol, port, path, and timeout in the environment config.

## Run locally

Set `mule.env` to `dev` (or `test`/`prod`) and provide environment variables referenced in `src/main/resources/config-<env>.yaml`: `HTTP_LISTENER_PORT`, `EXTERNAL_CUSTOMER_PROTOCOL`, `EXTERNAL_CUSTOMER_HOST`, `EXTERNAL_CUSTOMER_PORT`, `EXTERNAL_CUSTOMER_PATH`, and `EXTERNAL_CUSTOMER_RESPONSE_TIMEOUT`. Then run `mvn clean package` from this directory and launch the Mule application from Studio or Mule Maven Plugin.

The external endpoint path is expected to accept a customer ID path segment, e.g. `/customers/{customerId}`. Change the request path configuration if the upstream contract differs.
