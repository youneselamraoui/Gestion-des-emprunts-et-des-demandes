<script setup lang="ts">
import keycloak from "@/services/keycloak";

const items = [
  { name: "Tableau de bord", path: "/Home" },
  { name: "Stock", path: "/Stock" },
  { name: "Historique", path: "/History" },
  { name: "Paramètres", path: "/Settings" },
];

const logout = () => {
  keycloak.logout();
};
</script>

<template>
  <aside class="sidebar">
    <h2 class="sidebar-title">GESTION DU<br />PARC INFORMATIQUE</h2>

    <nav class="sidebar-nav">
      <RouterLink v-for="item in items" :key="item.path" :to="item.path">
        {{ item.name }}
      </RouterLink>
    </nav>

    <button class="logout" @click="logout">Déconnexion</button>
  </aside>
</template>

<style scoped>
.sidebar {
  width: 280px;
  height: 100vh;
  background: var(--color-sidebar);
  color: #ffffff;
  display: flex;
  flex-direction: column;
  padding: 32px 16px;
}

.sidebar-title {
  font-size: 18px;
  font-weight: 700;
  line-height: 1.3;
  padding: 0 16px;
  margin-bottom: 32px;
}

.sidebar-nav {
  display: flex;
  flex-direction: column;
  gap: 6px;
  flex: 1;
}

.sidebar-nav a {
  color: #e5e7eb;
  text-decoration: none;
  padding: 14px 16px;
  border-radius: 8px;
  font-size: 16px;
}

.sidebar-nav a:hover {
  background: #2a2a2a;
}

.sidebar-nav a.router-link-active {
  background: var(--color-primary);
  color: #ffffff;
  font-weight: 700;
}

.logout {
  background: transparent;
  border: none;
  color: #e5e7eb;
  font-size: 16px;
  text-align: left;
  padding: 14px 16px;
  border-radius: 8px;
  cursor: pointer;
}

.logout:hover {
  background: #2a2a2a;
}
</style>