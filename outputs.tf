# ============================================================================
# OUTPUTS
# ============================================================================

# --- URL de Connexion Console ---
data "aws_caller_identity" "current" {}

output "console_login_url" {
  description = "URL de connexion AWS Console"
  value       = "https://${data.aws_caller_identity.current.account_id}.signin.aws.amazon.com/console"
}

# --- Tables ---
output "tables" {
  description = "Tables DynamoDB créées"
  value = {
    IT           = aws_dynamodb_table.clients.name
    HR           = aws_dynamodb_table.employees.name
    Comptabilite = aws_dynamodb_table.invoices.name
    Finance      = [
      aws_dynamodb_table.budget.name,
      aws_dynamodb_table.investments.name,
      aws_dynamodb_table.forecasts.name
    ]
  }
}

# --- Access Keys (CLI) ---
output "access_keys" {
  description = "Access Keys pour AWS CLI"
  value = {
    kevin  = aws_iam_access_key.kevin_key.id
    bob    = aws_iam_access_key.bob_key.id
    paul   = aws_iam_access_key.paul_key.id
    thomas = aws_iam_access_key.thomas_key.id
  }
}

# --- Secret Keys (Sensibles) ---
output "secret_keys" {
  description = "Secret Keys (sensibles)"
  sensitive   = true
  value = {
    kevin  = aws_iam_access_key.kevin_key.secret
    bob    = aws_iam_access_key.bob_key.secret
    paul   = aws_iam_access_key.paul_key.secret
    thomas = aws_iam_access_key.thomas_key.secret
  }
}

# --- Console Passwords ---
output "console_passwords" {
  description = "Mots de passe Console (sensibles)"
  sensitive   = true
  value = {
    kevin  = aws_iam_user_login_profile.kevin_console.password
    bob    = aws_iam_user_login_profile.bob_console.password
    paul   = aws_iam_user_login_profile.paul_console.password
    thomas = aws_iam_user_login_profile.thomas_console.password
  }
}

