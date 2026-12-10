<?php
declare(strict_types=1);

require __DIR__ . '/config.php';

$id = $_GET['id'] ?? '';

/*if (!is_string($id) || !ctype_digit($id)) {
    exit('Invalid recipe.');
}*/
/*I replaced the code above with filter_validate_int because it checks the number as a interger instead of checking each character within a string.
I had help with AI in this section because I did not understand what ctype_digit was doing */
$id = filter_input(INPUT_GET, 'id', FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]);
if ($id === null || $id === false) {
    exit('Invalid recipe.');
}

$sql = 'SELECT 
            r.id,
            r.title,
            r.description,
            r.servings,
            r.prep_time,
            r.image,
            r.ingredients_image,
            c.category_name
        FROM recipes r
        LEFT JOIN categories c
            ON c.category_id = r.category_id
        WHERE r.id = ?';

$stmt = mysqli_prepare($conn, $sql);

mysqli_stmt_bind_param($stmt, 'i', $id);

mysqli_stmt_execute($stmt);

$result = mysqli_stmt_get_result($stmt);

$recipe = mysqli_fetch_assoc($result);

if (!$recipe) {
    exit('Recipe not found.');
}
$ingredients_sql = 'SELECT full_ingredient, unit,name, quantity 
FROM ingredients 
WHERE recipe_id =?';


$ingredients_stmt = mysqli_prepare($conn, $ingredients_sql);
mysqli_stmt_bind_param($ingredients_stmt, 'i', $id);
mysqli_stmt_execute($ingredients_stmt);
$ingredients_result = mysqli_stmt_get_result($ingredients_stmt);
$ingredients = mysqli_fetch_all($ingredients_result, MYSQLI_ASSOC);


/*Steps section */
$steps_sql = 'SELECT step_number, step_title, instructions, image

              FROM recipe_steps
              WHERE recipe_id = ?
              ORDER BY step_number';
/*prepares my query, so MYSQL knows what to retrieve */
$steps_stmt = mysqli_prepare($conn, $steps_sql);

mysqli_stmt_bind_param($steps_stmt, 'i', $id);

mysqli_stmt_execute($steps_stmt);

$steps_result = mysqli_stmt_get_result($steps_stmt);

$steps = mysqli_fetch_all($steps_result, MYSQLI_ASSOC);
?>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title><?= e($recipe['title']) ?></title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Poppins:ital,wght@0,100;0,200;0,300;0,400;0,500;0,600;0,700;0,800;0,900;1,100;1,200;1,300;1,400;1,500;1,600;1,700;1,800;1,900&display=swap" rel="stylesheet"> 
    <link rel="stylesheet" href="styles/style.css">
</head>

<body>

    <main>
        <button class="back-home">
        <a href="index.php">← Back to all recipes</a>
</button>
        <h1><?= e($recipe['title']) ?></h1>
  
        <!-- INDIVIDUAL RECIPE MAIN IMAGE -->
        <?php if (!empty($recipe['image'])) : ?>
        <img class="main-img"
            src="<?= e($recipe['image']); ?>"
            alt="<?= e($recipe['title']); ?>">
        <?php endif; ?>
       
        <p>Category: <?= e($recipe['category_name']) ?> </p>

        <h3>
            <?= e($recipe['description']) ?>
</h3>

        <p>
            Serves <?= e((string)$recipe['servings']) ?>
        </p>

        <p>
            Prep Time: <?= e($recipe['prep_time']) ?> min
        </p>
    <section class="ingredients-section">
        <h2>Ingredients</h2>
        <?php if (!empty($recipe['ingredients_image'])): ?>
            <div class="ingredients-photo">
                <img class="ingredients-image"
                src="<?= e($recipe['ingredients_image']) ?>"
                alt=" A photo of all the ingredients as a group for <?= e($recipe['title'])?>">
            </div>
                <?php endif; ?>
            <ul class= "ingredients-list">
                <?php foreach ($ingredients as $ingredient): ?>
                <li>
                    <?php echo htmlspecialchars($ingredient['full_ingredient']); ?> 
                </li>
                <?php endforeach; ?>
         </ul>
    </section>

        <!--Used ol because i wanted it to be an ordered list and not a bulleted list like ul!--> 
        <ol class="recipe-steps">
    <?php foreach ($steps as $step): ?>
        <li>
            <h2><?php echo htmlspecialchars($step['step_title']); ?></h2>
            <?= e($step['instructions']) ?>
            <?php if (!empty($step['image'])): ?>
                <img class="step-image"
                     src="<?= e($step['image']) ?>"
                     alt="Step <?= e((string)$step['step_number']) ?>">
                      <?php endif; ?>
        </li>
    <?php endforeach; ?>
    </ol>
  

    </main>
</body>
</html>