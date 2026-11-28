# Student Portfolio and Banking App

**Sven Beitenger - Developing DevOps**

A student portfolio that links to a banking app. Users can register, sign in, deposit and withdraw funds, and view their balance and transaction history.

The project uses HTML and CSS, Flask, Express, MongoDB, and Nginx. The [Kubernetes manifests](k8s/) include a Python worker that copies transaction records between the two MongoDB instances.

## Run locally

With Docker running, run this from the repository root.

```sh
docker compose up --build
```

Open the portfolio at http://localhost and select **View Banking App**.

In Docker Compose, use `/api/transactions` after signing in to view your history as JSON. The dashboard's **View Transactions** button uses a route that works with the Kubernetes proxy.
