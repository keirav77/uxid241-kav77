-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:8889
-- Generation Time: Nov 28, 2026 at 10:05 PM
-- Server version: 8.0.44
-- PHP Version: 8.3.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

--
-- Database: `cookbook`
--

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `category_id` int NOT NULL,
  `category_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`category_id`, `category_name`) VALUES
(1, 'Chicken'),
(2, 'Beef'),
(3, 'Vegetarian'),
(4, 'Fish & Seafood'),
(5, 'Pork');

-- --------------------------------------------------------

--
-- Table structure for table `ingredients`
--

CREATE TABLE `ingredients` (
  `ingredient_id` int NOT NULL,
  `recipe_id` int NOT NULL,
  `unit` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `full_ingredient` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `quantity` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ingredients`
--

INSERT INTO `ingredients` (`ingredient_id`, `recipe_id`, `unit`, `name`, `full_ingredient`, `quantity`) VALUES
(1, 1, 'cup', 'Jasmine Rice', '¾ cup Jasmine Rice', '¾'),
(2, 1, 'lbs', 'Carrots', '¾ lb Carrots', '¾'),
(3, 1, 'cloves', 'Garlic', '2 cloves of Garlic', '2'),
(4, 1, 'bunch', 'Kale', '1 bunch Kale', '1'),
(5, 1, NULL, 'Lime', '1 Lime', '1'),
(6, 1, NULL, 'Orange', '1 Orange', '1'),
(7, 1, 'Tbsps', 'Butter', '2 Tbsps Butter', '2'),
(8, 1, NULL, 'Boneless, Skinless Chicken Breasts', '4 Boneless, Skinless Chicken Breasts', '4'),
(9, 1, 'Tbsp', 'Ancho Chile Paste', '1 Tbsp Ancho Chile Paste', '1'),
(10, 1, 'Tbsps', 'Crème Fraîche', '2 Tbsps Crème Fraîche', '2'),
(11, 1, 'Tbsps', 'Golden Raisins', '3 Tbsps Golden Raisins', '3'),
(12, 2, NULL, 'Beef Medallions', '2 Beef Medallions', '2'),
(13, 2, 'cloves', 'Garlic', '2 cloves Garlic', '2'),
(14, 2, NULL, 'Shallot', '1 Shallot', '1'),
(15, 2, 'bunch', 'Kale', '1 bunch Kale', '1'),
(16, 2, 'Tbsps', 'Butter', '2 Tbsps Butter', '2'),
(17, 2, 'Tbsp', 'Dijon Mustard', '1 Tbsp Dijon Mustard', '1'),
(18, 2, 'Tbsps', 'Verjus Blanc', '2 Tbsps Verjus Blanc', '2'),
(19, 2, 'oz', 'Cremini Mushrooms', '4 oz Cremini Mushrooms', '4'),
(20, 2, 'lb', 'Yukon Gold Potatoes', '¾ lb Yukon Gold Potatoes', '¾'),
(21, 3, 'oz', 'Asiago Cheese', '2 oz Asiago Cheese', '2'),
(22, 3, 'piece', 'Focaccia Bread', '1 Piece Focaccia Bread', '1'),
(23, 3, NULL, '8-Ounce Can Tomato Sauce', '1 8-Ounce Can Tomato Sauce', '1'),
(24, 3, 'lb', 'Fresh Mozzarella Cheese', '½ lb Fresh Mozzarella Cheese', '½'),
(25, 3, NULL, 'Clementines', '2 Clementines', '2'),
(26, 3, 'cloves', 'Garlic', '2 cloves Garlic', '2'),
(27, 3, NULL, 'Romaine Lettuce Hearts', '2 Romaine Lettuce Hearts', '2'),
(28, 3, 'lb', 'Broccoli', '1 lb Broccoli', '1'),
(29, 3, 'oz', 'Golden Or Red Sweet Piquante Peppers', '1 oz Golden Or Red Sweet Piquante Peppers', '1'),
(30, 3, 'Tbsps', 'Crème Fraîche', '2 Tbsps Crème Fraîche', '2'),
(31, 3, 'Tbsp', 'Dijon Mustard', '1 Tbsp Dijon Mustard', '1'),
(32, 3, 'cup', 'Basil & Cashew Pesto (Contains Pine Nuts)', '½ cup Basil & Cashew Pesto (Contains Pine Nuts)', '½'),
(33, 3, 'cup', 'Shaved Parmesan Cheese', '⅓ cup Shaved Parmesan Cheese', '⅓'),
(34, 3, 'Tbsp', 'Italian Seasoning (Whole Dried Basil, Sage, Oregano, Savory, Rosemary, Thyme, & Marjoram)', '1 Tbsp Italian Seasoning (Whole Dried Basil, Sage, Oregano, Savory, Rosemary, Thyme, & Marjoram)', '1'),
(35, 4, 'Tbsps', 'Mayonnaise', '2 Tbsps Mayonnaise', '2'),
(36, 4, 'lbs', 'Pizza Dough', '1½ lbs Pizza Dough', '1½'),
(37, 4, 'cloves', 'Garlic', '3 cloves Garlic', '3'),
(38, 4, NULL, 'Romaine Lettuce Heart', '1 Romaine Lettuce Heart', '1'),
(39, 4, 'lb', 'Broccoli', '1 lb Broccoli', '1'),
(40, 4, 'cup', 'Part-Skim Ricotta Cheese', '1 cup Part-Skim Ricotta Cheese', '1'),
(41, 4, NULL, '8-Ounce Can Tomato Sauce', '1 8-Ounce Can Tomato Sauce', '1'),
(42, 4, 'lb', 'Fresh Mozzarella Cheese', '½ lb Fresh Mozzarella Cheese', '½'),
(43, 4, 'cup', 'Grated Parmesan Cheese', '¼ cup Grated Parmesan Cheese', '¼'),
(44, 4, 'oz', 'Black Cerignola Olives', '2 oz Black Cerignola Olives', '2'),
(45, 4, 'Tbsp', 'Italian Seasoning (Whole Dried Basil, Sage, Oregano, Savory, Rosemary, Thyme, & Marjoram)', '1 Tbsp Italian Seasoning (Whole Dried Basil, Sage, Oregano, Savory, Rosemary, Thyme, & Marjoram)', '1'),
(46, 4, NULL, 'Lemon', '1 Lemon', '1'),
(47, 5, 'oz', 'Bucatini Pasta', '6 oz Bucatini Pasta', '6'),
(48, 5, 'lb', 'Broccoli', '½ lb Broccoli', '½'),
(49, 5, 'cloves', 'Garlic', '2 cloves Garlic', '2'),
(50, 5, 'cup', 'Heavy Cream', '¼ cup Heavy Cream', '¼'),
(51, 5, 'Tbsps', 'Verjus Blanc', '2 Tbsps Verjus Blanc', '2'),
(52, 5, 'Tbsps', 'Crème Fraîche', '2 Tbsps Crème Fraîche', '2'),
(53, 5, 'tsp', 'Crushed Red Pepper Flakes', '¼ tsp Crushed Red Pepper Flakes', '¼'),
(54, 5, 'Tbsps', 'All-Purpose Flour', '3 Tbsps All-Purpose Flour', '3'),
(55, 5, 'cup', 'Grated Pecorino Cheese', '¼ cup Grated Pecorino Cheese', '¼'),
(56, 6, 'oz', 'Bucatini Pasta', '6 oz Bucatini Pasta', '6'),
(57, 6, NULL, '14-Ounce Can Datterini Tomatoes', '1 14-Ounce Can Datterini Tomatoes', '1'),
(58, 6, 'cloves', 'Garlic', '2 cloves Garlic', '2'),
(59, 6, 'Tbsps', 'Butter', '2 Tbsps Butter', '2'),
(60, 6, 'Tbsp', 'Capers', '1 Tbsp Capers', '1'),
(61, 6, 'lb', 'Broccoli', '1 lb Broccoli', '1'),
(62, 6, 'oz', 'Grana Padano Cheese', '¾ oz Grana Padano Cheese', '¾'),
(63, 6, 'oz', 'Kalamata Olives', '1 oz Kalamata Olives', '1'),
(64, 6, 'tsp', 'Crushed Red Pepper Flakes', '¼ tsp Crushed Red Pepper Flakes', '¼'),
(65, 6, 'Tbsp', 'Italian Seasoning (Whole Dried Basil, Sage, Oregano, Savory, Rosemary, Thyme, & Marjoram)', '1 Tbsp Italian Seasoning (Whole Dried Basil, Sage, Oregano, Savory, Rosemary, Thyme, & Marjoram)', '1');

