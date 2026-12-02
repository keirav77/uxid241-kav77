<?php
declare(strict_types=1);

require_once 'config.php';



$search_recipe = $_GET['search_recipe'] ?? '';
$search_recipe = is_string($search_recipe) ? trim($search_recipe): '';    
$recipes = [];


if ($search_recipe !== '') {

$sql = "SELECT recipes.*, categories.category_name
FROM recipes
LEFT JOIN categories
  ON recipes.category_id = categories.category_id
  WHERE recipes.title LIKE ? 
  OR recipes.description LIKE ?";
   
  $stmt = mysqli_prepare($conn, $sql);

  $search_term = '%' . $search_recipe . '%';

mysqli_stmt_bind_param(
        $stmt,
        "ss",
        $search_term,
        $search_term
    );
  
  mysqli_stmt_execute($stmt);

    
$result = mysqli_stmt_get_result($stmt);
$recipes = mysqli_fetch_all($result, MYSQLI_ASSOC);
 
mysqli_free_result($result);
    mysqli_stmt_close($stmt);
}
?>
<!--Prepared statement
 //Asked Chatgpt: Why are all my recipe results showing up? Here is my Prepared Statement. ($sql = 'SELECT * FROM recipes';
//$result = mysqli_query($conn, $sql); $recipes = mysqli_fetch_all($result, MYSQLI_ASSOC); 
//AI Answer: You have an all list query use. ---
!-->
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>UXID-241-kav77 Cookbook</title>
    <link rel= "stylesheet" href="styles/style.css"> 
</head>
<body>
    <header class="site-header">
        <a href="index.php" class="site-logo"> Cookbook  </a>
        <nav>
</header>
<nav class="home">
        <a href="index.php">Home</a>
    </nav>
<h2> Search Results </h2>

<?php if ($search_recipe !== ''): ?>
  <p> you searched for: <?= e($search_recipe)?> </p>
<?php endif; ?>
<?php if ($search_recipe === ''): ?>
        <p>Enter a search term above.</p>
    <?php else: ?>
        <h2>Results for "<?= e($search_recipe) ?>"</h2>

        <?php if (!$recipes): ?>
            <p>No recipes found.</p>
        <?php endif; ?>

<section class="recipe-grid">
    <?php foreach ($recipes as $recipe): ?>
<article class="recipe-card">
    <?php if (!empty($recipe['image'])): ?>
    <img class="recipe-image"src="./<?= e($recipe['image']) ?>"alt="<?= e($recipe['title']) ?>">
    <?php endif; ?>

    <div class="recipe-info">
    <p class="category"><?= e((string)$recipe['category_name']) ?></p>
    <h3><?= e($recipe['title']) ?></h3>
    <p class="subtitle"><?= e((string)$recipe['subtitle']) ?></p>
      <p class="description"><?= e((string)$recipe['description']) ?></p>

    <div class="recipe-details">
    <span>Serves <?= e((string)$recipe['servings']) ?></span>
      <a class="recipe-button" href="recipe.php?id=<?= e((string)$recipe['id']) ?>">View Recipe</a>
      </div>
       </div>
   </article>
  <?php endforeach; ?>
</section>
   <?php endif; ?>
</main>
</body>
</html>

<!-- Ai prompt: When I type in chicken and hit submit it says "Please enter a recipe to search for." but I did enter chicken. Why is it saying that? -->