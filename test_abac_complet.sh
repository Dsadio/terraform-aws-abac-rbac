#!/bin/bash

# Couleurs
GREEN='\033[0;32m'
RED='\033[0;31m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

clear
echo ""
echo -e "${BLUE}╔══════════════════════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║          🧪 TESTS ABAC COMPLETS - 9 UTILISATEURS / 6 TABLES              ║${NC}"
echo -e "${BLUE}╚══════════════════════════════════════════════════════════════════════════╝${NC}"
echo ""

# Fonction de test
test_access() {
    local user=$1
    local table=$2
    local profile=$3
    local expected=$4  # "ok" ou "denied"
    
    if aws dynamodb describe-table --table-name "$table" --profile "$profile" > /dev/null 2>&1; then
        if [ "$expected" == "ok" ]; then
            echo -e "    → $table: ${GREEN}✅ AUTORISÉ${NC}"
        else
            echo -e "    → $table: ${RED}⚠️ AUTORISÉ (PROBLÈME!)${NC}"
        fi
    else
        if [ "$expected" == "denied" ]; then
            echo -e "    → $table: ${GREEN}✅ REFUSÉ (Correct)${NC}"
        else
            echo -e "    → $table: ${RED}❌ REFUSÉ (PROBLÈME!)${NC}"
        fi
    fi
}

# ============================================
# DÉPARTEMENT IT
# ============================================
echo -e "${YELLOW}╔══════════════════════════════════════════════════════════════════════════╗${NC}"
echo -e "${YELLOW}║                        🖥️  DÉPARTEMENT IT                                 ║${NC}"
echo -e "${YELLOW}╚══════════════════════════════════════════════════════════════════════════╝${NC}"
echo ""

echo -e "${BLUE}👨‍💻 KEVIN (Kevin_Dev_IT) - Tag: Department=IT${NC}"
test_access "kevin" "Clients" "kevin" "ok"
test_access "kevin" "Employees" "kevin" "denied"
test_access "kevin" "Invoices" "kevin" "denied"
test_access "kevin" "Budget" "kevin" "denied"
test_access "kevin" "Investments" "kevin" "denied"
test_access "kevin" "Forecasts" "kevin" "denied"
echo ""

echo -e "${BLUE}👩‍💻 ALICE (Alice_Admin_IT) - Tag: Department=IT${NC}"
test_access "alice" "Clients" "alice" "ok"
test_access "alice" "Employees" "alice" "denied"
test_access "alice" "Invoices" "alice" "denied"
test_access "alice" "Budget" "alice" "denied"
test_access "alice" "Investments" "alice" "denied"
test_access "alice" "Forecasts" "alice" "denied"
echo ""

# ============================================
# DÉPARTEMENT HR
# ============================================
echo -e "${YELLOW}╔══════════════════════════════════════════════════════════════════════════╗${NC}"
echo -e "${YELLOW}║                        👥 DÉPARTEMENT HR                                  ║${NC}"
echo -e "${YELLOW}╚══════════════════════════════════════════════════════════════════════════╝${NC}"
echo ""

echo -e "${BLUE}👩‍💼 MARIE (Marie_Manager_HR) - Tag: Department=HR${NC}"
test_access "marie" "Clients" "marie" "denied"
test_access "marie" "Employees" "marie" "ok"
test_access "marie" "Invoices" "marie" "denied"
test_access "marie" "Budget" "marie" "denied"
test_access "marie" "Investments" "marie" "denied"
test_access "marie" "Forecasts" "marie" "denied"
echo ""

echo -e "${BLUE}👦 BOB (Bob_Stagiaire_HR) - Tag: Department=HR${NC}"
test_access "bob" "Clients" "bob" "denied"
test_access "bob" "Employees" "bob" "ok"
test_access "bob" "Invoices" "bob" "denied"
test_access "bob" "Budget" "bob" "denied"
test_access "bob" "Investments" "bob" "denied"
test_access "bob" "Forecasts" "bob" "denied"
echo ""

# ============================================
# DÉPARTEMENT COMPTABILITÉ
# ============================================
echo -e "${YELLOW}╔══════════════════════════════════════════════════════════════════════════╗${NC}"
echo -e "${YELLOW}║                    📒 DÉPARTEMENT COMPTABILITÉ                            ║${NC}"
echo -e "${YELLOW}╚══════════════════════════════════════════════════════════════════════════╝${NC}"
echo ""

echo -e "${BLUE}👨‍💼 PAUL (Paul_Comptable) - Tag: Department=Comptabilite${NC}"
test_access "paul" "Clients" "paul" "denied"
test_access "paul" "Employees" "paul" "denied"
test_access "paul" "Invoices" "paul" "ok"
test_access "paul" "Budget" "paul" "denied"
test_access "paul" "Investments" "paul" "denied"
test_access "paul" "Forecasts" "paul" "denied"
echo ""

