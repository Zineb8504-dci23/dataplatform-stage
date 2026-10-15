-- Utilisateur dédié Superset (mot de passe sans caractères spéciaux)
DO $$
BEGIN
  IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 'superset') THEN
    CREATE USER superset WITH PASSWORD 'superset123';
  END IF;
END
$$;

SELECT 'CREATE DATABASE superset OWNER superset'
WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = 'superset')\gexec

GRANT ALL PRIVILEGES ON DATABASE superset TO superset;
