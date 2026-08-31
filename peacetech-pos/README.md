# Peace Tech Solution POS

A real Supabase-backed POS starter, not a mock/demo dataset. It includes:
- Supabase Auth login
- Products stored in Supabase
- Create real orders
- Edit order customer/items
- Cancel an order without deleting history
- Printable receipts
- Settings for company name, logo, address, phone, TIN and receipt footer
- Company logo stored in Supabase Storage
- Vercel-ready Next.js app

## 1. Supabase setup
1. Create/open your Supabase project.
2. In **SQL Editor**, run `supabase/schema.sql`.
3. In **Authentication > Users**, create your POS login user with email/password.
4. Copy your Project URL and anon/publishable key.

## 2. Local environment
Copy `.env.example` to `.env.local` and fill:
`NEXT_PUBLIC_SUPABASE_URL`
`NEXT_PUBLIC_SUPABASE_ANON_KEY`

## 3. Run
`npm install`
`npm run dev`

## 4. GitHub + Vercel
Push this entire folder to a GitHub repository. Import the repo into Vercel. Add the same two environment variables in Vercel Project Settings > Environment Variables, then redeploy.

## Important
Do NOT put a Supabase service-role key in this project or in GitHub. The browser anon/publishable key is designed to be public; database access is protected by Supabase Auth + RLS.
