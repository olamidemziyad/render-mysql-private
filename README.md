# MySQL Render (Private Service)

Ce dossier contient un Dockerfile minimal pour d?ployer MySQL sur Render en service priv? avec disque persistant.

## Fichiers
- `Dockerfile` : image MySQL officielle.
- `init.sql` : script d'initialisation optionnel.

## ?tapes Render
1. Cr?e un repo GitHub et pousse ce dossier (`appart`) dedans.
2. Render > New + > Private Service.
3. Connecte le repo GitHub qui contient le `Dockerfile`.
4. Dans **Advanced**, ajoute ces variables :
`MYSQL_ROOT_PASSWORD` mot de passe root
`MYSQL_DATABASE` nom de la base
`MYSQL_USER` utilisateur
`MYSQL_PASSWORD` mot de passe utilisateur
5. Render > New + > Disk.
`Name` mysql-data
`Size` 1 GB (ou plus)
`Mount Path` `/var/lib/mysql`
6. Dans le service MySQL (onglet Disks), attache le disque et v?rifie le `Mount Path`.

## Connexion depuis ton API Node.js (Render)
Puisque c'est un service priv?, seul un autre service Render peut s'y connecter.

Utilise comme h?te **le nom du service Render** (ex: `my-mysql-db`).

### Option A: DATABASE_URL (recommand?)
```
mysql://USER:PASSWORD@my-mysql-db:3306/DBNAME
```
Si le mot de passe contient des caract?res sp?ciaux (`@`, `#`, `:`), encode-le en URL.

### Option B: Variables s?par?es
`DB_HOST` = `my-mysql-db`
`DB_PORT` = `3306`
`DB_NAME` = `DBNAME`
`DB_USER` = `USER`
`DB_PASSWORD` = `PASSWORD`

## Exemple Sequelize
```js
const sequelize = new Sequelize(process.env.DATABASE_URL, {
  dialect: 'mysql',
  logging: false,
});
```

## Pousser sur GitHub (rappel rapide)
Dans `appart` :
```
git init

git add .

git commit -m "Add MySQL Dockerfile for Render"

git branch -M main

git remote add origin https://github.com/<user>/<repo>.git

git push -u origin main
```
