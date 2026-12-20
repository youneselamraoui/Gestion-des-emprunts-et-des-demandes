<script setup lang="ts">
import Sidebar from "@/components/layout/Sidebar.vue";
</script>

<template>
  <div class="layout">
    <Sidebar />

    <main class="page">
      <h1>Demandes de matériel</h1>
      <p class="subtitle">Gérer et suivre toutes les demandes de matériel</p>
      <button class="btn-primary">Nouvelle demande</button>
    </main>
  </div>
</template>

<style scoped>
.layout {
  display: flex;
  height: 100vh;
}

.page {
  flex: 1;
  padding: 40px;
  overflow-y: auto;
}

.page h1 {
  font-size: 36px;
  color: var(--color-sidebar);
}

.subtitle {
  color: var(--color-muted);
  margin: 6px 0 24px;
  font-size: 18px;
}
</style>