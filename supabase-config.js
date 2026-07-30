// ---------------------------------------------------------
// Fill these in from your Supabase project:
// Project Settings -> API -> Project URL / anon public key
// ---------------------------------------------------------
const SUPABASE_URL = "https://sifugnkcyvreapurtiif.supabase.co";
const SUPABASE_ANON_KEY = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InNpZnVnbmtjeXZyZWFwdXJ0aWlmIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODUzMjIyOTIsImV4cCI6MjEwMDg5ODI5Mn0.l-kZy-6VvNOGzrC-r-_4CZlZV8VYMLJec4z7urOjhGM";

const supabaseClient = window.supabase.createClient(SUPABASE_URL, SUPABASE_ANON_KEY);
