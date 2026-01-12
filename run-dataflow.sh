gcloud dataflow jobs run cars-csv-to-bq \
  --project=<PROJECT_ID> \
  --region=<REGION> \
  --gcs-location=<gs://GCS-LOCATION> \
  --service-account-email=<SERVICE_ACCOUNT_EMAIL> \
  --parameters \
inputFilePattern=gs://<BUCKET>/input/*.csv,\
outputTable=<PROJECT_ID>:<DATASET>.<TABLE>,\
JSONPath=gs://<BUCKET>/schema/schema.json,\
javascriptTextTransformGcsPath=gs://<BUCKET>/transform/transform.js,\
javascriptTextTransformFunctionName=transform,\
bigQueryLoadingTemporaryDirectory=gs://<BUCKET>/temp/