<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>ShopApp - Products</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Segoe UI', sans-serif; background: #f0f2f5; color: #333; }
        nav { background: #1a1a2e; padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; }
        nav h1 { color: #e94560; font-size: 22px; }
        nav a { color: #ccc; text-decoration: none; margin-left: 20px; font-size: 14px; }
        nav a:hover { color: white; }
        .container { max-width: 1100px; margin: 30px auto; padding: 0 20px; }
        .top-bar { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }
        .top-bar h2 { font-size: 20px; }
        .btn { background: #e94560; color: white; padding: 9px 18px; border-radius: 6px; text-decoration: none; font-size: 14px; }
        .btn:hover { background: #c73652; }
        .alert { padding: 12px 16px; border-radius: 6px; margin-bottom: 20px; font-size: 14px; }
        .alert-success { background: #d4edda; color: #155724; }
        .alert-error { background: #f8d7da; color: #721c24; }
        table { width: 100%; border-collapse: collapse; background: white; border-radius: 10px; overflow: hidden; box-shadow: 0 2px 8px rgba(0,0,0,0.08); }
        th { background: #1a1a2e; color: white; padding: 14px 16px; text-align: left; font-size: 13px; }
        td { padding: 13px 16px; border-bottom: 1px solid #eee; font-size: 14px; }
        tr:last-child td { border-bottom: none; }
        tr:hover td { background: #fafafa; }
        .edit-link { color: #e94560; text-decoration: none; font-weight: 500; }
        .section-title { margin: 35px 0 15px; font-size: 17px; color: #1a1a2e; font-weight: 600; }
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
    <c:if test="${not empty success}">
        <div class="alert alert-success">${success}</div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="alert alert-error">${error}</div>
    </c:if>

    <div class="top-bar">
        <h2>All Products</h2>
        <a href="/products/add" class="btn">+ Add Product</a>
    </div>

    <table>
        <tr>
            <th>ID</th><th>Name</th><th>Price (₹)</th><th>Stock</th><th>Category</th><th>Action</th>
        </tr>
        <c:forEach var="p" items="${products}">
            <tr>
                <td>${p.id}</td>
                <td>${p.name}</td>
                <td>${p.price}</td>
                <td>${p.stock}</td>
                <td>${p.category.name}</td>
                <td><a href="/products/edit/${p.id}" class="edit-link">Edit</a></td>
            </tr>
        </c:forEach>
    </table>

    <div class="section-title">Product-Category Summary (Inner Join)</div>
    <table>
        <tr>
            <th>Product</th><th>Price (₹)</th><th>Stock</th><th>Category</th>
        </tr>
        <c:forEach var="item" items="${joined}">
            <tr>
                <td>${item.productName}</td>
                <td>${item.price}</td>
                <td>${item.stock}</td>
                <td>${item.categoryName}</td>
            </tr>
        </c:forEach>
    </table>
</div>
</body>
</html>
