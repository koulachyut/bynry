app.get("/api/companies/:company_id/alerts/low-stock", (req, res) => {
  const companyId = parseInt(req.params.company_id);

  // Find warehouses for this company
  const companyWarehouses = warehouses.filter(w => w.company_id === companyId);

  // Collect alerts
  const alerts = [];

  for (const wh of companyWarehouses) {
    for (const inv of inventory.filter(i => i.warehouse_id === wh.id)) {
      const product = products.find(p => p.id === inv.product_id);
      if (!product) continue;

      // Apply rules: low stock + recent sales
      if (inv.quantity < product.threshold && inv.recent_sales) {
        alerts.push({
          product_id: product.id,
          product_name: product.name,
          sku: product.sku,
          warehouse_id: wh.id,
          warehouse_name: wh.name,
          current_stock: inv.quantity,
          threshold: product.threshold,
          days_until_stockout: Math.max(1, Math.floor(inv.quantity / 0.4)), // fake calc
          supplier: product.supplier
        });
      }
    }
  }

  res.json({
    alerts,
    total_alerts: alerts.length
  });
});
