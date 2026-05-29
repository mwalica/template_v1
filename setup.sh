#!/bin/bash

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${YELLOW}🚀 Konfiguracja projektu Laravel (SQLite)...${NC}\n"

# 1. Skopiuj .env
if [ ! -f .env ]; then
    cp .env.example .env
    echo -e "${GREEN}✅ Skopiowano .env.example -> .env${NC}"
else
    echo -e "${YELLOW}⚠️  Plik .env już istnieje, pomijam...${NC}"
fi

# 2. Utwórz plik bazy SQLite
if [ ! -f database/database.sqlite ]; then
    touch database/database.sqlite
    echo -e "${GREEN}✅ Utworzono database/database.sqlite${NC}"
else
    echo -e "${YELLOW}⚠️  Plik database.sqlite już istnieje, pomijam...${NC}"
fi

# 3. Zainstaluj zależności PHP
echo -e "\n${YELLOW}📦 Instalacja zależności Composer...${NC}"
composer install

# 4. Wygeneruj klucz aplikacji
php artisan key:generate
echo -e "${GREEN}✅ Wygenerowano klucz aplikacji${NC}"

# 5. Zainstaluj zależności JS i zbuduj assety
echo -e "\n${YELLOW}📦 Instalacja zależności NPM...${NC}"
npm install

echo -e "\n${YELLOW}🔨 Budowanie assetów...${NC}"
npm run build

# 6. Stwórz symlink storage
php artisan storage:link
echo -e "${GREEN}✅ Storage link utworzony${NC}"

# 7. Uruchom migracje z seederami
echo -e "\n${YELLOW}🗄️  Uruchamianie migracji...${NC}"
php artisan migrate --seed

echo -e "\n${GREEN}✅ Projekt gotowy!${NC}"
echo -e "${GREEN}▶️  Uruchom serwer: php artisan serve${NC}"
