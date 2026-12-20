# Fabriquer l'APK (sans rien installer)

## 1. Serveur partagé (Supabase, gratuit)
1. supabase.com → New project.
2. SQL Editor → coller `supabase_setup.sql` → Run.
3. Settings > API → noter **Project URL** et clé **anon public**.

## 2. Mettre vos clés dans l'app
Ouvrir `www/config.js` et remplir :
    window.SUIVI_CONFIG={url:"https://xxxx.supabase.co",key:"VOTRE_CLE_ANON"};
Tous les téléphones seront alors connectés automatiquement.

## 3. Obtenir l'APK via GitHub (gratuit)
1. Créer un compte sur github.com → New repository (privé) → « uploading an existing file ».
2. Glisser TOUT le contenu de ce dossier (y compris le dossier `.github` ; si le navigateur le cache, utiliser Add file > Create new file et nommer `.github/workflows/build-apk.yml` en collant son contenu).
3. Onglet **Actions** → « Construire l'APK » → Run workflow (≈ 5 min).
4. Ouvrir l'exécution terminée → **Artifacts → suivi-arret-apk** → télécharger → décompresser → `app-debug.apk`.

## 4. Installer sur les téléphones
Envoyer `app-debug.apk` (WhatsApp, e-mail, USB), l'ouvrir, autoriser « sources inconnues ». Tous les téléphones partagent les mêmes arrêts en ligne.

Admin : code 1234 par défaut (à changer). Techniciens : mot de passe créé à la première connexion.
