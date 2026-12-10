<?php
declare(strict_types=1);

require_once __DIR__ . '/../database.php';
require_once __DIR__ . '/../require_login.php';

$folder = __DIR__ . '/../form-uploads';
$recipe_id = (int) ($_GET['id'] ?? $_POST['recipe_id'] ?? 0);

$message = '';
$errors = [];

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    try {
        if ($recipe_id < 1) {
            throw new RuntimeException('Invalid recipe ID.');
        }

        $result = mysqli_execute_query(
            $conn,
            'SELECT id FROM recipes WHERE id = ?',
            [$recipe_id]
        );

        if (!mysqli_fetch_assoc($result)) {
            throw new RuntimeException('Recipe not found.');
        }

        if (!isset($_FILES['photo']) ||
            $_FILES['photo']['error'] !== UPLOAD_ERR_OK) {
            throw new RuntimeException('Please select an image.');
        }

        $file = $_FILES['photo'];

        if ($file['size'] > 2 * 1024 * 1024) {
            throw new RuntimeException('Image must be under 2MB.');
        }

        $finfo = new finfo(FILEINFO_MIME_TYPE);
        $mime = $finfo->file($file['tmp_name']);

        $allowed = [
            'image/jpeg' => 'jpg',
            'image/png' => 'png',
            'image/webp' => 'webp'
        ];

        if (!isset($allowed[$mime])) {
            throw new RuntimeException('Only JPG, PNG, and WebP images are allowed.');
        }

        if (!is_dir($folder)) {
            mkdir($folder, 0755, true);
        }

        $saved = bin2hex(random_bytes(16)) . '.' . $allowed[$mime];

        if (!move_uploaded_file($file['tmp_name'], $folder . '/' . $saved)) {
            throw new RuntimeException('Could not save image.');
        }

        $image_path = 'form-uploads/' . $saved;

        mysqli_execute_query(
            $conn,
            'UPDATE recipes SET image = ? WHERE id = ?',
            [$image_path, $recipe_id]
        );

        $message = 'Image uploaded successfully!';

    } catch (RuntimeException $e) {
        $errors[] = $e->getMessage();
    } catch (mysqli_sql_exception $e) {
        error_log($e->getMessage());
        $errors[] = 'Database error while uploading image.';
    }
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Poppins:ital,wght@0,100;0,200;0,300;0,400;0,500;0,600;0,700;0,800;0,900;1,100;1,200;1,300;1,400;1,500;1,600;1,700;1,800;1,900&display=swap" rel="stylesheet"> 
     <link rel="stylesheet" href="../styles/style.css">
    <title>Upload File form</title>
</head>
<body>
    <?php if ($message !== ''): ?>
     <p> <?= htmlspecialchars($message) ?> </p>
     <?php endif; ?>   
    <form action="upload.php" method="post"
  enctype="multipart/form-data">
  <input type="file" name="photo">
  <button type="submit">Upload</button>
</form>
<button class="back">
    <a href="index.php">Back</button>
</body>
</html>
<html>
