# TP2 – Technologie XML : Relevés de comptes bancaires

Gestion de relevés de comptes bancaires stockés au format XML.

## Contenu du dossier

| Question | Fichier(s) | Description |
|----------|-----------|-------------|
| **1. Arbre XML** | `1-structure-arbre.txt` | Structure graphique (arborescente) du document XML |
| **2. DTD** | `2-releve.dtd` | Déclaration DTD de la structure |
| | `2-exemple-dtd.xml` | Document XML **valide** par cette DTD |
| **3. Schéma XML** | `3-releve.xsd` | Schéma XSD de la structure |
| | `3-exemple-xsd.xml` | Document XML **valide** par ce schéma |
| **4. XSL (tout + totaux)** | `4-affichage-total.xsl` | Affiche toutes les données + total CREDIT et total DEBIT |
| | `4-releve-total.xml` | Relevé qui référence la feuille de style ci-dessus |
| **5. XSL (CREDIT)** | `5-affichage-credit.xsl` | Affiche uniquement les opérations de type CREDIT |
| | `5-releve-credit.xml` | Relevé qui référence la feuille de style ci-dessus |

## Comment tester

### Visualiser les transformations XSL (le plus simple)
Ouvrir dans un navigateur (ou via un IDE type Oxygen / VS Code + extension) :
- `4-releve-total.xml`  → tableau complet + totaux
- `5-releve-credit.xml` → tableau des seules opérations CREDIT

Chaque fichier XML contient une instruction de traitement
`<?xml-stylesheet ...?>` qui pointe vers sa feuille XSL.

> Remarque : certains navigateurs bloquent le chargement d'une XSL locale
> (sécurité `file://`). Dans ce cas, utiliser un serveur local ou un
> processeur XSLT (voir ci-dessous).

### Valider / transformer en ligne de commande
Avec `xmllint` (libxml2) :
```bash
# Validation DTD
xmllint --noout --dtdvalid 2-releve.dtd 2-exemple-dtd.xml

# Validation Schéma XSD
xmllint --noout --schema 3-releve.xsd 3-exemple-xsd.xml
```

Avec un processeur XSLT (ex. `xsltproc`) :
```bash
xsltproc 4-affichage-total.xsl  4-releve-total.xml  > total.html
xsltproc 5-affichage-credit.xsl 5-releve-credit.xml > credit.html
```

## Aperçu des rendus

### Question 4 — Relevé complet + totaux (`4-releve-total.xml` + `4-affichage-total.xsl`)
![Relevé de compte bancaire : toutes les opérations avec total CREDIT, total DEBIT et solde des mouvements](screenshots/4-total.png)

### Question 5 — Opérations CREDIT uniquement (`5-releve-credit.xml` + `5-affichage-credit.xsl`)
![Opérations de type CREDIT uniquement, avec le total et le nombre d'opérations](screenshots/5-credit.png)

## Vérifications déjà effectuées
- `2-exemple-dtd.xml` : **valide** par `2-releve.dtd`
- `3-exemple-xsd.xml` : **valide** par `3-releve.xsd`
- Transformations XSL testées : Total CREDIT = **79000**, Total DEBIT = **3520**,
  solde des mouvements = **75480**, 2 opérations CREDIT.

## Notes sur la structure
- Élément racine : `releve` (attribut `RIB`).
- `dateReleve`, `solde`, puis `operations` (attributs `dateDebut`, `dateFin`).
- `operation` : élément **vide**, décrit par ses attributs
  `type` (**CREDIT** | **DEBIT**), `date`, `montant`, `description`.
- L'attribut mal orthographié `desciption` de l'énoncé a été corrigé
  en `description` de façon cohérente dans tous les fichiers.
