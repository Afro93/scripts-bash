# JSM customer search - hits portal accounts specifically
curl --request GET \
  --url 'https://yourcompany.atlassian.net/rest/servicedeskapi/servicedesk/2/customer?query=sample.customer' \
  --user 'you@example.com:<REDACTED_ATLASSIAN_API_TOKEN>' \
  --header 'Accept: application/json' \
  --header 'X-ExperimentalApi: opt-in'