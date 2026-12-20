import "./assets/main.css";

import { createApp } from "vue";
import App from "./App.vue";
import router from "./router";
import keycloak from "./services/keycloak";

keycloak
  .init({
    onLoad: "login-required",
    checkLoginIframe: false,
  })
  .then((authenticated) => {
    if (!authenticated) return;

    const app = createApp(App);

    app.use(router);

    app.mount("#app");
    setInterval(
      () => keycloak.updateToken(30).catch(() => keycloak.logout()),
      60000,
    );
  });