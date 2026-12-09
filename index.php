<?php 
declare(strict_types=1);
ini_set('display_errors', '1');
ini_set('display_startup_errors', '1');
error_reporting(E_ALL);

//require config so i dont have to reload it//
//require 'config.php';
require __DIR__ . '/config.php';


//Asked Ai how why Im getting this error: Fatal error: Uncaught Error: Call to undefined function escape_html() in /Applications/MAMP/htdocs/uxid241-kav77/index.php:53 Stack trace: #0 {main} thrown in /Applications/MAMP/htdocs/uxid241-kav77/index.php on line 53

$sql = 'SELECT r.id, r.title, r.description, r.servings,r.subtitle, r.prep_time, r.image, c.category_name
        FROM recipes r
         JOIN categories c ON c.category_id = r.category_id';


$categories = mysqli_fetch_all(
    mysqli_query($conn, 'SELECT category_id, category_name FROM categories ORDER BY category_name'),
    MYSQLI_ASSOC
);
$category = $_GET['category'] ?? '';
if (ctype_digit($category)) {
    $sql .= ' WHERE r.category_id = ' . (int)$category;
}

$sql .= ' ORDER BY r.title ASC, c.category_name ASC';
$recipes = mysqli_fetch_all(mysqli_query($conn, $sql), MYSQLI_ASSOC);
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>UXID-241-kav77 Cookbook</title>
<link rel="stylesheet" href="styles/style.css">
</head>
<body>
    <header class="site-header">
    <div class="header-top">    
    <h1> Keira Vaughan's Cookbook</h1>
<!-- Asked Ai why it was saying hello world twice, i pasted in my echo statement in the beginning of the php, and then i also put in the one in my html. 
 The answer I got was that both work but I will be able to have more control over the output, and other adjustments if I use the echo statement in the html. 
 So I decided to remove the echo "hello world!" after declaring the strict types. -->
<div class="login-card">
    <nav class="account-nav">
        <a href="login.php">Log In</a>
        <a href="register.php">Register</a>
    </nav>
</div>
</div>

<form action="search.php" method="GET">
    <label for="search_recipe">Search for a Recipe here:</label>

    <input type="text" id="search_recipe" name="search_recipe">
    <button type="submit">Search Recipes</button>
</form>
<form method="GET">
    <label for="sort">Sort by</label>
    <select id="sort" name="category" onchange="this.form.submit()">
      select name="category">
        <option value="">All categories</option>
        <?php foreach ($categories as $cat): ?>
            <option value="<?= e((string)$cat['category_id']) ?>"
                <?= $category === (string)$cat['category_id'] ? 'selected' : '' ?>>
                <?= e($cat['category_name']) ?>
            </option>
        <?php endforeach; ?>
    </select>
    <button type="submit">Filter</button>
</form>  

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

 <h3><?= e($recipe['title']) ?> </h3>   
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

