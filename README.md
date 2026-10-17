# Data Platform — Projet de stage

## Présentation

Ce projet porte sur la mise en place d’un environnement de traitement et de supervision des données, dans le cadre d’un stage chez Les Eaux Minérales d’Oulmès.

Il comprend deux volets complémentaires :

- **Pipeline de prévisions de ventes :** ingestion des données dans PostgreSQL, transformation avec dbt selon l’architecture Medallion (Bronze, Silver et Gold), puis exploitation des indicateurs dans Apache Superset.
- **Monitoring des pipelines Airflow :** exploitation de l’API REST d’Apache Airflow pour récupérer les informations relatives aux exécutions des workflows et faciliter leur suivi.

## Architecture technique

Les principales technologies utilisées sont :

- **Docker :** conteneurisation et configuration de l’environnement.
- **PostgreSQL :** stockage des données et des informations de monitoring.
- **Apache Airflow :** orchestration et planification des traitements.
- **dbt :** transformation, structuration et validation des données.
- **Apache Superset :** visualisation des indicateurs et suivi des exécutions.
- **Python et SQL :** développement des scripts d’extraction et des transformations de données.

## Organisation du dépôt

| Répertoire | Description |
|---|---|
| `analytics/superset/` | Fichiers de configuration liés à Apache Superset. |
| `deployment/` | Documentation relative au déploiement de la solution. |
| `install/` | Scripts d’installation et de préparation de l’environnement. |
| `orchestration/` | Composants liés à l’orchestration des traitements. |
| `postgresql/` | Éléments associés à la base de données PostgreSQL. |
| `shared/` | Ressources partagées entre les composants. |
| `transformation/` | Éléments liés à la transformation et à l’organisation des données. |

Le dépôt contient également des fichiers de configuration Docker et des documents README complémentaires.

## Objectifs

- Automatiser les étapes de traitement des données de prévisions.
- Structurer les données pour faciliter leur analyse.
- Centraliser les informations de suivi des exécutions Airflow.
- Faciliter la visualisation des résultats et le suivi des pipelines.

## Sécurité

Les fichiers contenant des identifiants, des mots de passe, des clés API ou d’autres informations confidentielles ne doivent pas être publiés dans le dépôt. Les paramètres sensibles doivent être configurés séparément de manière sécurisée.

---

*Projet réalisé dans le cadre d’un stage en Data Engineering chez Les Eaux Minérales d’Oulmès.*