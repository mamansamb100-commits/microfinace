# MicroBank Manager

Application web de gestion d'une institution de microfinance réalisée en **Java Jakarta EE**, en reprenant l'organisation générale du projet pédagogique `book-management-jee2` : packages `config`, `filters`, `models`, `repositories`, `services`, `servlets`, ressources `META-INF` et vues JSP regroupées dans `WEB-INF/views`.

## Fonctionnalités

L'application fournit une authentification par formulaire et `HttpSession`, une protection des routes par filtre, un tableau de bord, la création et la recherche paginée des clients, l'ouverture de comptes courant ou épargne, ainsi que les dépôts, retraits et virements. Les règles métier principales sont contrôlées : montant positif, compte actif, solde suffisant et comptes source/destination distincts. Les opérations financières sont exécutées avec une transaction JPA afin de garantir le rollback en cas d'erreur.

Les entités persistées sont `User`, `Client`, `Account` et `Operation`. Les relations minimales du cahier des charges sont respectées : un client possède plusieurs comptes, un compte possède plusieurs opérations et un utilisateur peut être associé à plusieurs opérations.

## Outils et technologies

| Élément | Technologie |
|---|---|
| Langage | Java 25 (JDK 25) |
| Serveur | Apache Tomcat 10.1+ |
| Web | Jakarta Servlet 6.1, JSP, JSTL |
| Persistance | Jakarta Persistence 3.0, Hibernate ORM 6.6 |
| Base de données | PostgreSQL |
| Construction | Apache Maven |
| Interface | Bootstrap 5.3 |
| Architecture | MVC, Repository/DAO, Service |
| Versionnement | Git et dépôt GitHub/GitLab à renseigner dans le Google Sheet |

## Prérequis

Installer **JDK 25**, Maven, PostgreSQL et Tomcat 10.1 ou une version ultérieure compatible Jakarta EE 10. Vérifier la version avec `java -version` et `javac -version`. Créer la base avec `psql -U postgres -f database.sql`, puis vérifier les paramètres JDBC dans `src/main/resources/META-INF/persistence.xml`.

## Commandes

```bash
createdb -U postgres microbank_db
mvn clean package -DskipTests
cp target/microfinance.war $CATALINA_HOME/webapps/
$CATALINA_HOME/bin/startup.sh
```

L'application est ensuite accessible à `http://localhost:8080/microfinance/`. Pour arrêter Tomcat : `shutdown.sh`.

## Configuration de la base

Par défaut, l'application utilise `jdbc:postgresql://localhost:5432/microbank_db`, l'utilisateur `postgres` et le mot de passe `postgres`. Au premier lancement, le compte de test est créé automatiquement : `admin` / `admin123`. Adapter les quatre propriétés JDBC de `persistence.xml` au poste utilisé. Hibernate utilise `update` pour créer ou mettre à jour les tables au démarrage.

## Organisation du projet

```text
src/main/java/sn/iage/isi/microfinance/
├── config/         # EntityManagerFactory
├── filters/        # protection des pages
├── models/         # entités JPA et énumérations
├── repositories/   # accès aux données
├── services/       # règles métier et transactions
└── servlets/       # contrôleurs HTTP
src/main/resources/META-INF/persistence.xml
src/main/webapp/WEB-INF/views/  # vues JSP
```

## Dépôt et Google Sheet

Le lien du dépôt Git du projet doit être copié dans la ligne ou la colonne indiquée par l'enseignant dans le Google Sheet. Le Google Sheet ne fait pas partie du code source : il sert uniquement au référencement des dépôts remis.

## Limites et extensions prévues

La base technique est prête pour ajouter l'historique filtré, l'export CSV, le relevé PDF et la gestion administrative des utilisateurs. Ces extensions devront réutiliser `OperationRepository`, le service transactionnel et les vues JSP déjà organisées dans `WEB-INF/views`, sans introduire Spring Boot ni Spring MVC.
