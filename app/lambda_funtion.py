import json
import logging

logger = logging.getLogger()
logger.setLevel(logging.INFO)

def handler(event, context):
    logger.info("Received event: %s", json.dumps(event))
    return {
        "statusCode": 200,
        "body": "S3 Event Processed Successfully"
    }
