/** @type {import('tailwindcss').Config} */
module.exports = {
  content: [
    './pages/**/*.{js,ts,jsx,tsx,mdx}',
    './components/**/*.{js,ts,jsx,tsx,mdx}',
    './app/**/*.{js,ts,jsx,tsx,mdx}',
  ],
  theme: {
    extend: {
      fontFamily: {
        'hind-siliguri': ['Hind Siliguri', 'sans-serif'],
      },
      colors: {
        primary: {
          green: '#22c55e',
          light: '#86efac',
          dark: '#16a34a',
        },
        accent: {
          red: '#ef4444',
          light: '#fca5a5',
        },
      },
    },
  },
  plugins: [],
}


