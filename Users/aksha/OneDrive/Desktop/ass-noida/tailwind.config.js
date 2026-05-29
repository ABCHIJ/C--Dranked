/** @type {import('tailwindcss').Config} */
module.exports = {
  content: [
    "./src/app/**/*.{js,jsx}",
    "./src/components/**/*.{js,jsx}",
  ],
  theme: {
    extend: {
      colors: {
        brand: {
          red: "#B21F24",       // traditional Sahitya Sabha red
          deep: "#7A1417",      // darker red for hovers
          ink: "#141414",       // near-black
          charcoal: "#232323",
          gold: "#C9A227",       // cultural accent
          cream: "#FBF7F0",      // warm background
          paper: "#FFFFFF",
        },
      },
      fontFamily: {
        sans: ["var(--font-sans)", "system-ui", "sans-serif"],
        serif: ["Georgia", "'Times New Roman'", "serif"],
      },
      boxShadow: {
        soft: "0 10px 30px -12px rgba(20,20,20,0.18)",
        card: "0 4px 20px -6px rgba(20,20,20,0.12)",
      },
      keyframes: {
        fadeup: {
          "0%": { opacity: "0", transform: "translateY(12px)" },
          "100%": { opacity: "1", transform: "translateY(0)" },
        },
      },
      animation: {
        fadeup: "fadeup 0.6s ease-out both",
      },
    },
  },
  plugins: [],
};
