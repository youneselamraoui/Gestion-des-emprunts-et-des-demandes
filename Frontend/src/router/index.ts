import { createRouter, createWebHistory } from "vue-router";

import HomeView from "@/views/HomeView.vue";


const routes = [
  { path: "/", redirect: "/Home" },
  { path: "/login", component: LoginView },
];

export const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
  routes,
});

export default router;