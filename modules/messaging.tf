# Messaging Module - SQS queues and policies

# Dead Letter Queue
resource "aws_sqs_queue" "dead_letter" {
  name = "${var.queue_name}-dlq-${var.environment}"

  tags = merge(var.common_tags, {
    Name    = "${var.queue_name}-dlq-${var.environment}"
    Purpose = "dead-letter-queue"
  })
}

# Main SQS Queue
resource "aws_sqs_queue" "main" {
  name = "${var.queue_name}-${var.environment}"

  # Queue Configuration
  delay_seconds                  = 60
  max_message_size              = 8192
  message_retention_seconds     = 172800
  receive_wait_time_seconds     = 15
  visibility_timeout_seconds    = 15

  # Dead Letter Queue Configuration
  redrive_policy = jsonencode({
    deadLetterTargetArn = aws_sqs_queue.dead_letter.arn
    maxReceiveCount     = 3
  })

  tags = merge(var.common_tags, {
    Name        = "${var.queue_name}-${var.environment}"
    Purpose     = "file-upload-notifications"
    CostCenter  = "learning"
  })
}

# IAM Policy Document for SQS
data "aws_iam_policy_document" "sqs_policy" {
  statement {
    sid    = "1"
    effect = "Allow"

    principals {
      type        = "AWS"
      identifiers = ["*"]
    }

    actions   = ["sqs:SendMessage"]
    resources = [aws_sqs_queue.main.arn]

    condition {
      test     = "ArnEquals"
      variable = "aws:SourceArn"
      values   = [var.s3_bucket_arn]
    }

    condition {
      test     = "StringEquals"
      variable = "aws:SourceAccount"
      values   = [var.aws_account_id]
    }
  }
}

# SQS Queue Policy
resource "aws_sqs_queue_policy" "main" {
  queue_url = aws_sqs_queue.main.id
  policy    = data.aws_iam_policy_document.sqs_policy.json
}
