# ============================================================================
# OUTPUTS COMPLETS - 9 UTILISATEURS
# ============================================================================

data "aws_caller_identity" "current" {}

output "console_login_url" {
  description = "URL de connexion AWS Console"
  value       = "https://${data.aws_caller_identity.current.account_id}.signin.aws.amazon.com/console"
}

output "tables" {
  description = "Tables DynamoDB"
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

# --- Access Keys (9 utilisateurs) ---
output "access_keys" {
  description = "Access Keys pour AWS CLI"
  value = {
    # IT
    kevin  = aws_iam_access_key.kevin_key.id
    alice  = aws_iam_access_key.alice_key.id
    # HR
    marie  = aws_iam_access_key.marie_key.id
    bob    = aws_iam_access_key.bob_key.id
    # Comptabilité
    paul   = aws_iam_access_key.paul_key.id
    sophie = aws_iam_access_key.sophie_key.id
    # Finance
    thomas = aws_iam_access_key.thomas_key.id
    julie  = aws_iam_access_key.julie_key.id
    marc   = aws_iam_access_key.marc_key.id
  }
}

# --- Secret Keys (9 utilisateurs) ---
output "secret_keys" {
  description = "Secret Keys (sensibles)"
  sensitive   = true
  value = {
    # IT
    kevin  = aws_iam_access_key.kevin_key.secret
    alice  = aws_iam_access_key.alice_key.secret
    # HR
    marie  = aws_iam_access_key.marie_key.secret
    bob    = aws_iam_access_key.bob_key.secret
    # Comptabilité
    paul   = aws_iam_access_key.paul_key.secret
    sophie = aws_iam_access_key.sophie_key.secret
    # Finance
    thomas = aws_iam_access_key.thomas_key.secret
    julie  = aws_iam_access_key.julie_key.secret
    marc   = aws_iam_access_key.marc_key.secret
  }
}

# --- Console Passwords ---
output "console_passwords" {
  description = "Mots de passe Console"
  sensitive   = true
  value = {
    kevin  = aws_iam_user_login_profile.kevin_console.password
    bob    = aws_iam_user_login_profile.bob_console.password
    paul   = aws_iam_user_login_profile.paul_console.password
    thomas = aws_iam_user_login_profile.thomas_console.password
  }
}

