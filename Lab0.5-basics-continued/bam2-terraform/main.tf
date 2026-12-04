data "aws_ssm_parameter" "al2023" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

data "http" "my_ip" {
  url = "https://checkip.amazonaws.com"
}

locals {
  my_cidr = "${chomp(data.http.my_ip.response_body)}/32"
}

resource "aws_security_group" "balerica" {
  name        = "seir-lesson1-bam2-sg"
  description = "SSH and Balerica API from my IP only"

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [local.my_cidr]
  }

  ingress {
    description = "Balerica FastAPI (/docs)"
    from_port   = 8000
    to_port     = 8000
    protocol    = "tcp"
    cidr_blocks = [local.my_cidr]
  }

  egress {
    description = "All outbound (dnf, git, pip, Bedrock)"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# BAM 2.1 - IAM role with ONLY bedrock:InvokeModel
resource "aws_iam_role" "balerica" {
  name = "BalericaLegacyBankEC2Role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = { Service = "ec2.amazonaws.com" }
      Action    = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy" "bedrock_invoke" {
  name = "BedrockInvokeModel"
  role = aws_iam_role.balerica.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = "bedrock:InvokeModel"
      Resource = "arn:aws:bedrock:${var.aws_region}::foundation-model/${var.bedrock_model_id}"
    }]
  })
}

resource "aws_iam_instance_profile" "balerica" {
  name = "BalericaLegacyBankEC2Role"
  role = aws_iam_role.balerica.name
}

# BAM 2.2 - NEW baked launch template
resource "aws_launch_template" "baked" {
  name          = "seir-lesson1-baked"
  image_id      = data.aws_ssm_parameter.al2023.value
  instance_type = var.instance_type
  key_name      = var.key_name

  vpc_security_group_ids = [aws_security_group.balerica.id]

  iam_instance_profile {
    name = aws_iam_instance_profile.balerica.name
  }

  metadata_options {
    http_tokens   = "required"
    http_endpoint = "enabled"
  }

  monitoring {
    enabled = true
  }

  user_data = base64encode(templatefile("${path.module}/userdata.sh.tftpl", {
    aws_region       = var.aws_region
    bedrock_model_id = var.bedrock_model_id
  }))

  tag_specifications {
    resource_type = "instance"
    tags          = { Name = "seir-lesson1-baked" }
  }
}

resource "aws_instance" "baked" {
  launch_template {
    id      = aws_launch_template.baked.id
    version = aws_launch_template.baked.latest_version
  }
}

# BAM 2.3 - Golden AMI (second apply)
resource "aws_ami_from_instance" "golden" {
  count              = var.create_golden_ami ? 1 : 0
  name               = "seir-balerica-golden-v1"
  source_instance_id = aws_instance.baked.id
  tags               = { Name = "seir-balerica-golden-v1" }
}

resource "aws_instance" "golden" {
  count         = var.create_golden_ami && var.launch_from_golden_ami ? 1 : 0
  ami           = aws_ami_from_instance.golden[0].id
  instance_type = var.instance_type
  key_name      = var.key_name

  vpc_security_group_ids = [aws_security_group.balerica.id]
  iam_instance_profile   = aws_iam_instance_profile.balerica.name
  monitoring             = true

  metadata_options {
    http_tokens   = "required"
    http_endpoint = "enabled"
  }

  tags = { Name = "seir-balerica-from-golden-ami" }
}