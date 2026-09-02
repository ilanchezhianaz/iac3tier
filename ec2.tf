# ============================================================
# WINDOWS SERVER 2022 AMI
# ============================================================

data "aws_ssm_parameter" "windows_server_2022" {
  name = "/aws/service/ami-windows-latest/Windows_Server-2022-English-Full-Base"
}

# ============================================================
# WINDOWS WEB SERVER A
# ============================================================

resource "aws_instance" "web_a" {
  ami           = data.aws_ssm_parameter.windows_server_2022.value
  instance_type = "t3.medium"

  subnet_id = aws_subnet.intranet_a.id

  vpc_security_group_ids = [
    aws_security_group.web.id
  ]

  iam_instance_profile = aws_iam_instance_profile.ec2_ssm.name

  associate_public_ip_address = false

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  root_block_device {
    volume_type           = "gp3"
    volume_size           = 50
    encrypted             = true
    delete_on_termination = true
  }

  # ==========================================================
  # WINDOWS USER DATA
  # ==========================================================

  user_data = <<-EOF
    <powershell>

    # ========================================================
    # WINDOWS WEB A INITIALIZATION
    # ========================================================

    $ErrorActionPreference = "Stop"

    $LogFile = "C:\Windows\Temp\3tier-init.log"

    function Write-InitLog {
        param (
            [string]$Message
        )

        $Timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

        "$Timestamp - $Message" |
            Out-File -FilePath $LogFile -Append
    }

    Write-InitLog "Starting Windows Web A initialization."

    # ========================================================
    # IMPORT AWS TOOLS
    # ========================================================

    Import-Module AWS.Tools.SecretsManager -ErrorAction Stop

    Write-InitLog "AWS Secrets Manager PowerShell module loaded."

    # ========================================================
    # SECRET DETAILS
    # ========================================================

    $SecretArn = "${aws_secretsmanager_secret.windows_web_a_admin.arn}"

    $Region = "${var.aws_region}"

    Write-InitLog "Retrieving Windows Administrator credentials."

    # ========================================================
    # RETRIEVE SECRET
    # ========================================================

    $SecretString = $null

    for ($i = 1; $i -le 10; $i++) {

        try {

            $SecretString = Get-SECSecretValue `
                -SecretId $SecretArn `
                -Region $Region `
                -ErrorAction Stop

            break

        }
        catch {

            Write-InitLog "Secrets Manager retrieval attempt $i failed."

            if ($i -eq 10) {
                throw "Unable to retrieve Administrator credentials from Secrets Manager."
            }

            Start-Sleep -Seconds 15
        }
    }

    # ========================================================
    # PARSE SECRET
    # ========================================================

    $Credentials = $SecretString.SecretString | ConvertFrom-Json

    $AdminUsername = $Credentials.username
    $AdminPassword = $Credentials.password

    if ([string]::IsNullOrWhiteSpace($AdminPassword)) {
        throw "Administrator password retrieved from Secrets Manager is empty."
    }

    Write-InitLog "Administrator credentials retrieved successfully."

    # ========================================================
    # SET WINDOWS ADMINISTRATOR PASSWORD
    # ========================================================

    $SecurePassword = ConvertTo-SecureString `
        $AdminPassword `
        -AsPlainText `
        -Force

    Set-LocalUser `
        -Name $AdminUsername `
        -Password $SecurePassword

    Write-InitLog "Windows Administrator password configured successfully."

    # ========================================================
    # CLEAN VARIABLES
    # ========================================================

    $AdminPassword = $null
    $SecretString = $null
    $Credentials = $null
    $SecurePassword = $null

    Write-InitLog "Windows Web A initialization completed successfully."

    </powershell>
  EOF

  depends_on = [
    aws_iam_role_policy.ec2_secrets_manager,
    aws_vpc_endpoint.secretsmanager,
    aws_secretsmanager_secret_version.windows_web_a_admin
  ]

  tags = {
    Name        = "${var.project_name}-Windows-Web-A"
    Environment = var.environment
    Project     = var.project_name
    Owner       = var.owner
    ManagedBy   = "Terraform"
    Tier        = "Web"
    OS          = "Windows Server 2022"
    AZ          = "${var.aws_region}a"
  }
}

# ============================================================
# WINDOWS WEB SERVER B
# ============================================================

resource "aws_instance" "web_b" {
  ami           = data.aws_ssm_parameter.windows_server_2022.value
  instance_type = "t3.medium"

  subnet_id = aws_subnet.intranet_b.id

  vpc_security_group_ids = [
    aws_security_group.web.id
  ]

  iam_instance_profile = aws_iam_instance_profile.ec2_ssm.name

  associate_public_ip_address = false

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  root_block_device {
    volume_type           = "gp3"
    volume_size           = 50
    encrypted             = true
    delete_on_termination = true
  }

  # ==========================================================
  # WINDOWS USER DATA
  # ==========================================================

  user_data = <<-EOF
    <powershell>

    # ========================================================
    # WINDOWS WEB B INITIALIZATION
    # ========================================================

    $ErrorActionPreference = "Stop"

    $LogFile = "C:\Windows\Temp\3tier-init.log"

    function Write-InitLog {
        param (
            [string]$Message
        )

        $Timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

        "$Timestamp - $Message" |
            Out-File -FilePath $LogFile -Append
    }

    Write-InitLog "Starting Windows Web B initialization."

    # ========================================================
    # IMPORT AWS TOOLS
    # ========================================================

    Import-Module AWS.Tools.SecretsManager -ErrorAction Stop

    Write-InitLog "AWS Secrets Manager PowerShell module loaded."

    # ========================================================
    # SECRET DETAILS
    # ========================================================

    $SecretArn = "${aws_secretsmanager_secret.windows_web_b_admin.arn}"

    $Region = "${var.aws_region}"

    Write-InitLog "Retrieving Windows Administrator credentials."

    # ========================================================
    # RETRIEVE SECRET
    # ========================================================

    $SecretString = $null

    for ($i = 1; $i -le 10; $i++) {

        try {

            $SecretString = Get-SECSecretValue `
                -SecretId $SecretArn `
                -Region $Region `
                -ErrorAction Stop

            break

        }
        catch {

            Write-InitLog "Secrets Manager retrieval attempt $i failed."

            if ($i -eq 10) {
                throw "Unable to retrieve Administrator credentials from Secrets Manager."
            }

            Start-Sleep -Seconds 15
        }
    }

    # ========================================================
    # PARSE SECRET
    # ========================================================

    $Credentials = $SecretString.SecretString | ConvertFrom-Json

    $AdminUsername = $Credentials.username
    $AdminPassword = $Credentials.password

    if ([string]::IsNullOrWhiteSpace($AdminPassword)) {
        throw "Administrator password retrieved from Secrets Manager is empty."
    }

    Write-InitLog "Administrator credentials retrieved successfully."

    # ========================================================
    # SET WINDOWS ADMINISTRATOR PASSWORD
    # ========================================================

    $SecurePassword = ConvertTo-SecureString `
        $AdminPassword `
        -AsPlainText `
        -Force

    Set-LocalUser `
        -Name $AdminUsername `
        -Password $SecurePassword

    Write-InitLog "Windows Administrator password configured successfully."

    # ========================================================
    # CLEAN VARIABLES
    # ========================================================

    $AdminPassword = $null
    $SecretString = $null
    $Credentials = $null
    $SecurePassword = $null

    Write-InitLog "Windows Web B initialization completed successfully."

    </powershell>
  EOF

  depends_on = [
    aws_iam_role_policy.ec2_secrets_manager,
    aws_vpc_endpoint.secretsmanager,
    aws_secretsmanager_secret_version.windows_web_b_admin
  ]

  tags = {
    Name        = "${var.project_name}-Windows-Web-B"
    Environment = var.environment
    Project     = var.project_name
    Owner       = var.owner
    ManagedBy   = "Terraform"
    Tier        = "Web"
    OS          = "Windows Server 2022"
    AZ          = "${var.aws_region}b"
  }
}