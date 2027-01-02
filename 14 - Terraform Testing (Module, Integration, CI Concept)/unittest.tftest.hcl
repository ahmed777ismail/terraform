

run "bucket_has_correct_tags" {

  command = plan

  assert {
    condition     = var.bucket_name  == "my-test-bucket-12345"
    error_message = "Bucket name did not match expected name."
  }

}
