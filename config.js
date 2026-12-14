// Cole aqui os dados do seu projeto (Supabase > Project Settings > API)
const db = supabase.createClient("https://qjslonsqsrvfgfktyugz.supabase.co", "sb_publishable_okZR9y7mixfrbwiFLCsSjw_l0MMf_3v");
const $ = s => document.querySelector(s);
const esc = t => String(t ?? "").replace(/[&<>"']/g, c => "&#" + c.charCodeAt(0) + ";");
const brl = v => Number(v).toLocaleString("pt-BR", { style: "currency", currency: "BRL" });
