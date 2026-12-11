# Cloud Lab 7 Submission — API Gateway and DynamoDB

- **Student name: Sar Vichada**
- **Student ID: e20220514**
- **Learner Lab user name:​​​​​​​ 5623185=SAR_VICHADA​​**
- **Date completed: 11 December 2026**

---

## 1. DynamoDB table

![Fruits table](images/01-dynamodb-table.png)

## 2. Table items

![Items in the Fruits table](images/02-dynamodb-items.png)

## 3. REST API resources

![API resources and methods](images/03-api-resources.png)

## 4. GET mapping template

![GET mapping template](images/04-get-mapping-template.png)

## 5. POST /fruit

![POST request](images/05-post-request.png)

## 6. GET /fruit/{name}

![GET request](images/06-get-request.png)

## 7. Stage and Invoke URL

![Stage v1](images/07-stage.png)

## Scripts

- [populate_table.py](populate_table.py)
- [get_fruit.py](get_fruit.py)
- [add_fruit.py](add_fruit.py)

---

## Questions

1. `Apple / Red` and `Apple / Green` are two separate items. Why does DynamoDB accept two items with the same `Name`?

   The `Fruits` table has a composite primary key made of the partition key `Name` and the sort key `Color`. DynamoDB only requires the combination `(Name, Color)` to be unique, so `(Apple, Red)` and `(Apple, Green)` have different primary keys and are stored as two separate items.

2. Your API's `GET` method sends a `POST` request to DynamoDB. Explain why.

   The client sends a RESTful `GET /fruit/{name}?color=...` request to API Gateway, but DynamoDB's HTTP API exposes operations as RPC-style actions (such as `GetItem` and `PutItem`) that accept a JSON request body over `POST`. API Gateway translates the incoming `GET` request into a `POST` request containing the `GetItem` JSON payload.

3. What does a mapping template do? Use your GET template as the example: where does each value come from?

   A mapping template transforms the incoming API request data into the JSON payload format required by the backend AWS service (DynamoDB). In the `GET` template:
   - `"TableName": "Fruits"` is a hardcoded literal string identifying the DynamoDB table.
   - `"Name": {"S": "$input.params('name')"}` reads the `{name}` URL path parameter (`method.request.path.name`).
   - `"Color": {"S": "$input.params('color')"}` reads the `color` URL query string parameter (`method.request.querystring.color`).

4. What happened when you called `GET /fruit/Apple` **without** the `color` parameter? Why?

   Calling `GET /fruit/Apple` without `color` returned a DynamoDB `ValidationException`: `"One or more parameter values are not valid. The AttributeValue for a key attribute cannot contain an empty string value. Key: Color"`. Because no Request Validator was enabled on the `GET` method request, API Gateway still forwarded the request to DynamoDB; `$input.params('color')` evaluated to an empty string `""`, and DynamoDB rejected the `GetItem` call because a key attribute (`Color`) cannot be empty.

5. This API has no server and no Lambda function. Name one advantage and one limit of integrating API Gateway directly with DynamoDB.

   - **Advantage:** Lower latency, lower cost, and less code/infrastructure to maintain because no Lambda cold starts or compute layer sits between API Gateway and DynamoDB.
   - **Limit:** Business logic and transformations are limited to API Gateway VTL mapping templates, making complex validation, multi-table workflows, or custom error handling harder than in Lambda.

## Clean up

- [x] `FruitsAPI` deleted.
- [x] `Fruits` table deleted.
