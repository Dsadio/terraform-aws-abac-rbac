# ============================================================================
# TERRAFORM AWS ABAC + RBAC
# Architecture de contrôle d'accès basée sur les attributs
# ============================================================================

provider "aws" {
  region = var.aws_region
}

# ============================================================================
# 1. TABLES DYNAMODB (Ressources à Protéger)
# ============================================================================

# --- Table IT ---
resource "aws_dynamodb_table" "clients" {
  name         = "Clients"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "ClientID"

  attribute {
    name = "ClientID"
    type = "S"
  }

  tags = {
    Department  = "IT"
    Environment = var.environment
  }
}

# --- Table RH ---
resource "aws_dynamodb_table" "employees" {
  name         = "Employees"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "EmployeeID"

  attribute {
    name = "EmployeeID"
    type = "S"
  }

  tags = {
    Department  = "HR"
    Environment = var.environment
  }
}

# --- Table Comptabilité ---
resource "aws_dynamodb_table" "invoices" {
  name         = "Invoices"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "InvoiceID"

  attribute {
    name = "InvoiceID"
    type = "S"
  }

  tags = {
    Department  = "Comptabilite"
    Environment = var.environment
  }
}

# --- Tables Finance ---
resource "aws_dynamodb_table" "budget" {
  name         = "Budget"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "BudgetID"

  attribute {
    name = "BudgetID"
    type = "S"
  }

  tags = {
    Department  = "Finance"
    Environment = var.environment
  }
}

resource "aws_dynamodb_table" "investments" {
  name         = "Investments"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "InvestmentID"

  attribute {
    name = "InvestmentID"
    type = "S"
  }

  tags = {
    Department  = "Finance"
    Environment = var.environment
  }
}

resource "aws_dynamodb_table" "forecasts" {
  name         = "Forecasts"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "ForecastID"

  attribute {
    name = "ForecastID"
    type = "S"
  }

  tags = {
    Department  = "Finance"
    Environment = var.environment
  }
}

# ============================================================================
# 2. POLITIQUE ABAC (Une Seule Politique pour Tous!)
# ============================================================================
resource "aws_iam_policy" "abac_policy" {
  name        = "DynamoDB_ABAC_Policy"
  description = "Autorise l'accès si le tag Department correspond"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "ABACAccessControl"
        Effect = "Allow"
        Action = [
          "dynamodb:GetItem",
          "dynamodb:PutItem",
          "dynamodb:UpdateItem",
          "dynamodb:DeleteItem",
          "dynamodb:Query",
          "dynamodb:Scan",
          "dynamodb:DescribeTable"
        ]
        Resource = [
          aws_dynamodb_table.clients.arn,
          aws_dynamodb_table.employees.arn,
          aws_dynamodb_table.invoices.arn,
          aws_dynamodb_table.budget.arn,
          aws_dynamodb_table.investments.arn,
          aws_dynamodb_table.forecasts.arn
        ]
        Condition = {
          StringEquals = {
            "aws:ResourceTag/Department" = "$${aws:PrincipalTag/Department}"
          }
        }
      },
      {
        Sid      = "ListTables"
        Effect   = "Allow"
        Action   = ["dynamodb:ListTables"]
        Resource = "*"
      }
    ]
  })
}

# ============================================================================
# 3. UTILISATEURS
# ============================================================================

# --- IT ---
resource "aws_iam_user" "kevin_it" {
  name = "Kevin_Dev_IT"
  tags = { Department = "IT", Role = "Developer" }
}

resource "aws_iam_user" "alice_it" {
  name = "Alice_Admin_IT"
  tags = { Department = "IT", Role = "Admin" }
}

# --- RH ---
resource "aws_iam_user" "marie_rh" {
  name = "Marie_Manager_HR"
  tags = { Department = "HR", Role = "Manager" }
}

resource "aws_iam_user" "bob_rh" {
  name = "Bob_Stagiaire_HR"
  tags = { Department = "HR", Role = "Intern" }
}

# --- Comptabilité ---
resource "aws_iam_user" "paul_compta" {
  name = "Paul_Comptable"
  tags = { Department = "Comptabilite", Role = "Accountant" }
}

resource "aws_iam_user" "sophie_compta" {
  name = "Sophie_Chef_Comptable"
  tags = { Department = "Comptabilite", Role = "Chief" }
}

# --- Finance ---
resource "aws_iam_user" "thomas_finance" {
  name = "Thomas_CFO"
  tags = { Department = "Finance", Role = "CFO" }
}

resource "aws_iam_user" "julie_finance" {
  name = "Julie_Analyste_Finance"
  tags = { Department = "Finance", Role = "Analyst" }
}

resource "aws_iam_user" "marc_finance" {
  name = "Marc_Controller_Finance"
  tags = { Department = "Finance", Role = "Controller" }
}

# ============================================================================
# 4. GROUPE RBAC
# ============================================================================
resource "aws_iam_group" "groupe_employes" {
  name = "Groupe_Employes_DynamoDB"
  path = "/users/"
}

resource "aws_iam_group_policy_attachment" "attach_abac_policy" {
  group      = aws_iam_group.groupe_employes.name
  policy_arn = aws_iam_policy.abac_policy.arn
}

# ============================================================================
# 5. MEMBERSHIP (Utilisateurs → Groupe)
# ============================================================================
resource "aws_iam_user_group_membership" "memberships" {
  for_each = toset([
    aws_iam_user.kevin_it.name,
    aws_iam_user.alice_it.name,
    aws_iam_user.marie_rh.name,
    aws_iam_user.bob_rh.name,
    aws_iam_user.paul_compta.name,
    aws_iam_user.sophie_compta.name,
    aws_iam_user.thomas_finance.name,
    aws_iam_user.julie_finance.name,
    aws_iam_user.marc_finance.name
  ])

  user   = each.value
  groups = [aws_iam_group.groupe_employes.name]
}

# ============================================================================
# 6. CLÉS D'ACCÈS (Pour CLI)
# ============================================================================
resource "aws_iam_access_key" "kevin_key" {
  user = aws_iam_user.kevin_it.name
}

resource "aws_iam_access_key" "alice_key" {
  user = aws_iam_user.alice_it.name
}

resource "aws_iam_access_key" "marie_key" {
  user = aws_iam_user.marie_rh.name
}

resource "aws_iam_access_key" "bob_key" {
  user = aws_iam_user.bob_rh.name
}

resource "aws_iam_access_key" "paul_key" {
  user = aws_iam_user.paul_compta.name
}

resource "aws_iam_access_key" "sophie_key" {
  user = aws_iam_user.sophie_compta.name
}

resource "aws_iam_access_key" "thomas_key" {
  user = aws_iam_user.thomas_finance.name
}

resource "aws_iam_access_key" "julie_key" {
  user = aws_iam_user.julie_finance.name
}

resource "aws_iam_access_key" "marc_key" {
  user = aws_iam_user.marc_finance.name
}

# ============================================================================
# 7. CONSOLE LOGIN (Pour accès graphique)
# ============================================================================
resource "aws_iam_user_login_profile" "kevin_console" {
  user                    = aws_iam_user.kevin_it.name
  password_reset_required = false
}

resource "aws_iam_user_login_profile" "bob_console" {
  user                    = aws_iam_user.bob_rh.name
  password_reset_required = false
}

resource "aws_iam_user_login_profile" "paul_console" {
  user                    = aws_iam_user.paul_compta.name
  password_reset_required = false
}

resource "aws_iam_user_login_profile" "thomas_console" {
  user                    = aws_iam_user.thomas_finance.name
  password_reset_required = false
}

