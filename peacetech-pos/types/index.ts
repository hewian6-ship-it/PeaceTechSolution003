export type Product = { id:string; sku:string; name:string; price:number; active:boolean };
export type OrderItem = { id?:string; product_id:string; product_name:string; sku:string; qty:number; unit_price:number; line_total:number };
export type Order = { id:string; order_no:string; status:'completed'|'cancelled'|'draft'; customer_name:string|null; subtotal:number; tax:number; total:number; created_at:string; items?:OrderItem[] };
export type CompanySettings = { id:string; company_name:string; logo_url:string|null; address:string|null; phone:string|null; tin_number:string|null; receipt_footer:string|null };
