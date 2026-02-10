#!/bin/bash

# Couleurs
GREEN='\033[0;32m'
RED='\033[0;31m'
BLUE='\033[0;34m'
NC='\033[0m'

echo ""
echo -e "${BLUE}╔════════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║        🧪 TESTS ABAC - Contrôle d'Accès par Tags           ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════════════════════╝${NC}"
echo ""

# ============================================
# KEVIN (IT)
# ============================================
echo -e "${BLUE}┌────────────────────────────────────────────────────────────┐${NC}"
echo -e "${BLUE}│ 👨‍💻 KEVIN (Département: IT)                                 │${NC}"
echo -e "${BLUE}└────────────────────────────────────────────────────────────┘${NC}"

echo -n "  → Accès à Clients (IT): "
if aws dynamodb describe-table --table-name Clients --profile kevin > /dev/null 2>&1; then
    echo -e "${GREEN}✅ AUTORISÉ${NC}"
else
    echo -e "${RED}❌ REFUSÉ${NC}"
fi

echo -n "  → Accès à Employees (HR): "
if aws dynamodb describe-table --table-name Employees --profile kevin > /dev/null 2>&1; then
    echo -e "${RED}⚠️ AUTORISÉ (Problème!)${NC}"
else
    echo -e "${GREEN}✅ REFUSÉ (Correct!)${NC}"
fi

echo -n "  → Accès à Budget (Finance): "
if aws dynamodb describe-table --table-name Budget --profile kevin > /dev/null 2>&1; then
    echo -e "${RED}⚠️ AUTORISÉ (Problème!)${NC}"
else
    echo -e "${GREEN}✅ REFUSÉ (Correct!)${NC}"
fi
echo ""

# ============================================
# BOB (HR)
# ============================================
echo -e "${BLUE}┌────────────────────────────────────────────────────────────┐${NC}"
echo -e "${BLUE}│ 👦 BOB (Département: HR)                                   │${NC}"
echo -e "${BLUE}└────────────────────────────────────────────────────────────┘${NC}"

echo -n "  → Accès à Employees (HR): "
if aws dynamodb describe-table --table-name Employees --profile bob > /dev/null 2>&1; then
    echo -e "${GREEN}✅ AUTORISÉ${NC}"
else
    echo -e "${RED}❌ REFUSÉ${NC}"
fi

echo -n "  → Accès à Clients (IT): "
if aws dynamodb describe-table --table-name Clients --profile bob > /dev/null 2>&1; then
    echo -e "${RED}⚠️ AUTORISÉ (Problème!)${NC}"
else
    echo -e "${GREEN}✅ REFUSÉ (Correct!)${NC}"
fi

echo -n "  → Accès à Invoices (Compta): "
if aws dynamodb describe-table --table-name Invoices --profile bob > /dev/null 2>&1; then
    echo -e "${RED}⚠️ AUTORISÉ (Problème!)${NC}"
else
    echo -e "${GREEN}✅ REFUSÉ (Correct!)${NC}"
fi
echo ""

# ============================================
# PAUL (Comptabilité)
# ============================================
echo -e "${BLUE}┌────────────────────────────────────────────────────────────┐${NC}"
echo -e "${BLUE}│ 👨‍💼 PAUL (Département: Comptabilité)                        │${NC}"
echo -e "${BLUE}└────────────────────────────────────────────────────────────┘${NC}"

echo -n "  → Accès à Invoices (Compta): "
if aws dynamodb describe-table --table-name Invoices --profile paul > /dev/null 2>&1; then
    echo -e "${GREEN}✅ AUTORISÉ${NC}"
else
    echo -e "${RED}❌ REFUSÉ${NC}"
fi

echo -n "  → Accès à Clients (IT): "
if aws dynamodb describe-table --table-name Clients --profile paul > /dev/null 2>&1; then
    echo -e "${RED}⚠️ AUTORISÉ (Problème!)${NC}"
else
    echo -e "${GREEN}✅ REFUSÉ (Correct!)${NC}"
fi
echo ""

# ============================================
# THOMAS (Finance)
# ============================================
echo -e "${BLUE}┌────────────────────────────────────────────────────────────┐${NC}"
echo -e "${BLUE}│ 💰 THOMAS (Département: Finance)                           │${NC}"
echo -e "${BLUE}└────────────────────────────────────────────────────────────┘${NC}"

echo -n "  → Accès à Budget (Finance): "
if aws dynamodb describe-table --table-name Budget --profile thomas > /dev/null 2>&1; then
    echo -e "${GREEN}✅ AUTORISÉ${NC}"
else
    echo -e "${RED}❌ REFUSÉ${NC}"
fi

echo -n "  → Accès à Investments (Finance): "
if aws dynamodb describe-table --table-name Investments --profile thomas > /dev/null 2>&1; then
    echo -e "${GREEN}✅ AUTORISÉ${NC}"
else
    echo -e "${RED}❌ REFUSÉ${NC}"
fi

echo -n "  → Accès à Forecasts (Finance): "
if aws dynamodb describe-table --table-name Forecasts --profile thomas > /dev/null 2>&1; then
    echo -e "${GREEN}✅ AUTORISÉ${NC}"
else
    echo -e "${RED}❌ REFUSÉ${NC}"
fi

echo -n "  → Accès à Clients (IT): "
if aws dynamodb describe-table --table-name Clients --profile thomas > /dev/null 2>&1; then
    echo -e "${RED}⚠️ AUTORISÉ (Problème!)${NC}"
else
    echo -e "${GREEN}✅ REFUSÉ (Correct!)${NC}"
fi
echo ""

echo -e "${BLUE}╔════════════════════════════════════════════════════════════╗${NC}"
echo -e "${BLUE}║                   🎉 TESTS TERMINÉS!                       ║${NC}"
echo -e "${BLUE}╚════════════════════════════════════════════════════════════╝${NC}"
echo ""

