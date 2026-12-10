<?php
declare(strict_types=1);
 /*session_start();
ini_set('display_errors', '1');
ini_set('display_startup_errors', '1');
error_reporting(E_ALL); */
require_once __DIR__ . '/../database.php';
require_once __DIR__ . '/../require_login.php';

// Fallback for servers running PHP older than 8.2 (such as the school's digm
// server), where mysqli_execute_query() doesn't exist yet. It does the same
// job with older mysqli functions: prepare the SQL, bind each value to its ?,
// then run it. On PHP 8.2 and newer the real function exists, so this block
// is skipped.
if (!function_exists('mysqli_execute_query')) {
function mysqli_execute_query(mysqli $mysql, string $query, ?array $params = null): mysqli_result|bool {
// Keep the latest statement alive until the next query, so
// mysqli_affected_rows() and mysqli_insert_id() still report its result
// (closing it would reset them).
static $last_statement = null;
 

$statement = mysqli_prepare($mysql, $query);
$last_statement = $statement;
 

if ($params !== null && $params !== []) {
$types = '';
foreach ($params as $value) {
$types .= is_int($value) ? 'i' : (is_float($value) ? 'd' : 's');
}
$values = array_values($params);
mysqli_stmt_bind_param($statement, $types, ...$values);
}
 

mysqli_stmt_execute($statement);
 

// INSERT, UPDATE and DELETE return no rows: report success with true,
// like the real function, without asking for a result.
if (mysqli_stmt_result_metadata($statement) === false) {
return true;
}
 

return mysqli_stmt_get_result($statement);
}
}


/*Asked ai how to fix an error after submitting form saying post value wasn't working after hosting site */
function post_value(string $key): string {
    return isset($_POST[$key]) && is_string($_POST[$key])
        ? trim($_POST[$key])
        : '';
}

/*Require login 
if (!isset($_SESSION['user_id'])) {
  header('Location: ../login.php');
  exit;
}

if (empty($_SESSION['csrf_token'])) {
    $_SESSION['csrf_token'] = bin2hex(random_bytes(32));
}
*/

$result = mysqli_execute_query(
    $conn,'SELECT email FROM users WHERE id = ?',
    [$_SESSION['user_id']]
);
$user = mysqli_fetch_assoc($result);


$error = '';
$deleteError = '';
$message = '';

$categories = mysqli_fetch_all(
    mysqli_query($conn, 'SELECT category_id, category_name FROM categories ORDER BY category_name'),
    MYSQLI_ASSOC
);

if ($_SERVER['REQUEST_METHOD']=== 'POST'){
        $addedTitle = post_value('added-title');
        $addedSubtitle = post_value('added-subtitle');
        $addedDescription = post_value('added-description');
        $addedCategory = post_value('added-category');
        $addedServings = post_value('added-servings');
        $addedPrepTime = post_value('added-prep-time');
       
  
     /*Asked AI for line 38 if I had enough server side validation for the forms
     Answer: your insert acceps whatever is submitted add this to protect submissions */  
switch ($_POST['form']?? '') {
    case "A":
    if ($addedTitle === '') {
    $error = 'Please enter a title.';
} 
    elseif (!ctype_digit($addedCategory) || (int)$addedCategory < 1) {
    $error = 'Please choose a valid category.';
} 
    elseif (!ctype_digit($addedServings) || (int)$addedServings < 1) {
    $error = 'Servings must be a positive number.';
} 
    elseif (!ctype_digit($addedPrepTime)) {
    $error = 'Prep time must be a nonnegative number.';
}

 if($error === ''){
    try{
    mysqli_execute_query($conn, 'INSERT INTO recipes 
      (title, subtitle, description, category_id, servings, prep_time,)
    VALUES (?, ?, ?, ?, ?,?)',
   [$addedTitle, $addedSubtitle, $addedDescription, $addedCategory,$addedServings,$addedPrepTime
    ]);
 header('Location: admin.php?added=1');
        exit;
    } catch (mysqli_sql_exception $e) {
        error_log($e->getMessage());
        $error = 'Could not save the recipe. Please try again.';
    }
}
break;

    
/* AI use: Asked AI why my insert wasn't working. It said the query had no values list and the
   table name was wrong (recipes, not cookbook). I also learned $e->getMessage() needs error_log()
   to actually save the error. */
    case "B":
        $deleteId = post_value('delete-id');
        
        if (!ctype_digit($deleteId) || (int)$deleteId < 1) {
        $deleteError = 'Invalid recipe ID.';
    }
        try {
            mysqli_execute_query(
                $conn,
                'DELETE FROM recipes WHERE id = ?',
                [(int) $deleteId]
            );
        }
        catch (mysqli_sql_exception $e) {
            error_log($e->getMessage());    
            $deleteError = 'There was an error with your deletion.';
            
        }
    }


}

      
$sql = 'SELECT r.id, r.title, r.subtitle, r.description, r.servings, r.prep_time, r.image, c.category_name
        FROM recipes r
        JOIN categories c ON c.category_id = r.category_id
        ORDER BY r.title';
$recipes = mysqli_fetch_all(mysqli_query($conn, $sql), MYSQLI_ASSOC);

?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Cookbook</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Poppins:ital,wght@0,100;0,200;0,300;0,400;0,500;0,600;0,700;0,800;0,900;1,100;1,200;1,300;1,400;1,500;1,600;1,700;1,800;1,900&display=swap" rel="stylesheet"> 
    <link rel="stylesheet" href="../styles/style.css">
