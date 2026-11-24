#!/bin/bash

# Przygotowanie katalogów i uruchomienie
# Przy montowaniu lokalnego katalogu dla pgAdmin 4 jest jedna częsta pułapka: proces wewnątrz kontenera działa jako użytkownik o UID 5050.
# Jeśli katalog utworzy się z uprawnieniami root lub Twojego użytkownika, pgAdmin wyrzuci Permission denied przy starcie.

# Utwórz katalogi na wolumeny i nadaj uprawnienia dla pgAdmina:
mkdir -p postgres_data pgadmin_data
sudo chown -R 5050:5050 pgadmin_data