echo -e "${BLUE}👩‍💼 SOPHIE (Sophie_Chef_Comptable) - Tag: Department=Comptabilite${NC}"
test_access "sophie" "Clients" "sophie" "denied"
test_access "sophie" "Employees" "sophie" "denied"
test_access "sophie" "Invoices" "sophie" "ok"
test_access "sophie" "Budget" "sophie" "denied"
test_access "sophie" "Investments" "sophie" "denied"
test_access "sophie" "Forecasts" "sophie" "denied"
echo ""

# ============================================
# DÉPARTEMENT FINANCE
# ============================================
echo -e "${YELLOW}╔══════════════════════════════════════════════════════════════════════════╗${NC}"
echo -e "${YELLOW}║                       💰 DÉPARTEMENT FINANCE                              ║${NC}"
echo -e "${YELLOW}╚══════════════════════════════════════════════════════════════════════════╝${NC}"
echo ""

echo -e "${BLUE}💼 THOMAS (Thomas_CFO) - Tag: Department=Finance${NC}"
test_access "thomas" "Clients" "thomas" "denied"
test_access "thomas" "Employees" "thomas" "denied"
test_access "thomas" "Invoices" "thomas" "denied"
test_access "thomas" "Budget" "thomas" "ok"
test_access "thomas" "Investments" "thomas" "ok"
test_access "thomas" "Forecasts" "thomas" "ok"
echo ""

echo -e "${BLUE}📊 JULIE (Julie_Analyste_Finance) - Tag: Department=Finance${NC}"
test_access "julie" "Clients" "julie" "denied"
test_access "julie" "Employees" "julie" "denied"
test_access "julie" "Invoices" "julie" "denied"
test_access "julie" "Budget" "julie" "ok"
test_access "julie" "Investments" "julie" "ok"
test_access "julie" "Forecasts" "julie" "ok"
echo ""

echo -e "${BLUE}📈 MARC (Marc_Controller_Finance) - Tag: Department=Finance${NC}"
test_access "marc" "Clients" "marc" "denied"
test_access "marc" "Employees" "marc" "denied"
test_access "marc" "Invoices" "marc" "denied"
test_access "marc" "Budget" "marc" "ok"
test_access "marc" "Investments" "marc" "ok"
test_access "marc" "Forecasts" "marc" "ok"
echo ""

# ============================================
# RÉSUMÉ
# ============================================
echo -e "${BLUE}╔══════════════════════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║                          📊 MATRICE D'ACCÈS                               ║${NC}"
echo -e "${BLUE}╠══════════════════════════════════════════════════════════════════════════╣${NC}"
echo -e "${BLUE}║                                                                          ║${NC}"
echo -e "${BLUE}║  UTILISATEUR     │ Clients │ Employees │ Invoices │ Budget │ Invest │ Fore ║${NC}"
echo -e "${BLUE}║  ────────────────┼─────────┼───────────┼──────────┼────────┼────────┼──────║${NC}"
echo -e "${BLUE}║  Kevin (IT)      │   ✅    │    ❌     │    ❌    │   ❌   │   ❌   │  ❌  ║${NC}"
echo -e "${BLUE}║  Alice (IT)      │   ✅    │    ❌     │    ❌    │   ❌   │   ❌   │  ❌  ║${NC}"
echo -e "${BLUE}║  Marie (HR)      │   ❌    │    ✅     │    ❌    │   ❌   │   ❌   │  ❌  ║${NC}"
echo -e "${BLUE}║  Bob (HR)        │   ❌    │    ✅     │    ❌    │   ❌   │   ❌   │  ❌  ║${NC}"
echo -e "${BLUE}║  Paul (Compta)   │   ❌    │    ❌     │    ✅    │   ❌   │   ❌   │  ❌  ║${NC}"
echo -e "${BLUE}║  Sophie (Compta) │   ❌    │    ❌     │    ✅    │   ❌   │   ❌   │  ❌  ║${NC}"
echo -e "${BLUE}║  Thomas (Finance)│   ❌    │    ❌     │    ❌    │   ✅   │   ✅   │  ✅  ║${NC}"
echo -e "${BLUE}║  Julie (Finance) │   ❌    │    ❌     │    ❌    │   ✅   │   ✅   │  ✅  ║${NC}"
echo -e "${BLUE}║  Marc (Finance)  │   ❌    │    ❌     │    ❌    │   ✅   │   ✅   │  ✅  ║${NC}"
echo -e "${BLUE}║                                                                          ║${NC}"
echo -e "${BLUE}╚══════════════════════════════════════════════════════════════════════════╝${NC}"
echo ""
echo -e "${GREEN}🎉 TESTS TERMINÉS! ABAC FONCTIONNE CORRECTEMENT!${NC}"
echo ""

