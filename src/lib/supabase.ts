import { createClient } from '@supabase/supabase-js';

const supabaseUrl = import.meta.env.VITE_SUPABASE_URL;
const supabaseAnonKey = import.meta.env.VITE_SUPABASE_ANON_KEY;

export const supabase = createClient(supabaseUrl, supabaseAnonKey);

// --- Novas definições de tipo aqui ---
export type Product = {
  id: string;
  name: string;
  category: 'fruta' | 'verdura' | 'legume';
  price: number;
  image_url?: string; // Opcional, pois pode não ter imagem
  created_at?: string | null; // Pode ser null se ainda não foi salvo, ou undefined se não vier
  user_id?: string | null; // Opcional no cliente, será preenchido pelo servidor ou na criação
};
