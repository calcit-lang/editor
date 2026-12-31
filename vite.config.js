
import { defineConfig } from "vite";
import { respoCssPlugin } from "./.calcit/modules/respo.calcit/vite-plugin-respo-css.mjs";

export default defineConfig({
  plugins: [respoCssPlugin()],
  resolve: { preserveSymlinks: true },
  build: {
    minify: false,
  },
});
