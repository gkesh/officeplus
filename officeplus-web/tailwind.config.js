/** @type {import('tailwindcss').Config} */
const colors = require('tailwindcss/colors');

export default {
  content: [
    "./resources/**/*.blade.php",
    "./resources/**/*.js"
  ],
  safelist: [
    "bg-blue-200",
    "bg-red-200",
    "bg-green-200",
    "bg-teal-200",
    "bg-indigo-200",
    "bg-amber-200",
    "text-blue-900",
    "text-red-900",
    "text-green-900",
    "text-teal-900",
    "text-indigo-900",
    "text-amber-900",
  ],
  theme: {
    extend: {},
  },
  plugins: [],
}
