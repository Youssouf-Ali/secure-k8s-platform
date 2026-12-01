# Journal des blocages

Un blocage = un problème, sa cause, sa solution. C'est ma base de révision pour les entretiens.

## Modèle

- **Date** :
- **Problème** :
- **Cause** :
- **Solution** :
- **Ce que j'ai retenu** :

## 2026-12-01
- Corrigé le module `network` : déclaration explicite du provider `digitalocean/digitalocean`.
- Écrit le module `doks-cluster` (variables validées, kubeconfig sensible) et branché dans `envs/dev`.
- Première CI GitHub Actions : `terraform fmt/validate`, Gitleaks, Trivy.
- Trivy a signalé DIG-0008 (auto-upgrade absent) : corrigé avec `auto_upgrade = true`.
- Bloqué : pas de `plan`/`apply` tant que le moyen de paiement DigitalOcean n'est pas validé.
