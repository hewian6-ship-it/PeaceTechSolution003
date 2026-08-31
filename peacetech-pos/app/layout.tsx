import './globals.css';
import { createClient } from '@/lib/supabase-server';
import Link from 'next/link';
import { Home, ShoppingCart, Package, Settings, Receipt } from 'lucide-react';

export const metadata={title:'Peace Tech Solution POS',description:'Production-ready POS'};
export default async function RootLayout({children}:{children:React.ReactNode}){
  const supabase=await createClient(); const {data:{user}}=await supabase.auth.getUser();
  const links=[['/dashboard','Dashboard',Home],['/orders','Orders',Receipt],['/orders/new','New Order',ShoppingCart],['/products','Products',Package],['/settings','Settings',Settings]] as const;
  return <><div className="mobile-nav">{user&&links.map(([href,label,Icon])=><Link key={href} href={href}><Icon size={15} style={{verticalAlign:'middle'}}/> {label}</Link>)}</div><div className="shell">{user&&<aside className="side"><div className="brand"><img src="/logo.png"/><span>Peace Tech POS</span></div><nav className="nav">{links.map(([href,label,Icon])=><Link key={href} href={href}><Icon size={17} style={{verticalAlign:'middle',marginRight:8}}/>{label}</Link>)}</nav></aside>}<main className={user?'main':''}>{children}</main></div></>;
}