</head>
<body>
<header>
       <header class="site-header">
    <div class="header-top">    
        <a class="site-logo" href="index.php">
    <img class="logo-img" src="../styles/images/logo.svg" alt="Keira's Cookbook logo with two spoons and a hat as an apostrophe">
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
        <a href="logout.php">Log out</a>
</nav>
</div>
        </div>
</header>
<main>
<h2>Admin: Add a Recipe </h2>
<!--AI use: Asked AI to explain how to show error messages. The if checks whether $error or
   $deleteError has text (an empty string counts as false), and only then prints the message in a
   <p class="error">. e() escapes the message with htmlspecialchars before it is displayed. */ ?> !-->
<?php if ($error): ?>
    <p class="error"><?= e($error) ?></p>
<?php endif; ?>
<?php if ($deleteError): ?>
    <p class="error"><?= e($deleteError) ?></p>
<?php endif; ?>
<form method="POST">
    <input type="hidden" name="form" value="A">

 <label for="added-title">Title</label>
    <input type="text" id="added-title" name="added-title" required>

    <label for="added-subtitle">Subtitle</label>
    <input type="text" id="added-subtitle" name="added-subtitle">

    <label for="added-description">Description</label>
    <textarea id="added-description" name="added-description" rows="4"></textarea>

<!--Asked ai to help me debug positive number servings error it told me i forgot to add it along with prep time !-->
<label for="added-servings">Servings</label>
<input
    type="number"
    id="added-servings"
    name="added-servings"
    min="1"
    required>
<label for="added-prep-time">Prep time</label>
<input
    type="number"
    id="added-prep-time"
    name="added-prep-time"
    min="0"
    required>



    <label for="added-category">Category</label>
    <select id="added-category" name="added-category" required>

        <option value="">Choose...</option>
        <!-- AI use: Asked what the category foreach does. It makes an option for every category in my
   database, so I don't type them by hand. I learned the value is the id that gets saved, and 'selected'
   keeps the choice after a validation error.!-->
        <?php foreach ($categories as $cat): ?>
            <option value="<?= e((string)$cat['category_id']) ?>">
                <?= e($cat['category_name']) ?>
            </option>
        <?php endforeach; ?>
    </select>

    <button type="submit">Add Recipe</button>
</form>
    <form action="upload.php" method="post"
  enctype="multipart/form-data">
  <input type="file" name="photo">
  <button type="submit">Upload</button>
</form>
</header>

<main>

    <main class="page-layout">

    <section class="recipe-content">

    </section>


<h2>All Recipes</h2>
<!-- AI use: ChatGPT helped troubleshoot the recipe card foreach loop
// and explained how to structure one card for each recipe.!-->
<section class="recipe-grid">
<?php foreach ($recipes as $recipe): ?>
    <article class="recipe-card">

<?php if (!empty($recipe['image'])): ?>
        <img class="recipe-image"
     src="../<?=e($recipe['image']) ?>"
     alt="<?= e($recipe['title']) ?>">
<?php endif; ?>

<form method="POST">
    <input type="hidden" name="form" value="B">
    <input type="hidden" name="delete-id"
           value="<?= e((string)$recipe['id']) ?>">
    <button type="submit">Delete Recipe</button>
</form>


<!-- AI use: ChatGPT helped troubleshoot the e() escaping function
// so it could safely display database values. !-->
        

        <!--AI USE PHOTO INLINE: Asked what to do when I don't want the blue question mark there, 
        Ai said: Wrap the image class section in a if empty so I can get the function and ignore it if theres nothing !-->
        
<!-- Recipe info to put smaller information in it !-->
 <div class="recipe-info"> 
    <!--Edit Recipe!-->
    <div class="recipe-actions">
<a class="edit-button" href="./edit.php?id=<?= e((string)$recipe['id']) ?>">
   Edit
</a>
</div>
   <p class="category">
    <?= e($recipe['category_name']) ?></p> 
 <h3><?= e($recipe['title']) ?> </h3>  
 <p class="subtitle"><?= e($recipe['subtitle']) ?></p>     
  <p class= "description"><?= e($recipe['description']) ?></p>
           
     <div class="recipe-details">
        <span>
           Serves <?= e($recipe['servings']) ?> 
        </span>
     <a class="recipe-button"
                   href="../recipe.php?id=<?= e((string)$recipe['id']) ?>">
                    View Recipe
                </a>
            </div>  
        </div>
       <!--Ai: How do i add the images as files:
       Tips: Make sure image varcar length is 255 and allows null!-->




              <!-- AI use: Asked ai where i was getting a parse error on line 70:
               Answer: you forgot the php end for each which is needed to close the loop.
               Other things that ai noticed: By doing the same php to list out the actual cards you are duplicating your php, consider deleting 
               the one above that doesn't print as cards. !-->
        </article>
    <?php endforeach; ?>
    </section>
      
</section>
    <h2>Welcome!</h2>

    <p>You are logged in as <?= e($user['email']) ?>.</p>

    <a href="logout.php">Log Out</a>
</main>
<footer>
    <h2>Credits</h2>
    <h3>Attributions</h3>
    <p>Pencil Icon: Pen by novani from <a href="https://thenounproject.com/browse/icons/term/pen/" target="_blank" title="Pen Icons">Noun Project</a> (CC BY 3.0) </p>
</body>
</html>