-- --------------------------------------------------------

--
-- Table structure for table `recipes`
--

CREATE TABLE `recipes` (
  `id` int NOT NULL,
  `title` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `servings` int NOT NULL,
  `created_at` timestamp NOT NULL,
  `prep_time` int DEFAULT NULL,
  `ingredients` int NOT NULL,
  `subtitle` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category_id` int NOT NULL,
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `recipes`
--

INSERT INTO `recipes` (`id`, `title`, `description`, `servings`, `created_at`, `prep_time`, `ingredients`, `subtitle`, `category_id`, `image`) VALUES
(1, 'Ancho-Orange Chicken', 'Were amping up chicken breasts with a glaze of smoky ancho chile paste and fresh orange juice in this recipe. On the side, roasted carrots and lightly creamy, golden raisin-studded rice perfectly accent the sweetness of the glaze.', 4, '2026-11-28 19:59:04', 30, 11, 'with Kale Rice & Roasted Carrots', 1, 'uploads/images-renamed/ancho-orange-chicken/dish.jpg'),
(2, 'Beef Medallions Mushroom Sauce', 'In this easy recipe, inspired by steak Diane an American restaurant classic, were searing beef medallions, then using the fond in the pan to make a rich, bright mushroom sauce for spooning on top. Garlic mashed potatoes and sautéed kale make for delicious, simple sides.', 2, '2026-11-28 19:59:04', 35, 9, 'with Mashed Potatoes', 3, 'uploads/images-renamed/beef-medallions-mushroom-sauce/dish.jpg'),
(3, 'Broccoli & Basil Pesto Sandwiches', 'These Italian focaccia sandwiches are layered with broccoli, three cheeses, and a savory basil, cashew, and pine nut pesto, then baked in the oven to meld all the bright, aromatic flavors. On the side, were serving a refreshing salad of romaine and seasonal clementine, dressed in a creamy dressing made with fresh clementine juice.', 4, '2026-11-28 19:59:04', 25, 14, 'with Romaine & Citrus Salad', 3, 'uploads/images-renamed/broccoli-basil-pesto-sandwiches/dish.jpg'),
(4, 'Broccoli & Mozzarella Calzones', 'These calzones are loaded with melty fresh mozzarella, creamy ricotta, and tender broccoli—balanced by a tangy tomato dipping sauce. For a refreshing side, were tossing crunchy romaine and briny black olives in our take on Caesar dressing.', 4, '2026-11-28 20:13:42', NULL, 12, 'with Caesar Salad', 3, 'uploads/images-renamed/broccoli-mozzarella-calzones/dish.jpg'),
(5, 'Bucatini Alfredo', 'This quick-cooking recipe captures all the deliciously creamy, rich flavor of the classic Italian-American sauce—with the welcome addition of quick-braised broccoli. A dusting of pecorino cheese completes each bowl with a touch of sharpness.', 2, '2026-11-28 19:59:04', NULL, 9, 'with Broccoli', 3, 'uploads/images-renamed/bucatini-alfredo/dish.jpg'),
(6, 'Bucatini & Tomato Sauce', 'Made with petite datterini tomatoes, the sauce for tonight\s bucatini highlights briny olives and capers, hot red pepper flakes, and savory Grana Padano cheese. Were mixing in roasted broccoli for contrasting texture and nutty-sweet flavor.', 2, '2026-11-28 20:11:05', NULL, 10, 'with Roasted Broccoli', 3, 'uploads/images-renamed/bucatini-tomato-sauce/dish.jpg'),
(7, 'Cheesy Enchiladas Rojas', 'Our hearty vegetarian enchiladas are filled with a combination of fragrant, Mexican-spiced rice and sautéed mushrooms and kale. For even more flavor, we\re baking them under a smoky-sweet tomato sauce flavored with ancho chile paste and a layer of melty white cheddar. A dollop of lime-seasoned sour cream adds creamy, cooling balance. (You may receive green curly, dark green lacinato, or red kale.)', 4, '2026-11-28 20:14:01', NULL, 13, 'with Mushrooms & Kale', 3, 'uploads/images-renamed/cheesy-enchiladas-rojas/dish.jpg'),
(8, 'Crispy Fish Sandwiches', 'These sandwiches highlight wild Alaskan pollock—flavored with aromatic seasonings, coated with panko breadcrumbs, and pan-fried for a golden-brown crust. In classic fashion, a tangy, mayo-based tartar sauce perfectly balances the fish.', 4, '2026-11-28 20:28:53', NULL, 10, 'with Tartar Sauce & Roasted Sweet Potato Wedges', 4, 'uploads/images-renamed/crispy-fish-sandwiches/dish.jpg'),
(9, 'General Tso\s Chicken', 'In this quick-cooking spin on a takeout favorite, hoisin sauce, honey, sriracha, and sesame oil lend our chicken the sweet, spicy, and nutty flavors General Tso/s is known for. A light dusting of cornstarch on the chicken just before it hits the pan creates a delicately crispy exterior (and helps it soak up the irresistible sauce later).', 2, '2026-11-28 20:28:53', NULL, 11, 'with Bok Choy & Jasmine Rice', 1, 'uploads/images-renamed/general-tsos-chicken/dish.jpg'),
(10, 'Hoisin-Glazed Pork Chops', 'Delightfully chewy wonton noodles tossed in a nutty, savory sauce are a delicious accompaniment to these pork chops. For depth of flavor, we\re pan-searing the pork chops, then glazing them with barbecue-like hoisin, whose sweetness perfectly matches bites of sautéed carrots in the noodles.', 4, '2026-11-28 20:33:02', NULL, 11, 'with Stir-Fried Vegetables & Wonton Noodles', 5, 'uploads/images-renamed/hoisin-glazed-pork-chops/dish.jpg'),
(11, 'Honey-Butter Barramundi', 'This Middle Eastern recipe pairs crispy barramundi—served in a family-friendly pan sauce of honey and butter—with a medley of winter vegetables. For savory, herby flavor, we/re seasoning the vegetables with za/atar before roasting them.', 4, '2026-11-28 20:33:02', NULL, 11, 'with Za\atar Roasted Vegetables', 4, 'uploads/images-renamed/honey-butter-barramundi/dish.jpg'),
(12, 'Kale & Ricotta Quiche', 'This crowd-pleasing quiche showcases a rich, eggy filling made with ricotta and cream —balanced by hearty sautéed kale. On the side, we\re serving a refreshing salad of crisp romaine and apple, wrapped in a creamy lemon dressing.', 4, '2026-11-28 20:44:22', NULL, 13, 'with Romaine, Apple, & Almond Salad', 3, 'uploads/images-renamed/kale-ricotta-quiche/dish.jpg'),
(13, 'Mexican-Spiced Barramundi', 'This recipe has been approved by Whole30®. To learn more about their guidelines, visit Whole30.com. We\re partnering with Whole30® to bring you the first of eight weeks of delicious recipes. Zesty spiced barramundi is the perfect partner for a salad of roasted sweet potato and kale, marinated in a creamy avocado and citrus dressing to soften the leaves.', 2, '2026-11-28 20:44:22', NULL, 9, 'with Kale, Sweet Potato, & Avocado Salad', 4, 'uploads/images-renamed/mexican-spiced-barramundi/dish.jpg');

-- --------------------------------------------------------

--
-- Table structure for table `recipe_steps`
--

CREATE TABLE `recipe_steps` (
  `step_id` int NOT NULL,
  `recipe_id` int NOT NULL,
  `step_number` int NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `step_title` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `instructions` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `recipe_steps`
--

INSERT INTO `recipe_steps` (`step_id`, `recipe_id`, `step_number`, `image`, `step_title`, `instructions`) VALUES
(1, 1, 1, 'uploads/images-renamed/ancho-orange-chicken/dish.jpg', 'Cook the rice', 'Place an oven rack in the center of the oven, then preheat to 450°F. In a medium pot, combine the rice, a big pinch of salt, and 1 1/2 cups of water. Heat to boiling on high. Once boiling, cover and reduce the heat to low. Cook 12 to 14 minutes, or until the water has been absorbed and the rice is tender. Turn off the heat and fluff with a fork. Cover to keep warm.'),
(2, 1, 2, 'uploads/images-renamed/ancho-orange-chicken/step-2.jpg', 'Prepare the ingredients & make the glaze', 'While the rice cooks, wash and dry the fresh produce. Peel the carrots; quarter lengthwise, then halve crosswise. Peel and roughly chop the garlic. Remove and discard the stems of the kale; finely chop the leaves. Using a peeler, remove the lime rind, avoiding the white pith; mince to get 2 teaspoons of zest (or use a zester). Halve the lime crosswise. Halve the orange; squeeze the juice into a bowl, straining out any seeds. Whisk in the chile paste and 2 tablespoons of water until smooth.'),
(3, 1, 3, 'uploads/images-renamed/ancho-orange-chicken/step-3.jpg', 'Roast the carrots', 'Place the sliced carrots on a sheet pan. Drizzle with olive oil and season with salt and pepper; toss to coat. Arrange in an even layer. Roast 15 to 17 minutes, or until tender when pierced with a fork. Remove from the oven.'),
(4, 1, 4, 'uploads/images-renamed/ancho-orange-chicken/step-4.jpg', 'Cook the kale & finish the rice', 'While the carrots roast, in a large pan (nonstick, if you have one), heat 2 teaspoons of olive oil on medium-high until hot. Add the chopped garlic and cook, stirring constantly, 30 seconds to 1 minute, or until fragrant. Add the chopped kale; season with salt and pepper. Cook, stirring occasionally, 3 to 4 minutes, or until slightly wilted. Add 1/3 cup of water; season with salt and pepper. Cook, stirring occasionally, 3 to 4 minutes, or until the kale has wilted and the water has cooked off. Transfer to the pot of cooked rice. Stir to combine; season with salt and pepper to taste. Cover to keep warm. Wipe out the pan.'),
(5, 1, 5, 'uploads/images-renamed/ancho-orange-chicken/step-5.jpg', 'Cook & glaze the chicken', 'While the carrots continue to roast, pat the chicken dry with paper towels; season with salt and pepper on both sides. In the same pan, heat 2 teaspoons of olive oil on medium-high until hot. Add the seasoned chicken and cook 4 to 6 minutes on the first side, or until browned. Flip and cook 2 to 3 minutes, or until lightly browned. Add the glaze and cook, frequently spooning the glaze over the chicken, 2 to 3 minutes, or until the chicken is coated and cooked through. Turn off the heat; stir the butter and the juice of 1 lime half into the glaze until the butter has melted. Season with salt and pepper to taste.'),
(6, 1, 6, 'uploads/images-renamed/ancho-orange-chicken/step-6.jpg', 'Finish the rice & serve your dish', 'To the pot of cooked rice and kale, add the lime zest, crème fraîche, raisins, and the juice of the remaining lime half. Stir to combine; season with salt and pepper to taste. Serve the glazed chicken with the finished rice and roasted carrots. Top the chicken with the remaining glaze from the pan. Enjoy!'),
(7, 2, 1, 'uploads/images-renamed/beef-medallions-mushroom-sauce/step-1.jpg', 'Prepare the ingredients', 'Heat a medium pot of salted water to boiling on high. Wash and dry the fresh produce. Large dice the potatoes. Peel the garlic. Using the flat side of your knife, smash 1 clove to flatten. Roughly chop the remaining clove. Peel and thinly slice the shallot. Remove and discard the stems of the kale; roughly chop the leaves. Thinly slice the mushrooms.'),
(8, 2, 2, 'uploads/images-renamed/beef-medallions-mushroom-sauce/step-2.jpg', 'Cook & mash the potatoes', 'Add the diced potatoes and smashed garlic to the pot of boiling water and cook 13 to 15 minutes, or until tender when pierced with a fork. Turn off the heat. Drain thoroughly and return to the pot. Add half the butter and a drizzle of olive oil. Using a fork, mash to your desired consistency. Season with salt and pepper to taste. Cover to keep warm.'),
(9, 2, 3, 'uploads/images-renamed/beef-medallions-mushroom-sauce/step-3.jpg', 'Cook the kale', 'While the potatoes cook, in a large pan, heat 2 teaspoons of olive oil on medium-high until hot. Add the sliced shallot; season with salt and pepper. Cook, stirring occasionally, 1 to 2 minutes, or until softened. Add the chopped kale and 1/4 cup of water; season with salt and pepper. Cook, stirring frequently, 3 to 4 minutes, or until the kale has wilted and the water has cooked off. Transfer to a bowl and season with salt and pepper to taste. Cover with aluminum foil to keep warm. Rinse and wipe out the pan.'),
(10, 2, 4, 'uploads/images-renamed/beef-medallions-mushroom-sauce/step-4.jpg', 'Cook the Beef', 'While the potatoes continue to cook, pat the beef dry with paper towels. Season with salt and pepper on both sides. In the same pan, heat 1 tablespoon of olive oil on medium-high until hot. Add the seasoned beef and cook 2 to 3 minutes per side for medium-rare, or until browned and cooked to your desired degree of doneness. Leaving any browned bits (or fond) in the pan, transfer to a plate and let rest for at least 5 minutes.'),
(11, 2, 5, 'uploads/images-renamed/beef-medallions-mushroom-sauce/step-5.jpg', 'Make the mushroom sauce', 'While the beef rests, add a drizzle of olive oil to the pan of reserved fond and heat on medium-high until hot. Add the sliced mushrooms in an even layer. Cook, without stirring, 2 to 3 minutes, or until browned. Add the chopped garlic; season with salt and pepper. Cook, stirring frequently, 1 to 2 minutes, or until softened and fragrant. Add the mustard, verjus, and 2 tablespoons of water (be careful, as the liquid may splatter); season with salt and pepper. Cook, stirring frequently and scraping up any fond, 30 seconds to 1 minute, or until thoroughly combined. Turn off the heat and stir in the remaining butter until melted. (If the sauce seems too thick, gradually add up to 2 tablespoons of water to achieve your desired consistency.) Season with salt and pepper to taste.'),
(12, 2, 6, 'uploads/images-renamed/beef-medallions-mushroom-sauce/step-6.jpg', 'Serve your dish', 'Serve the rested beef with the mashed potatoes and cooked kale. Top the beef and potatoes with the mushroom sauce. Enjoy!'),
(13, 3, 1, 'uploads/images-renamed/broccoli-basil-pesto-sandwiches/step-1.jpg', 'Prepare the ingredients & season the tomato sauce', 'Place an oven rack in the center of the oven, then preheat to 475°F. Wash and dry the fresh produce. Cut off and discard the bottom 1/2 inch of the broccoli stem; cut the broccoli into small pieces, keeping the florets intact. Peel and roughly chop the garlic. Halve the focaccia. Grate the asiago cheese on the large side of a box grater. Tear the mozzarella cheese into small pieces. In a bowl, combine the tomato sauce and Italian seasoning; season with salt and pepper to taste.'),
(14, 3, 2, 'uploads/images-renamed/broccoli-basil-pesto-sandwiches/step-2.jpg', 'Cook the broccoli', 'In a large pan (nonstick, if you have one), heat 2 teaspoons of olive oil on medium-high until hot. Add the broccoli pieces; season with salt and pepper. Cook, stirring occasionally, 3 to 4 minutes, or until slightly softened. Add the chopped garlic; cook, stirring frequently, 1 to 2 minutes, or until slightly softened and fragrant. Add 1/2 cup of water; season with salt and pepper. Cook, stirring occasionally, 4 to 5 minutes, or until the broccoli has softened and the water has cooked off. Turn off the heat.'),
(15, 3, 3, 'uploads/images-renamed/broccoli-basil-pesto-sandwiches/step-3.jpg', 'Top & bake the focaccia', 'Line a sheet pan with foil. Place the halved focaccia on the foil, cut side up; drizzle with olive oil. Top with the seasoned tomato sauce. Top the focaccia bottom with the grated asiago cheese, half the mozzarella cheese, and the cooked broccoli. Evenly top the broccoli with the remaining mozzarella cheese and pesto (stirring before adding). Season both focaccia halves with salt and pepper. Bake, rotating the sheet pan halfway through, 11 to 13 minutes, or until lightly browned and the cheese has melted. Remove from the oven; let stand for at least 2 minutes. Transfer to a cutting board.'),
(16, 3, 4, 'uploads/images-renamed/broccoli-basil-pesto-sandwiches/step-4.jpg', 'Prepare the remaining ingredients', 'While the focaccia bakes, cut off and discard the root end of the lettuce; roughly chop the leaves. Place in a large bowl. Roughly chop the peppers. Halve 1 clementine crosswise; squeeze the juice into a bowl, straining out any seeds. Peel the remaining clementine; separate into segments. To make the dressing, add the crème fraîche, mustard, and 1 tablespoon of water to the bowl of clementine juice. Slowly whisk in a drizzle of olive oil until combined; season with salt and pepper to taste.'),
(17, 3, 5, 'uploads/images-renamed/broccoli-basil-pesto-sandwiches/step-5.jpg', 'Make the salad', 'Just before serving, add the clementine segments, chopped peppers, and dressing to the bowl of chopped lettuce. Toss to thoroughly coat. Season with salt and pepper to taste.'),
(18, 3, 6, 'uploads/images-renamed/broccoli-basil-pesto-sandwiches/step-6.jpg', 'Assemble the sandwich & serve your dish!', 'Evenly top the baked focaccia bottom with the parmesan cheese. Complete with the focaccia top. Using a serrated knife, cut the finished sandwich into 4 equal-sized pieces. Serve with the salad on the side. Enjoy!'),
(19, 4, 1, 'uploads/images-renamed/broccoli-mozzarella-calzones/step-1.jpg', 'Prepare the ingredients', 'Remove the dough from the refrigerator to bring to room temperature. Place an oven rack in the center of the oven, then preheat to 475°F. Wash and dry the fresh produce. Cut off and discard the bottom 1/2 inch of the broccoli stem, then roughly chop the broccoli. Peel and roughly chop the garlic. Tear the mozzarella cheese into small pieces. Quarter and deseed the lemon.'),
(20, 4, 2, 'uploads/images-renamed/broccoli-mozzarella-calzones/step-2.jpg', 'Cook the broccoli & make the filling', 'In a large pan (nonstick, if you have one), heat 2 teaspoons of olive oil on medium-high until hot. Add the chopped broccoli; season with salt and pepper. Cook, stirring occasionally, 4 to 6 minutes, or until lightly browned. Add 2/3 of the chopped garlic. Cook, stirring constantly, 30 seconds to 1 minute, or until fragrant. Add 1/4 cup of water; season with salt and pepper. Cook, stirring occasionally, 2 to 3 minutes, or until the broccoli has softened and the water has cooked off. Transfer to a large bowl. Add the mozzarella cheese, ricotta cheese, half the Italian seasoning, and the juice of 1 lemon wedge; stir to combine. Season with salt and pepper. Wipe out the pan.'),
(21, 4, 3, 'uploads/images-renamed/broccoli-mozzarella-calzones/step-3.jpg', 'Assemble & bake the calzones', 'Lightly oil a sheet pan. Divide the dough into 2 equal-sized portions; using your hands and a rolling pin (or wine bottle), gently stretch and roll the portions into ¼-inch-thick rounds. (If the dough is resistant, let rest for 5 minutes.) Divide the filling between the centers of the rounds; fold each round in half over the filling. Using a fork, crimp the edges of the dough to seal. Transfer to the sheet pan. Using a fork, poke a few holes across the tops of the calzones to vent. Lightly drizzle the calzones with olive oil. Bake 16 to 18 minutes, or until golden brown. Transfer to a cutting board and let stand for at least 2 minutes.'),
(22, 4, 4, 'uploads/images-renamed/broccoli-mozzarella-calzones/step-4.jpg', 'Prepare the remaining ingredients', 'While the calzones bake, using the flat side of your knife, smash the olives; remove and discard the pits, then roughly chop. Cut off and discard the root end of the lettuce; roughly chop the leaves. To make the dressing, in a large bowl, combine the mayonnaise, half the parmesan cheese, the juice of the remaining lemon wedges, and a drizzle of olive oil. Season with salt and pepper to taste.'),
(23, 4, 5, 'uploads/images-renamed/broccoli-mozzarella-calzones/step-5.jpg', 'Make the tomato sauce', 'While the calzones continue to bake, in the pan used to cook the broccoli, heat 2 teaspoons of olive oil on medium-high until hot. Add the remaining chopped garlic; cook, stirring constantly, 30 seconds to 1 minute, or until fragrant. Add the tomato sauce and remaining Italian seasoning. Cook, stirring frequently, 2 to 3 minutes, or until slightly thickened. Turn off the heat and season with salt and pepper to taste.'),
(24, 4, 6, 'uploads/images-renamed/broccoli-mozzarella-calzones/step-6.jpg', 'Make the salad & serve your dish', 'Just before serving, add the chopped olives and lettuce to the bowl of dressing. Toss to coat; season with salt and pepper to taste. Cut the baked calzones in half. Serve with the sauce and salad on the side. Garnish with the remaining parmesan cheese. Enjoy!'),
(25, 5, 1, 'uploads/images-renamed/bucatini-alfredo/step-1.jpg', 'Prepare the ingredients', 'Heat a large pot of salted water to boiling on high. Wash and dry the fresh produce. Cut off and discard the bottom 1/2 inch of the broccoli stem; cut the broccoli into small pieces, keeping the florets intact. Peel and finely chop the garlic.'),
(26, 5, 2, 'uploads/images-renamed/bucatini-alfredo/step-2.jpg', 'Cook the broccoli', 'In a large pan, heat 2 teaspoons of olive oil on medium-high until hot. Add the broccoli pieces; season with salt and pepper. Cook, stirring occasionally, 4 to 5 minutes, or until slightly softened. Add 1/2 cup of water; season with salt and pepper. Cover the pan with aluminum foil and cook 3 to 4 minutes, or until the broccoli has softened and the water has cooked off. Transfer to a bowl. Wipe out the pan.'),
(27, 5, 3, 'uploads/images-renamed/bucatini-alfredo/step-3.jpg', 'Cook the pasta', 'While the broccoli cooks, add the pasta to the pot of boiling water and cook 8 to 10 minutes, or until al dente (still slightly firm to the bite). Reserving ½ cup of the pasta cooking water, drain thoroughly.'),
(28, 5, 4, 'uploads/images-renamed/bucatini-alfredo/step-4.jpg', 'Make the sauce', 'In the same pan, heat 1 1/2 tablespoons of olive oil on medium-high until hot. Add the chopped garlic; season with salt and pepper. Cook, stirring constantly, 30 seconds to 1 minute, or until fragrant. Add the flour and as much of the red pepper flakes as you\'d like, depending on how spicy you\'d like the dish to be. Cook, stirring constantly, 30 seconds to 1 minute, or until thoroughly combined. Add the heavy cream (shaking the bottle just before opening), verjus, and 1 1/4 cups of water; season with salt and pepper. Cook, whisking frequently, 2 to 3 minutes, or until thickened; season with salt and pepper to taste.'),
(29, 5, 5, 'uploads/images-renamed/bucatini-alfredo/step-5.jpg', 'Finish & serve your dish', 'Add the cooked pasta, cooked broccoli, crème fraîche, and half the reserved pasta cooking water to the pan. Cook, stirring vigorously, 30 seconds to 1 minute, or until the pasta is thoroughly coated. (If the sauce seems dry, gradually add the remaining pasta cooking water to achieve your desired consistency.) Turn off the heat and season with salt and pepper to taste. Garnish the finished pasta with the cheese; season with pepper. Enjoy!'),
(30, 6, 1, 'uploads/images-renamed/bucatini-tomato-sauce/step-1.jpg', 'Prepare & roast the broccoli', 'Place an oven rack in the center of the oven, then preheat to 450°F. Heat a large pot of salted water to boiling on high. Wash and dry the fresh produce. Cut off and discard the bottom 1/2 inch of the broccoli stem; cut the broccoli into small pieces. Place on a sheet pan. Drizzle with olive oil and season with salt, pepper, and up to half the Italian seasoning (you will have extra); toss to coat. Arrange in an even layer. Roast 22 to 24 minutes, or until browned and tender when pierced with a fork. Remove from the oven.'),
(31, 6, 2, 'uploads/images-renamed/bucatini-tomato-sauce/step-2.jpg', 'Prepare the remaining ingredients', 'While the broccoli roasts, peel and roughly chop the garlic. Using the flat side of your knife, smash the olives; remove and discard the pits, then roughly chop. Grate the cheese on the small side of a box grater.'),
(32, 6, 3, 'uploads/images-renamed/bucatini-tomato-sauce/step-3.jpg', 'Cook the pasta', 'While the broccoli continues to roast, add the pasta to the pot of boiling water and cook 8 to 10 minutes, or until al dente (still slightly firm to the bite). Turn off the heat. Reserving 1/2 cup of the pasta cooking water, drain thoroughly and return to the pot.'),
(33, 6, 4, 'uploads/images-renamed/bucatini-tomato-sauce/step-4.jpg', 'Make the sauce', 'While the pasta cooks, in a medium pan, heat 2 teaspoons of olive oil on medium-high until hot. Add the chopped garlic, capers, and as much of the red pepper flakes as you\'d like, depending on how spicy you\'d like the dish to be; season with salt and pepper. Cook, stirring constantly, 30 seconds to 1 minute, or until fragrant. Add the tomatoes and chopped olives; season with salt and pepper. Cook, stirring occasionally and gently crushing the tomatoes with the back of a spoon, 6 to 7 minutes, or until thickened. Turn off the heat and season with salt and pepper to taste.'),
(34, 6, 5, 'uploads/images-renamed/bucatini-tomato-sauce/step-5.jpg', 'Finish & serve your dish', 'To the pot of cooked pasta, add the roasted broccoli, sauce, butter, half the grated cheese, and half the reserved pasta cooking water; season with salt and pepper. Cook on medium-high, stirring vigorously, 1 to 2 minutes, or until the pasta is thoroughly coated. (If the sauce seems dry, gradually add the remaining pasta cooking water to achieve your desired consistency.) Turn off the heat and season with salt and pepper to taste. Garnish the finished pasta with the remaining grated cheese. Enjoy!'),
(35, 7, 1, 'uploads/images-renamed/cheesy-enchiladas-rojas/step-1.jpg', 'Cook the rice', 'Place an oven rack in the center of the oven, then preheat to 450°F. In a medium pot, combine the rice, half the spice blend, a big pinch of salt, and 1 1/2 cups of water. Heat to boiling on high. Once boiling, cover and reduce the heat to low. Cook 12 to 14 minutes, or until the water has been absorbed and the rice is tender. Turn off the heat and fluff with a fork. Transfer to a large bowl and set aside in a warm place.'),
(36, 7, 2, 'uploads/images-renamed/cheesy-enchiladas-rojas/step-2.jpg', 'Prepare the ingredients & make the lime sour cream', 'While the rice cooks, wash and dry the fresh produce. Thinly slice the mushrooms. Remove and discard the stems of the kale; roughly chop the leaves. Peel and roughly chop the garlic. Peel and thinly slice the onion. Place the tomatoes in a bowl; gently break apart with your hands. Grate the cheese on the large side of a box grater. Thinly slice the chives. Halve the lime crosswise. In a bowl, combine the sour cream, the juice of 1 lime half, and a drizzle of olive oil; season with salt and pepper to taste.'),
(37, 7, 3, 'uploads/images-renamed/cheesy-enchiladas-rojas/step-3.jpg', 'Cook the vegetables & start the filling', 'In a large pan, heat 2 teaspoons of olive oil on medium-high until hot. Add the sliced mushrooms in an even layer. Cook, without stirring, 2 to 3 minutes, or until lightly browned. Add the chopped kale and 1/2 cup of water; season with salt and pepper. Cook, stirring frequently, 4 to 5 minutes, or until the kale has wilted and the water has cooked off. Transfer to the bowl of cooked rice; stir to combine. Wipe out the pan.'),
(38, 7, 4, 'uploads/images-renamed/cheesy-enchiladas-rojas/step-4.jpg', 'Make the sauce', 'In the same pan, heat 2 teaspoons of olive oil on medium-high until hot. Add the chopped garlic and sliced onion; season with salt and pepper. Cook, stirring frequently, 4 to 5 minutes, or until softened. Add the chile paste and remaining spice blend; cook, stirring constantly, 30 seconds to 1 minute, or until dark red and fragrant. Add the tomatoes; season with salt and pepper. Cook, stirring frequently, 6 to 7 minutes, or until thickened. Turn off the heat. Season with salt and pepper to taste.'),
(39, 7, 5, 'uploads/images-renamed/cheesy-enchiladas-rojas/step-5.jpg', 'Finish the filling & assemble the enchiladas', 'Add half the cheese and the juice of the remaining lime half to the bowl of filling. Stir to combine; season with salt and pepper to taste. Place the tortillas on a work surface. Spread about half the sauce into the bottom of a baking dish. Divide the finished filling among the tortillas; tightly roll up each tortilla around the filling. Transfer to the baking dish in a single layer, seam side down. Evenly top with the remaining sauce and remaining cheese.'),
(40, 7, 6, 'uploads/images-renamed/cheesy-enchiladas-rojas/step-6.jpg', 'Bake the enchiladas & serve your dish', 'Bake the enchiladas 10 to 12 minutes, or until the cheese has melted. Remove from the oven and let stand for at least 2 minutes. Garnish with the sliced chives. Serve with the lime sour cream. Enjoy!'),
(41, 8, 1, 'uploads/images-renamed/crispy-fish-sandwiches/step-1.jpg', 'Prepare & roast the sweet potatoes', 'Place an oven rack in the center of the oven, then preheat to 450°F. Wash and dry the fresh produce. Cut the sweet potatoes lengthwise into 1-inch-wide wedges. Place on a sheet pan. Drizzle with olive oil and season with salt and pepper; toss to coat. Arrange in an even layer, skin side down. Roast 27 to 29 minutes, or until browned and tender when pierced with a fork. Reserving the sheet pan, transfer to a plate and set aside in a warm place.'),
(42, 8, 2, 'uploads/images-renamed/crispy-fish-sandwiches/step-2.jpg', 'Prepare the remaining ingredients & make the sauce', 'While the sweet potatoes roast, cut off and discard the root end of the lettuce; thinly slice the leaves. Halve the rolls. In a bowl, combine the mayonnaise, creamy mustard sauce, and sweet pickle relish. Season with salt and pepper to taste. Pat the fish fillets dry with paper towels. Halve crosswise.'),
(43, 8, 3, 'uploads/images-renamed/crispy-fish-sandwiches/step-3.jpg', 'Bread the fish', 'While the sweet potatoes continue to roast, season the halved fish fillets on both sides with salt, pepper, and the spice blend. Crack the eggs into a bowl; season with salt and pepper. Beat until smooth. Place the breadcrumbs on a plate; season with salt and pepper. Working one piece at a time, thoroughly coat the seasoned fillets in the beaten eggs (letting any excess drip off), then in the breadcrumbs (pressing to adhere). Transfer to a separate plate.'),
(44, 8, 4, 'uploads/images-renamed/crispy-fish-sandwiches/step-4.jpg', 'Cook the fish', 'While the sweet potatoes continue to roast, in a large pan (nonstick, if you have one), heat a thin layer of oil on medium-high until hot. Once the oil is hot enough that a pinch of breadcrumbs sizzles immediately when added, working in batches if necessary, add the breaded fish fillets. Cook 2 to 3 minutes per side, or until browned and cooked through. (If the pan seems dry, add 1 teaspoon of olive oil before flipping.) Transfer to a paper towel-lined plate; immediately season with salt and pepper.'),
(45, 8, 5, 'uploads/images-renamed/crispy-fish-sandwiches/step-5.jpg', 'Toast the rolls', 'While the fish cooks, place the rolls on the same sheet pan, cut side up. Drizzle with olive oil. Toast in the oven 4 to 5 minutes, or until lightly browned. Transfer to a clean work surface.'),
(46, 8, 6, 'uploads/images-renamed/crispy-fish-sandwiches/step-6.jpg', 'Assemble the sandwiches & serve your dish', 'Divide the sauce, cooked fish fillets, and sliced lettuce among the toasted rolls. Serve the sandwiches with the roasted sweet potatoes on the side. Enjoy!'),
(47, 9, 1, 'uploads/images-renamed/general-tsos-chicken/step-1.jpg', 'Cook the rice', 'Remove the honey from the refrigerator to bring to room temperature. In a medium saucepan, combine the rice, a big pinch of salt, and 1 1/2 cups of water; heat to boiling on high. Once boiling, cover and reduce the heat to low. Cook 12 to 14 minutes, or until the water has been absorbed and the rice is tender. Turn off the heat and fluff with a fork. Cover to keep warm.'),
(48, 9, 2, 'uploads/images-renamed/general-tsos-chicken/step-2.jpg', 'Coat & cook the chicken', 'While the rice cooks, pat the chicken dry with paper towels. Place in a large bowl and season with salt and pepper. Add the cornstarch; toss to thoroughly coat. In a medium pan, heat a thin layer of oil on medium-high until hot. Once the oil is hot enough that a piece of chicken sizzles immediately when added to the pan, add the coated chicken in an even layer (tapping off any excess cornstarch before adding). Cook, without stirring, 3 to 4 minutes, or until lightly browned. Continue to cook, stirring occasionally, 3 to 4 minutes, or until browned and cooked through. Leaving any browned bits (or fond) in the pan, transfer to a plate. Set aside in a warm place.'),
(49, 9, 3, 'uploads/images-renamed/general-tsos-chicken/step-3.jpg', 'Prepare the ingredients & make the sauce', 'While the chicken cooks, wash and dry the fresh produce. Cut off and discard the root end of the bok choy; roughly chop. Peel and finely chop the ginger. Peel and roughly chop the garlic. In a bowl, combine the hoisin sauce, vinegar, honey (kneading the packet before opening), sesame oil, 1 tablespoon of water, and as much of the sriracha as you\'d like, depending on how spicy you\'d like the dish to be.'),
(50, 9, 4, 'uploads/images-renamed/general-tsos-chicken/step-4.jpg', 'Cook the vegetables & add the sauce', 'Add the chopped bok choy, ginger, and garlic to the pan of reserved fond; season with salt and pepper. (If the pan seems dry, add 1 tablespoon of olive oil.) Cook on medium-high, stirring frequently, 2 to 3 minutes, or until softened and fragrant. Add the sauce and cook, stirring constantly and scraping up any fond, 30 seconds to 1 minute, or until thoroughly combined.'),
(51, 9, 5, 'uploads/images-renamed/general-tsos-chicken/step-5.jpg', 'Finish & serve your dish', 'Turn off the heat and add the cooked chicken to the pan; stir to thoroughly coat. Season with salt and pepper to taste. Serve the finished chicken and bok choy with the cooked rice. Enjoy!'),
(52, 10, 1, 'uploads/images-renamed/hoisin-glazed-pork-chops/step-1.jpg', 'Prepare the ingredients', 'Fill a medium pot with water; add a pinch of salt. Heat to boiling on high. Wash and dry the fresh produce. Peel and finely chop the ginger. Cut out and discard the core of the cabbage; thinly slice the leaves. Peel the carrots and thinly slice into rounds. Thinly slice the chives.'),
(53, 10, 2, 'uploads/images-renamed/hoisin-glazed-pork-chops/step-2.jpg', 'Cook the vegetables', 'In a large pan, heat 2 teaspoons of olive oil on medium-high until hot. Add the chopped ginger, sliced cabbage, and sliced carrots; season with salt and pepper. Cook, stirring occasionally, 4 to 5 minutes, or until softened and fragrant. Transfer to a bowl and cover with aluminum foil to keep warm. Rinse and wipe out the pan.'),
(54, 10, 3, 'uploads/images-renamed/hoisin-glazed-pork-chops/step-3.jpg', 'Cook & glaze the pork chops', 'Pat the pork chops dry with paper towels; season with salt and pepper on both sides. In the same pan, heat 1 tablespoon of olive oil on medium-high until hot. Add the seasoned pork chops and cook 3 to 5 minutes on the first side, or until browned. Flip and cook 2 to 3 minutes, or until lightly browned. Add the hoisin sauce and 1/4 cup of water. Cook, frequently spooning the glaze over the pork, 2 to 3 minutes, or until the pork chops are coated and cooked through. Turn off the heat.'),
(55, 10, 4, 'uploads/images-renamed/hoisin-glazed-pork-chops/step-4.jpg', 'Make the sauce', 'While the pork chops cook, in a bowl, whisk together the soy sauce, tahini, vinegar, and as much of the sambal oelek as you\'d like, depending on how spicy you\'d like the dish to be. Season with salt and pepper to taste.'),
(56, 10, 5, 'uploads/images-renamed/hoisin-glazed-pork-chops/step-5.jpg', 'Cook the noodles', 'While the pork chops continue to cook, using your hands, carefully separate the noodles and add to the pot of boiling water; cook, stirring occasionally, 2 to 4 minutes, or until tender. Turn off the heat. Drain thoroughly and return to the pot.'),
(57, 10, 6, 'uploads/images-renamed/hoisin-glazed-pork-chops/step-6.jpg', 'Finish the noodles & serve your dish', 'Add the cooked vegetables, sauce, and ¼ cup of water to the pot of cooked noodles. Cook on medium-high, stirring constantly, 30 seconds to 1 minute, or until thoroughly combined. Turn off the heat. Season with salt and pepper to taste. Serve the finished noodles topped with the glazed pork chops (including any glaze from the pan). Garnish with the sliced chives. Enjoy!'),
(58, 11, 1, 'uploads/images-renamed/honey-butter-barramundi/step-1.jpg', 'Prepare the ingredients', 'Remove the honey from the refrigerator to bring to room temperature. Place an oven rack in the center of the oven, then preheat to 450°F. Wash and dry the fresh produce. Halve the potatoes lengthwise; cut crosswise into 1/4-inch pieces. Peel the carrots; halve lengthwise, then cut crosswise into 1/2-inch pieces. Cut off and discard the ends of the radishes; quarter lengthwise, then halve crosswise. Quarter and deseed the lemon. Peel and finely chop the garlic; using the flat side of your knife, smash until it resembles a paste (or use a zester). Roughly chop the parsley leaves and stems.'),
(59, 11, 2, 'uploads/images-renamed/honey-butter-barramundi/step-2.jpg', 'Roast the vegetables', 'Place the sliced potatoes and carrot pieces on a sheet pan. Drizzle with 1 tablespoon of olive oil; season with salt, pepper, and the za\'atar seasoning. Toss to coat. Arrange in an even layer on one side of the sheet pan. Roast 12 to 14 minutes, or until lightly browned. Leaving the oven on, remove from the oven. Place the radish pieces in a bowl. Drizzle with olive oil and season with salt and pepper; toss to coat. Carefully arrange on the other side of the sheet pan. Roast 10 to 12 minutes, or until tender when pierced with a fork. Remove from the oven. Evenly top with the juice of 2 lemon wedges.'),
(60, 11, 3, 'uploads/images-renamed/honey-butter-barramundi/step-3.jpg', 'Make the yogurt sauce', 'While the vegetables roast, in a bowl, combine the yogurt, the juice of the remaining lemon wedges, 1 tablespoon of olive oil, and as much of the garlic paste as you\'d like. Drizzle with olive oil and season with salt and pepper to taste.'),
(61, 11, 4, 'uploads/images-renamed/honey-butter-barramundi/step-4.jpg', 'Cook the fish', 'Once the vegetables have roasted for about 10 minutes, pat the fish fillets dry with paper towels; season with salt and pepper on both sides. In a large pan (nonstick, if you have one), heat 1 tablespoon of olive oil on medium-high until hot. Add the seasoned fillets, skin side down. Cook 4 to 6 minutes on the first side, or until lightly browned. Flip and add the butter. Cook, frequently spooning the butter over the fillets, 2 to 3 minutes, or until the fish is cooked through. Leaving the melted butter and any browned bits (or fond) in the pan, transfer the cooked fillets to a plate.'),
(62, 11, 5, 'uploads/images-renamed/honey-butter-barramundi/step-5.jpg', 'Make the pan sauce', 'Add the honey (kneading the packet before opening) and 2 tablespoons of water to the pan of melted butter (be careful, as the liquid may splatter). Cook on medium-high, stirring frequently and scraping up any fond, 30 seconds to 1 minute, or until slightly thickened. Turn off the heat and season with salt and pepper to taste.'),
(63, 11, 6, 'uploads/images-renamed/honey-butter-barramundi/step-6.jpg', 'Serve your dish', 'Serve the cooked fish fillets and roasted vegetables with the yogurt sauce on the side. Top the fish with the pan sauce. Garnish with the chopped parsley. Enjoy!');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password_hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `email`, `password_hash`) VALUES
(1, 'email123@email.com', '$2y$10$IdCwDeRHkJ6hskiQwHPQPef5jZj65OZ9kG9LSqkvg4e21iQ9GdigW'),
(2, 'email02@email.com', '$2y$10$LSQxdp6Q90dghnCcdidyOu/AxQG/F0BJab1chd7xhUF3PspASIrJm'),
(3, 'kvaughanj6@gmail.com', '$2y$10$uBTIjWHqz8VsIQlQzT7pI.PNOJY8ldN1LnxKKUil5xbkgutJmRDQu');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`category_id`);

--
-- Indexes for table `ingredients`
--
ALTER TABLE `ingredients`
  ADD PRIMARY KEY (`ingredient_id`),
  ADD KEY `recipe_id` (`recipe_id`);

--
-- Indexes for table `recipes`
--
ALTER TABLE `recipes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`);

--
-- Indexes for table `recipe_steps`
--
ALTER TABLE `recipe_steps`
  ADD PRIMARY KEY (`step_id`),
  ADD KEY `recipe_id` (`recipe_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `category_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `ingredients`
--
ALTER TABLE `ingredients`
  MODIFY `ingredient_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=66;

--
-- AUTO_INCREMENT for table `recipes`
--
ALTER TABLE `recipes`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `recipe_steps`
--
ALTER TABLE `recipe_steps`
  MODIFY `step_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=64;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `ingredients`
--
ALTER TABLE `ingredients`
  ADD CONSTRAINT `fk_ingredients_recipes` FOREIGN KEY (`recipe_id`) REFERENCES `recipes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `recipes`
--
ALTER TABLE `recipes`
  ADD CONSTRAINT `recipes_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`) ON DELETE RESTRICT ON UPDATE RESTRICT;

--
-- Constraints for table `recipe_steps`
--
ALTER TABLE `recipe_steps`
  ADD CONSTRAINT `recipe_steps_ibfk_1` FOREIGN KEY (`recipe_id`) REFERENCES `recipes` (`id`) ON DELETE CASCADE;
COMMIT;
