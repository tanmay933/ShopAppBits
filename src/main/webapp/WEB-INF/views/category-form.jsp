<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>ShopApp - Category Form</title>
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
        input, textarea { width: 100%; padding: 10px 14px; border: 1px solid #ddd; border-radius: 6px; font-size: 14px; margin-bottom: 18px; font-family: inherit; }
        input:focus, textarea:focus { outline: none; border-color: #e94560; }
        textarea { resize: vertical; height: 90px; }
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
        <h2>${category.id == null ? 'Add New Category' : 'Edit Category'}</h2>
        <form method="post" action="${category.id == null ? '/categories/add' : '/categories/edit/'.concat(category.id)}">
            <label>Category Name</label>
            <input type="text" name="name" value="${category.name}" required />

            <label>Description</label>
            <textarea name="description">${category.description}</textarea>

            <button type="submit" class="btn">${category.id == null ? 'Add Category' : 'Update Category'}</button>
        </form>
        <a href="/categories" class="back">← Back to Categories</a>
    </div>
</div>
</body>
</html>
