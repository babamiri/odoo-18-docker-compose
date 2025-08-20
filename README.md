# Odoo 18.0 Docker Compose Setup

A production-ready Docker Compose setup for Odoo 18.0 with PostgreSQL 17, Nginx reverse proxy, and SSL support.

## Quick Installation

1. Install [Docker](https://docs.docker.com/get-docker/) and [Docker Compose](https://docs.docker.com/compose/install/)

2. Clone this repository:
```bash
git clone <repository-url>
cd odoo-18-docker-compose
```

3. Set up environment variables:
```bash
cp .env.example .env
# Edit .env file with your configuration
```

4. Start the services:
```bash
docker-compose up -d
```

5. Access Odoo at `http://localhost:10018`

## Development Environment

For development purposes, you can use the development configuration:

```bash
docker-compose -f '.\docker-compose -dev.yml' up -d
```

## Environment Configuration

The project uses environment variables for configuration. Copy `.env.example` to `.env` and modify the values:

```bash
cp .env.example .env
```

### Key Environment Variables:

- `POSTGRES_USER`: Database username (default: odoo)
- `POSTGRES_PASSWORD`: Database password (default: odoo18@2024)
- `POSTGRES_DB`: Database name (default: postgres)
- `ODOO_ADMIN_PASSWORD`: Odoo admin password (default: welcome1)
- `DB_HOST`: Database host (default: db)

## Usage

Start the services:
```bash
docker-compose up -d
```


## SSL
replace private and public key in nginx/ssl folder

## Custom addons

The **addons/** folder contains custom addons. Just put your custom addons if you have any.

## Enterprise and Custom Development Modules

If you have enterprise modules or custom developed modules, you should place them in the **addons/** folder. First create a subfolder, then place your modules inside it.

```bash
mkdir addons
```

## Project Structure

```
odoo-18-docker-compose/
├── addons/                    # Custom and enterprise modules
├── docker-compose.yml         # Production configuration
├── docker-compose-dev.yml     # Development configuration
├── entrypoint.sh              # Container entrypoint script
│   ├── odoo.conf              # Odoo configuration
│   ├── requirements.txt       # Python dependencies
├── nginx/                     # Nginx configuration
│   ├── nginx.conf             # Nginx main config
│   └── ssl/                   # SSL certificates
├── postgresql/                # PostgreSQL data
└── README.md                  # This file
```

## Odoo configuration & log

* To change Odoo configuration, edit file: **etc/odoo.conf**.
* Log file: **etc/odoo-server.log**
* Default database password (**admin_passwd**) is `cubic.info`, please change it @ [etc/odoo.conf#L60](/etc/odoo.conf#L60)


## Odoo container management

**Run Odoo**:

``` bash
docker-compose up -d
```

**Restart Odoo**:

``` bash
docker-compose restart
```

**Stop Odoo**:

``` bash
docker-compose down
```

## Live chat

In [docker-compose.yml#L21](docker-compose.yml#L21), we exposed port **20018** for live-chat on host.

Configuring **nginx** to activate live chat feature (in production):

``` conf
#...
server {
    #...
    location /longpolling/ {
        proxy_pass http://0.0.0.0:20018/longpolling/;
    }
    #...
}
#...
```

## docker-compose.yml

* odoo:18
* postgres:17

