# Create an s3 bucket using a string variable
resource "aws_s3_bucket" "bucket1" {
  count = length(var.bucket_names_list)
  bucket = var.bucket_names_list[count.index] # Create S3 buckets for each name in the list

  tags = var.tags
    
}

# Create s3 buckets using a set variable
resource "aws_s3_bucket" "bucket2" {
  for_each = var.bucket_names_set # Create S3 buckets for each name in the set
  bucket = each.value

  tags = var.tags

  # create a dependency on bucket1 to ensure it is created first
  
}

# Create an s3 bucket with a name from the map
resource "aws_s3_bucket" "bucket3" {    
  bucket = var.bucket_names_map["bucket3"] # Create an S3 bucket with the

  tags = var.tags

  # create a dependency on bucket1 and bucket2 to ensure they are created first
  depends_on = [aws_s3_bucket.bucket1, aws_s3_bucket.bucket2]

  /* resource "aws_s3_bucket" "buckets" { # from chatgpt
    for_each = var.bucket_names_map

  bucket = each.value 

  
  } */
  
}