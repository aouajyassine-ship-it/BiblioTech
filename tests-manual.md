# Journal des tests manuels – Médiathèque

## Test 1 : Unicité de l'ISBN et de l'email
- **Objectif :** Vérifier que l'ISBN et l'email ne peuvent pas être dupliqués.
- **Résultat attendu :** Les valeurs dupliquées sont refusées.
- **Résultat obtenu :** Les deux colonnes possèdent une contrainte UNIQUE (`Non_unique = 0`).
- **Statut :** Réussi.

## Test 2 : Suppression d'un adhérent
- **Objectif :** Vérifier le comportement de ON DELETE RESTRICT.
- **Résultat attendu :** La suppression d'un adhérent possédant un prêt est refusée.
- **Résultat obtenu :** À compléter après exécution.
- **Statut :** À tester.

## Test 3 : Valeur par défaut
- **Objectif :** Vérifier la valeur par défaut de date_retour_effective.
- **Résultat attendu :** La valeur NULL est automatiquement attribuée si aucune date n'est fournie.
- **Résultat obtenu :** À compléter après exécution.
- **Statut :** À tester.

## Test 4 : Contrainte CHECK
- **Objectif :** Vérifier que la date de retour prévue ne peut pas être antérieure à la date d'emprunt.
- **Résultat attendu :** L'insertion est refusée.
- **Résultat obtenu :** À compléter après exécution.
- **Statut :** À tester.

## Test 5 : Insertion invalide
- **Objectif :** Essayer d'insérer un email déjà utilisé.
- **Résultat attendu :** L'insertion est refusée à cause de la contrainte UNIQUE.
- **Résultat obtenu :** À compléter avec le message d'erreur exact.
- **Statut :** À tester.
