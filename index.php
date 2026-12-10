<?php 
declare(strict_types=1);
ini_set('display_errors', '1');
ini_set('display_startup_errors', '1');
error_reporting(E_ALL);

//require config so i dont have to reload it//
//require 'config.php';
require __DIR__ . '/config.php';


//Asked Ai how why Im getting this error: Fatal error: Uncaught Error: Call to undefined function escape_html() in /Applications/MAMP/htdocs/uxid241-kav77/index.php:53 Stack trace: #0 {main} thrown in /Applications/MAMP/htdocs/uxid241-kav77/index.php on line 53
$categories = mysqli_fetch_all(
    mysqli_query($conn, 'SELECT category_id, category_name FROM categories ORDER BY category_name'),
    MYSQLI_ASSOC
);
// AI: prompt "rewrite my category filter without ctype_digit and without building the SQL as a string" - Claude, 2026-12-10. Used (int) to turn the URL value into a number and a ? placeholder with a $params array, then ran
// the query with mysqli_execute_query. I changed the variable names to match
// the rest of my page.
$category = (int) ($_GET['category'] ?? 0);
$sql = 'SELECT r.id, r.title, r.description, r.servings,r.subtitle, r.prep_time, r.image, c.category_name
        FROM recipes r
         JOIN categories c ON c.category_id = r.category_id';
         $params=[];

if ($category > 0) {
    $sql .= ' WHERE r.category_id = ?';
    $params[] = $category;
}
//Ascending title name//
$sql .= ' ORDER BY r.title ASC, c.category_name ASC';
$recipes = mysqli_fetch_all(mysqli_execute_query($conn, $sql, $params), MYSQLI_ASSOC);
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>UXID-241-kav77 Cookbook</title>
<link rel="stylesheet" href="styles/style.css">

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Poppins:ital,wght@0,100;0,200;0,300;0,400;0,500;0,600;0,700;0,800;0,900;1,100;1,200;1,300;1,400;1,500;1,600;1,700;1,800;1,900&display=swap" rel="stylesheet"> 
</head>
<body>
    <header class="site-header">
    <div class="header-top">    
        <a class="site-logo" href="index.php">
    <img class="logo-img" src="styles/images/logo.svg" alt="Keira's Cookbook logo with two spoons and a hat as an apostrophe">
</a>
    <h1> Keira Vaughan's Cookbook</h1>
<!-- Asked Ai why it was saying hello world twice, i pasted in my echo statement in the beginning of the php, and then i also put in the one in my html. 
 The answer I got was that both work but I will be able to have more control over the output, and other adjustments if I use the echo statement in the html. 
 So I decided to remove the echo "hello world!" after declaring the strict types. -->
 <div class="toolbar">
    
    <form class="search-form" method="get" action="index.php">
        <label for="q">Search recipes</label>
        <input type="text" id="q" name="q" placeholder="Try chicken, pasta, salad">
        <button type="submit">Search</button>
    </form>

    <form class="filter-form" method="get" action="index.php">
        <label for="category">Category</label>
        <select id="category" name="category">
          <option value="">All categories</option>
        <?php foreach ($categories as $cat): ?>-/
            <option value="<?= e((string)$cat['category_id']) ?>"
                <?= $category === (string)$cat['category_id'] ? 'selected' : '' ?>>
                <?= e($cat['category_name']) ?>
            </option>
        <?php endforeach; ?>
        </select>
        <button type="submit">Filter</button>
    </form>
    <div class="login-card">
    <nav class="account-nav">
        <a href="login.php">Log In</a>
        <a href="register.php">Register</a>
    </nav>
</div>
        </div>
</header>
<main>
    <main class="page-layout">

    <section class="recipe-content">
<h2>Recipes</h2>
 <section class="recipe-grid">
    
<!-- AI use: ChatGPT helped troubleshoot the recipe card foreach loop
// and explained how to structure one card for each recipe.!-->
    <?php foreach ($recipes as $recipe): ?>
    <article class="recipe-card">

<!-- AI use: ChatGPT helped troubleshoot the e() escaping function
// so it could safely display database values. !-->
<?php if (!empty($recipe['image'])): ?>
        <img class="recipe-image"
     src="./<?=e($recipe['image']) ?>"
     alt="<?= e($recipe['title']) ?>">

<?php endif; ?>
    <div class="recipe-info"> 
   <p class="category">
    <?= e($recipe['category_name']) ?></p> 

 <h3 class="title"><?= e($recipe['title']) ?> </h3>   
    <p class="subtitle"><?= e($recipe['subtitle']) ?></p>    
    <p class= "description"><?= e($recipe['description']) ?></p>
           
     <div class="recipe-details">
        <span>Serves <?= e($recipe['servings']) ?> </span>
     <a class="recipe-button" href="recipe.php?id=<?= e((string)$recipe['id']) ?>">View Recipe</a>
            </div>  
        </div>
     </article>
    <?php endforeach; ?>
</section>
      
</main>
<footer> 
    
</footer>
</body>
</html>

