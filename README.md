# TP Data, XML: rapport de mandats

Module **Data, XML et Web Services** (Master II-BDCC, ENSET Mohammedia).

Un rapport contient des mandats. Chaque `mandat` a un numéro, une date, un montant et un état
(`reçu` ou `non reçu`). Il contient un `expediteur` et un `destinataire`, décrits par
`cin`, `nom`, `prenom` et `ville`.

## Travail demandé et fichiers

| N° | Travail | Fichier | Statut |
|----|---------|---------|--------|
| 1 | Représentation graphique de l'arbre XML | `arbre-xml-structure.png` | fait |
| 2 | DTD | `rapport.dtd` (document : `rapport-dtd.xml`) | fait |
| 3 | Schéma XML | `rapport.xsd` | fait |
| 4 | Document XML valide selon le schéma | `rapport-xsd.xml` | fait |
| 5 | Feuille de style XSL vers HTML | `rapport2html.xsl` (résultat : `rapport.html`) | fait |

## 1. Arbre XML

![Arbre XML](arbre-xml-structure.png)

Version texte :

```
rapport
└── mandat+              (1 ou plusieurs)
    ├── @num
    ├── @date
    ├── @montant
    ├── @etat
    ├── expediteur
    │   ├── @cin
    │   ├── @nom
    │   ├── @prenom
    │   └── @ville
    └── destinataire
        ├── @cin
        ├── @nom
        ├── @prenom
        └── @ville
```

## 2. DTD

`rapport.dtd` : `rapport` contient un ou plusieurs `mandat`. Un `mandat` contient un `expediteur`
puis un `destinataire`, tous deux vides (`EMPTY`) avec quatre attributs obligatoires.

Remarque : `etat` est déclaré `CDATA`. Une liste de valeurs `(reçu|non reçu)` est impossible en DTD
car les valeurs d'une énumération ne peuvent pas contenir d'espace. Le schéma XML le permet.

## 3. Schéma XML

`rapport.xsd` ajoute ce que la DTD ne sait pas faire :
- `etat` : seulement `reçu` ou `non reçu`
- `montant` : nombre strictement positif
- `date` : format année-mois-jour (accepte `2007-1-1`)
- `cin` : une ou deux lettres majuscules puis des chiffres
- `num` : entier positif, **unique** dans le rapport (`xs:unique`)
- un type `personneType` partagé par `expediteur` et `destinataire`

## 4. Document valide

`rapport-xsd.xml` référence le schéma avec `xsi:noNamespaceSchemaLocation="rapport.xsd"`.

Vérification :

```
xmllint --noout --valid  rapport-dtd.xml
xmllint --noout --schema rapport.xsd rapport-xsd.xml
```

##📸 Screenshot 1 : Résultat HTML après Transformation XSL
<img width="715" height="365" alt="image" src="https://github.com/user-attachments/assets/a756169b-1f0e-41e5-bcb2-e6825099fb8e" />

##📸 Screenshot 1 : releve credit


<img width="734" height="274" alt="image" src="https://github.com/user-attachments/assets/c4eef924-ae0b-412e-9221-c3c63c87b58b" />
