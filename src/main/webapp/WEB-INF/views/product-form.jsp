<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>ShopApp - Product Form</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Segoe UI', sans-serif; background: #f0f2f5; color: #333; }
        nav { background: #1a1a2e; padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; }
        nav h1 { color: #e94560; font-size: 22px; }
        nav a { color: #ccc; text-decoration: none; margin-left: 20px; font-size: 14px; }
        nav a:hover { color: white; }
        .container { max-width: 520px; margin: 40px auto; padding: 0 20px; }
        .card { background: white; border-radius: 10px; padding: 30px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); }
        h2 { margin-bottom: 24px; font-size: 20px; color: #1a1a2e; }
        label { display: block; margin-bottom: 6px; font-size: 13px; font-weight: 600; color: #555; }
        input, select { width: 100%; padding: 10px 14px; border: 1px solid #ddd; border-radius: 6px; font-size: 14px; margin-bottom: 18px; }
        input:focus, select:focus { outline: none; border-color: #e94560; }
        .btn { background: #e94560; color: white; padding: 11px 20px; border: none; border-radius: 6px; font-size: 14px; cursor: pointer; width: 100%; }
        .btn:hover { background: #c73652; }
        .back { display: inline-block; margin-top: 14px; color: #e94560; text-decoration: none; font-size: 13px; }
    </style>
</head>
<body>
<nav>
    <h1>ShopApp</h1>
    <div>
        <a href="/products">Products</a>
        <a href="/categories">Categories</a>
    </div>
</nav>
<div class="container">
    <div class="card">
        <h2>${product.id == null ? 'Add New Product' : 'Edit Product'}</h2>
        <form method="post" action="${product.id == null ? '/products/add' : '/products/edit/'.concat(product.id)}">
            <label>Product Name</label>
            <input type="text" name="name" value="${product.name}" required />

            <label>Price (₹)</label>
            <input type="number" step="0.01" name="price" value="${product.price}" required />

            <label>Stock Quantity</label>
            <input type="number" name="stock" value="${product.stock}" required />

            <label>Category</label>
            <select name="categoryId" required>
                <option value="">-- Select Category --</option>
                <c:forEach var="cat" items="${categories}">
                    <option value="${cat.id}"
                        ${product.category != null && product.category.id == cat.id ? 'selected' : ''}>
                        ${cat.name}
                    </option>
                </c:forEach>
            </select>

            <button type="submit" class="btn">${product.id == null ? 'Add Product' : 'Update Product'}</button>
        </form>
        <a href="/products" class="back">← Back to Products</a>
    </div>
</div>
</body>
</html>
