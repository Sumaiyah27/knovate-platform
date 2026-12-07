import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};

Deno.serve(async (request: Request) => {
  if (request.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }
  if (request.method !== "POST") {
    return Response.json({ error: "Method not allowed." }, { status: 405, headers: corsHeaders });
  }

  const url = Deno.env.get("SUPABASE_URL");
  const anonKey = Deno.env.get("SUPABASE_ANON_KEY");
  const serviceRoleKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
  const authorization = request.headers.get("Authorization");
  if (!url || !anonKey || !serviceRoleKey || !authorization) {
    return Response.json({ error: "Server configuration is incomplete." }, { status: 500, headers: corsHeaders });
  }

  const callerClient = createClient(url, anonKey, {
    global: { headers: { Authorization: authorization } },
  });
  const { data: { user }, error: authError } = await callerClient.auth.getUser();
  if (authError || !user) {
    return Response.json({ error: "Sign in to manage members." }, { status: 401, headers: corsHeaders });
  }

  const adminClient = createClient(url, serviceRoleKey, {
    auth: { autoRefreshToken: false, persistSession: false },
  });
  const { data: profile } = await adminClient
    .from("profiles")
    .select("role,status")
    .eq("id", user.id)
    .maybeSingle();
  if (profile?.role !== "owner" || profile.status !== "active") {
    return Response.json({ error: "Only the active owner can manage members." }, { status: 403, headers: corsHeaders });
  }

  let payload: { userId?: string; action?: string };
  try {
    payload = await request.json();
  } catch {
    return Response.json({ error: "Invalid request body." }, { status: 400, headers: corsHeaders });
  }
  const userId = payload.userId;
  if (!userId || userId === user.id) {
    return Response.json({ error: "You cannot remove your own owner account." }, { status: 400, headers: corsHeaders });
  }

  const { data: target } = await adminClient
    .from("profiles")
    .select("role")
    .eq("id", userId)
    .maybeSingle();
  if (!target || target.role === "owner") {
    return Response.json({ error: "That account cannot be removed here." }, { status: 404, headers: corsHeaders });
  }

  const { error } = await adminClient.auth.admin.deleteUser(userId);
  if (error) {
    return Response.json({ error: error.message }, { status: 400, headers: corsHeaders });
  }
  return Response.json({ removed: true }, { headers: corsHeaders });
});