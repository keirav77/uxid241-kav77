/*-- phpMyAdmin SQL Dump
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
*/
-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:8889
-- Generation Time: Dec 09, 2026 at 06:56 PM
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
(5, 'Pork'),
(6, 'Turkey');

-- --------------------------------------------------------

--
-- Table structure for table `ingredients`
--

CREATE TABLE `ingredients` (
  `ingredient_id` int NOT NULL,
  `recipe_id` int NOT NULL,
  `unit` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `full_ingredient` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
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
(65, 6, 'Tbsp', 'Italian Seasoning (Whole Dried Basil, Sage, Oregano, Savory, Rosemary, Thyme, & Marjoram)', '1 Tbsp Italian Seasoning (Whole Dried Basil, Sage, Oregano, Savory, Rosemary, Thyme, & Marjoram)', '1'),
(66, 7, 'bunch', 'Kale', '1 bunch Kale', '1'),
(67, 7, NULL, 'Lime', '1 Lime', '1'),
(68, 7, NULL, 'Flour Tortillas', '8 Flour Tortillas', '8'),
(69, 7, 'cup', 'Jasmine Rice', '¾ cup Jasmine Rice', '¾'),
(70, 7, NULL, '28-Ounce Can Whole Peeled Tomatoes', '1 28-Ounce Can Whole Peeled Tomatoes', '1'),
(71, 7, 'oz', 'Cremini Mushrooms', '4 oz Cremini Mushrooms', '4'),
(72, 7, 'cloves', 'Garlic', '3 cloves Garlic', '3'),
(73, 7, NULL, 'Yellow Onion', '1 Yellow Onion', '1'),
(74, 7, 'bunch', 'Chives', '1 bunch Chives', '1'),
(75, 7, 'Tbsps', 'Ancho Chile Paste', '2 Tbsps Ancho Chile Paste', '2'),
(76, 7, 'Tbsp', 'Mexican Spice Blend (Ancho Chile Powder, Sweet Paprika, Garlic Powder, Ground Cumin, & Whole Mexican Oregano)', '1 Tbsp Mexican Spice Blend (Ancho Chile Powder, Sweet Paprika, Garlic Powder, Ground Cumin, & Whole Mexican Oregano)', '1'),
(77, 7, 'lb', 'White Cheddar Cheese', '½ lb White Cheddar Cheese', '½'),
(78, 7, 'cup', 'Sour Cream', '½ cup Sour Cream', '½'),
(79, 8, 'lbs', 'Sweet Potatoes', '1½ lbs Sweet Potatoes', '1½'),
(80, 8, NULL, 'Potato Rolls', '4 Potato Rolls', '4'),
(81, 8, 'cup', 'Mayonnaise', '¼ cup Mayonnaise', '¼'),
(82, 8, 'oz', 'Wild Alaskan Pollock Fillets', '21 oz Wild Alaskan Pollock Fillets', '21'),
(83, 8, NULL, 'Cage-Free Farm Eggs', '2 Cage-Free Farm Eggs', '2'),
(84, 8, 'Tbsps', 'Sweet Pickle Relish', '2 Tbsps Sweet Pickle Relish', '2'),
(85, 8, NULL, 'Romaine Lettuce Heart', '1 Romaine Lettuce Heart', '1'),
(86, 8, 'Tbsp', 'Weeknight Hero Spice Blend (Garlic Powder, Onion Powder, Smoked Paprika, & Whole Dried Parsley)', '1 Tbsp Weeknight Hero Spice Blend (Garlic Powder, Onion Powder, Smoked Paprika, & Whole Dried Parsley)', '1'),
(87, 8, 'cups', 'Panko Breadcrumbs', '1¼ cups Panko Breadcrumbs', '1¼'),
(88, 8, 'cup', 'Creamy Mustard Sauce', '¼ cup Creamy Mustard Sauce', '¼'),
(89, 9, 'oz', 'Chopped Chicken Breast', '10 oz Chopped Chicken Breast', '10'),
(90, 9, 'head', 'Baby Bok Choy', '1 head Baby Bok Choy', '1'),
(91, 9, 'cup', 'Jasmine Rice', '¾ cup Jasmine Rice', '¾'),
(92, 9, 'cloves', 'Garlic', '2 cloves Garlic', '2'),
(93, 9, 'Tbsp', 'Rice Vinegar', '1 Tbsp Rice Vinegar', '1'),
(94, 9, NULL, '1-Inch Piece Ginger', '1 1-Inch Piece Ginger', '1'),
(95, 9, 'tsp', 'Sriracha', '1 tsp Sriracha', '1'),
(96, 9, 'Tbsp', 'Honey', '1 Tbsp Honey', '1'),
(97, 9, 'Tbsp', 'Sesame Oil', '1 Tbsp Sesame Oil', '1'),
(98, 9, 'cup', 'Cornstarch', '¼ cup Cornstarch', '¼'),
(99, 9, 'Tbsps', 'Hoisin Sauce', '2 Tbsps Hoisin Sauce', '2'),
(100, 10, 'lb', 'Green Cabbage', '½ lb Green Cabbage', '½'),
(101, 10, 'Tbsp', 'Rice Vinegar', '1 Tbsp Rice Vinegar', '1'),
(102, 10, NULL, 'Boneless, Center-Cut Pork Chops', '4 Boneless, Center-Cut Pork Chops', '4'),
(103, 10, NULL, 'Carrots', '2 Carrots', '2'),
(104, 10, 'bunch', 'Chives', '1 bunch Chives', '1'),
(105, 10, 'Tbsps', 'Tahini', '2 Tbsps Tahini', '2'),
(106, 10, 'Tbsps', 'Soy Sauce', '2 Tbsps Soy Sauce', '2'),
(107, 10, 'lb', 'Fresh Wonton Noodles', '¾ lb Fresh Wonton Noodles', '¾'),
(108, 10, 'tsps', 'Sambal Oelek', '2 tsps Sambal Oelek', '2'),
(109, 10, NULL, '1-Inch Piece Ginger', '1 1-Inch Piece Ginger', '1'),
(110, 10, 'cup', 'Hoisin Sauce', '¼ cup Hoisin Sauce', '¼'),
(111, 11, NULL, 'Carrots', '4 Carrots', '4'),
(112, 11, 'oz', 'Radishes', '6 oz Radishes', '6'),
(113, 11, NULL, 'Lemon', '1 Lemon', '1'),
(114, 11, 'cloves', 'Garlic', '2 cloves Garlic', '2'),
(115, 11, 'bunch', 'Parsley', '1 bunch Parsley', '1'),
(116, 11, 'Tbsps', 'Butter', '2 Tbsps Butter', '2'),
(117, 11, 'Tbsps', 'Honey', '2 Tbsps Honey', '2'),
(118, 11, NULL, 'Skin-On Barramundi Fillets', '4 Skin-On Barramundi Fillets', '4'),
(119, 11, 'cup', 'Plain Greek Yogurt', '½ cup Plain Greek Yogurt', '½'),
(120, 11, 'lbs', 'Yukon Gold Potatoes', '1⅛ lbs Yukon Gold Potatoes', '1⅛'),
(121, 11, 'Tbsp', 'Za\'atar Seasoning (Ground Sumac, Sesame Seeds, Salt, Ground Thyme, Whole Dried Oregano, & Crushed Aleppo Pepper)', '1 Tbsp Za\'atar Seasoning (Ground Sumac, Sesame Seeds, Salt, Ground Thyme, Whole Dried Oregano, & Crushed Aleppo Pepper)', '1'),
(122, 12, NULL, 'Pie Crust (in Tin)', '1 Pie Crust (in Tin)', '1'),
(123, 12, 'bunch', 'Kale', '1 bunch Kale', '1'),
(124, 12, 'cloves', 'Garlic', '2 cloves Garlic', '2'),
(125, 12, NULL, 'Shallot', '1 Shallot', '1'),
(126, 12, 'cup', 'Heavy Cream', '½ cup Heavy Cream', '½'),
(127, 12, NULL, 'Lemon', '1 Lemon', '1'),
(128, 12, NULL, 'Apple', '1 Apple', '1'),
(129, 12, NULL, 'Cage-Free Farm Eggs', '4 Cage-Free Farm Eggs', '4'),
(130, 12, 'cup', 'Part-Skim Ricotta Cheese', '1 cup Part-Skim Ricotta Cheese', '1'),
(131, 12, NULL, 'Romaine Lettuce Heart', '1 Romaine Lettuce Heart', '1'),
(132, 12, 'Tbsps', 'Sliced Roasted Almonds', '2 Tbsps Sliced Roasted Almonds', '2'),
(133, 12, 'Tbsp', 'Cajun Spice Blend (Smoked Paprika, Ground Yellow Mustard, Onion Powder, Garlic Powder, Whole Dried Oregano, Whole Dried Thyme, & Cayenne Pepper)', '1 Tbsp Cajun Spice Blend (Smoked Paprika, Ground Yellow Mustard, Onion Powder, Garlic Powder, Whole Dried Oregano, Whole Dried Thyme, & Cayenne Pepper)', '1'),
(134, 12, 'Tbsps', 'Crème Fraîche', '2 Tbsps Crème Fraîche', '2'),
(135, 13, NULL, 'Skin-On Barramundi Fillets', '2 Skin-On Barramundi Fillets', '2'),
(136, 13, NULL, 'Sweet Potato', '1 Sweet Potato', '1'),
(137, 13, 'bunch', 'Kale', '1 bunch Kale', '1'),
(138, 13, NULL, 'Avocado', '1 Avocado', '1'),
(139, 13, NULL, 'Lime', '1 Lime', '1'),
(140, 13, NULL, 'Navel Orange', '1 Navel Orange', '1'),
(141, 13, 'clove', 'Garlic', '1 clove Garlic', '1'),
(142, 13, 'Tbsps', 'Roasted Pepitas', '2 Tbsps Roasted Pepitas', '2'),
(143, 13, 'Tbsp', 'Mexican Spice Blend (Ancho Chile Powder, Smoked Paprika, Garlic Powder, Ground Cumin, & Dried Mexican Oregano)', '1 Tbsp Mexican Spice Blend (Ancho Chile Powder, Smoked Paprika, Garlic Powder, Ground Cumin, & Dried Mexican Oregano)', '1'),
(144, 14, NULL, 'Flour Tortillas', '4 Flour Tortillas', '4'),
(145, 14, 'oz', 'Radishes', '3 oz Radishes', '3'),
(146, 14, NULL, 'Orange', '1 Orange', '1'),
(147, 14, 'lb', 'Yukon Gold Potatoes', '¾ lb Yukon Gold Potatoes', '¾'),
(148, 14, 'oz', 'Cremini Mushrooms', '6 oz Cremini Mushrooms', '6'),
(149, 14, NULL, 'Shallot', '1 Shallot', '1'),
(150, 14, 'Tbsps', 'Roasted Peanuts', '3 Tbsps Roasted Peanuts', '3'),
(151, 14, 'cup', 'Sour Cream', '¼ cup Sour Cream', '¼'),
(152, 14, 'oz', 'Sliced Pickled Jalapeño Pepper', '1 oz Sliced Pickled Jalapeño Pepper', '1'),
(153, 14, 'oz', 'Golden Or Red Sweet Piquante Peppers', '1 oz Golden Or Red Sweet Piquante Peppers', '1'),
(154, 14, 'Tbsp', 'Spanish Spice Blend (Smoked Paprika, Ground Cumin, Ground Coriander, Dried Mexican Oregano, Cayenne Pepper, & Ground Cinnamon)', '1 Tbsp Spanish Spice Blend (Smoked Paprika, Ground Cumin, Ground Coriander, Dried Mexican Oregano, Cayenne Pepper, & Ground Cinnamon)', '1'),
(155, 14, NULL, 'Romaine Lettuce Heart', '1 Romaine Lettuce Heart', '1'),
(156, 14, 'Tbsps', 'Rice Vinegar', '2 Tbsps Rice Vinegar', '2'),
(157, 15, 'lbs', 'Sweet Potatoes', '1½ lbs Sweet Potatoes', '1½'),
(158, 15, 'lb', 'Broccoli', '1 lb Broccoli', '1'),
(159, 15, NULL, 'Lemon', '1 Lemon', '1'),
(160, 15, 'Tbsps', 'Butter', '2 Tbsps Butter', '2'),
(161, 15, 'cup', 'Mayonnaise', '¼ cup Mayonnaise', '¼'),
(162, 15, NULL, 'Boneless, Skinless Chicken Breasts', '4 Boneless, Skinless Chicken Breasts', '4'),
(163, 15, 'cup', 'All-Purpose Flour', '¼ cup All-Purpose Flour', '¼'),
(164, 15, 'cup', 'Grated Parmesan Cheese', '½ cup Grated Parmesan Cheese', '½'),
(165, 15, 'Tbsp', 'Weeknight Hero Spice Blend (Garlic Powder, Onion Powder, Smoked Paprika, & Whole Dried Parsley)', '1 Tbsp Weeknight Hero Spice Blend (Garlic Powder, Onion Powder, Smoked Paprika, & Whole Dried Parsley)', '1'),
(166, 16, 'oz', 'Ground Beef', '10 oz Ground Beef', '10'),
(167, 16, NULL, 'Potato Buns', '2 Potato Buns', '2'),
(168, 16, NULL, 'Sweet Potato', '1 Sweet Potato', '1'),
(169, 16, 'oz', 'Cheddar Cheese', '2 oz Cheddar Cheese', '2'),
(170, 16, 'oz', 'Sweet Piquante Peppers', '1 oz Sweet Piquante Peppers', '1'),
(171, 16, 'Tbsps', 'Mayonnaise', '2 Tbsps Mayonnaise', '2'),
(172, 16, 'tsp', 'Pimento Cheese Spice Blend (Garlic Powder, Ground Yellow Mustard, & Sugar)', '1 tsp Pimento Cheese Spice Blend (Garlic Powder, Ground Yellow Mustard, & Sugar)', '1'),
(173, 17, NULL, 'Flour Tortillas', '6 Flour Tortillas', '6'),
(174, 17, 'lb', 'Green Cabbage', '½ lb Green Cabbage', '½'),
(175, 17, NULL, 'Orange', '1 Orange', '1'),
(176, 17, NULL, 'Lime', '1 Lime', '1'),
(177, 17, 'oz', 'Radishes', '3 oz Radishes', '3'),
(178, 17, 'clove', 'Garlic', '1 clove Garlic', '1'),
(179, 17, 'lb', 'Yukon Gold Potatoes', '¾ lb Yukon Gold Potatoes', '¾'),
(180, 17, 'oz', 'Ground Pork Chorizo', '10 oz Ground Pork Chorizo', '10'),
(181, 17, 'Tbsps', 'Crème Fraîche', '2 Tbsps Crème Fraîche', '2'),
(182, 17, 'Tbsps', 'Grated Cotija Cheese', '2 Tbsps Grated Cotija Cheese', '2'),
(183, 18, NULL, 'Cage-Free Farm Eggs', '2 Cage-Free Farm Eggs', '2'),
(184, 18, 'cup', 'Fregola Sarda Pasta', '½ cup Fregola Sarda Pasta', '½'),
(185, 18, 'clove', 'Garlic', '1 clove Garlic', '1'),
(186, 18, 'lb', 'Broccoli', '1 lb Broccoli', '1'),
(187, 18, NULL, 'Red Onion', '1 Red Onion', '1'),
(188, 18, 'bunch', 'Mint', '1 bunch Mint', '1'),
(189, 18, 'Tbsps', 'Tahini', '2 Tbsps Tahini', '2'),
(190, 18, 'oz', 'Pecorino Romano Cheese', '1 oz Pecorino Romano Cheese', '1'),
(191, 18, 'Tbsp', 'Za\'atar Seasoning (Ground Sumac, Sesame Seeds, Salt, Ground Thyme, Whole Dried Oregano, & Crushed Aleppo Pepper)', '1 Tbsp Za\'atar Seasoning (Ground Sumac, Sesame Seeds, Salt, Ground Thyme, Whole Dried Oregano, & Crushed Aleppo Pepper)', '1'),
(192, 18, 'Tbsps', 'Roasted Almonds', '3 Tbsps Roasted Almonds', '3'),
(193, 18, NULL, 'Lemon', '1 Lemon', '1'),
(194, 19, 'cup', 'Cracked Freekeh', '⅔ cup Cracked Freekeh', '⅔'),
(195, 19, 'cup', 'Sheep\'s Milk Yogurt', '½ cup Sheep\'s Milk Yogurt', '½'),
(196, 19, NULL, 'Carrots', '2 Carrots', '2'),
(197, 19, 'cloves', 'Garlic', '2 cloves Garlic', '2'),
(198, 19, NULL, 'Lemon', '1 Lemon', '1'),
(199, 19, 'bunch', 'Mint', '1 bunch Mint', '1'),
(200, 19, NULL, 'Dried Medjool Dates', '2 Dried Medjool Dates', '2'),
(201, 19, 'Tbsps', 'Pickled Peruvian Peppers', '2 Tbsps Pickled Peruvian Peppers', '2'),
(202, 19, 'oz', 'Barrel-Aged Feta Cheese', '1¾ oz Barrel-Aged Feta Cheese', '1¾'),
(203, 19, 'Tbsps', 'Roasted Almonds', '2 Tbsps Roasted Almonds', '2'),
(204, 19, 'tsp', 'Crushed Red Pepper Flakes', '¼ tsp Crushed Red Pepper Flakes', '¼'),
(205, 19, 'lb', 'Brussels Sprouts', '¾ lb Brussels Sprouts', '¾'),
(206, 20, 'bunch', 'Kale', '1 bunch Kale', '1'),
(207, 20, NULL, 'Cage-Free Farm Eggs', '2 Cage-Free Farm Eggs', '2'),
(208, 20, 'cloves', 'Garlic', '2 cloves Garlic', '2'),
(209, 20, 'head', 'Cauliflower', '1 head Cauliflower', '1'),
(210, 20, NULL, 'Lemon', '1 Lemon', '1'),
(211, 20, 'Tbsps', 'Butter', '2 Tbsps Butter', '2'),
(212, 20, NULL, 'Shallot', '1 Shallot', '1'),
(213, 20, 'Tbsp', 'Capers', '1 Tbsp Capers', '1'),
(214, 20, 'Tbsps', 'Panko Breadcrumbs', '3 Tbsps Panko Breadcrumbs', '3'),
(215, 20, 'cup', 'Grated Parmesan Cheese', '¼ cup Grated Parmesan Cheese', '¼'),
(216, 21, NULL, 'Half Chickens', '2 Half Chickens', '2'),
(217, 21, 'lb', 'Sweet Potatoes', '1 lb Sweet Potatoes', '1'),
(218, 21, 'oz', 'Cranberries', '4 oz Cranberries', '4'),
(219, 21, 'lb', 'Brussels Sprouts', '½ lb Brussels Sprouts', '½'),
(220, 21, 'Tbsps', 'Apple Cider Vinegar', '2 Tbsps Apple Cider Vinegar', '2'),
(221, 21, 'Tbsps', 'Sugar', '2 Tbsps Sugar', '2'),
(222, 21, NULL, '1-Inch Piece Ginger', '1 1-Inch Piece Ginger', '1'),
(223, 21, 'cup', 'Roasted Walnuts', '¼ cup Roasted Walnuts', '¼'),
(224, 21, 'Tbsp', 'Weeknight Hero Spice Blend (Garlic Powder, Onion Powder, Smoked Paprika, & Whole Dried Parsley)', '1 Tbsp Weeknight Hero Spice Blend (Garlic Powder, Onion Powder, Smoked Paprika, & Whole Dried Parsley)', '1'),
(225, 22, NULL, 'Pork Tenderloin', '1 Pork Tenderloin', '1'),
(226, 22, 'lb', 'Broccoli', '½ lb Broccoli', '½'),
(227, 22, 'cloves', 'Garlic', '2 cloves Garlic', '2'),
(228, 22, NULL, 'Apple', '1 Apple', '1'),
(229, 22, 'oz', 'Fontina Cheese', '2 oz Fontina Cheese', '2'),
(230, 22, 'cup', 'Milk', '¼ cup Milk', '¼'),
(231, 22, 'Tbsps', 'Panko Breadcrumbs', '3 Tbsps Panko Breadcrumbs', '3'),
(232, 22, 'Tbsps', 'All-Purpose Flour', '2 Tbsps All-Purpose Flour', '2'),
(233, 22, 'Tbsp', 'Apple Cider Vinegar', '1 Tbsp Apple Cider Vinegar', '1'),
(234, 22, 'Tbsp', 'Southern Spice Blend (Onion Powder, Garlic Powder, Ground Yellow Mustard, Smoked Paprika, & Cayenne Pepper)', '1 Tbsp Southern Spice Blend (Onion Powder, Garlic Powder, Ground Yellow Mustard, Smoked Paprika, & Cayenne Pepper)', '1'),
(235, 23, 'lb', 'Broccoli', '½ lb Broccoli', '½'),
(236, 23, NULL, 'Lemon', '1 Lemon', '1'),
(237, 23, 'cloves', 'Garlic', '2 cloves Garlic', '2'),
(238, 23, 'Tbsp', 'Capers', '1 Tbsp Capers', '1'),
(239, 23, 'Tbsp', 'Tomato Paste', '1 Tbsp Tomato Paste', '1'),
(240, 23, 'cup', 'Heavy Cream', '¼ cup Heavy Cream', '¼'),
(241, 23, 'Tbsp', 'Butter', '1 Tbsp Butter', '1'),
(242, 23, 'oz', 'Whole Grain Pipe Rigate Pasta', '6 oz Whole Grain Pipe Rigate Pasta', '6'),
(243, 23, 'oz', 'Roasted Piquillo Peppers', '2 oz Roasted Piquillo Peppers', '2'),
(244, 23, 'Tbsps', 'Grated Parmesan Cheese', '2 Tbsps Grated Parmesan Cheese', '2'),
(245, 23, 'Tbsps', 'Sliced Roasted Almonds', '2 Tbsps Sliced Roasted Almonds', '2'),
(246, 23, 'tsps', 'Calabrian Chile Paste', '1½ tsps Calabrian Chile Paste', '1½'),
(247, 24, NULL, 'Spaghetti Squash', '1 Spaghetti Squash', '1'),
(248, 24, NULL, 'Lime Leaf', '1 Lime Leaf', '1'),
(249, 24, 'cup', 'Jasmine Rice', '½ cup Jasmine Rice', '½'),
(250, 24, 'cups', 'Light Coconut Milk', '1¾ cups Light Coconut Milk', '1¾'),
(251, 24, NULL, 'Lime', '1 Lime', '1'),
(252, 24, NULL, 'Yellow Onion', '1 Yellow Onion', '1'),
(253, 24, 'bunch', 'Mint', '1 bunch Mint', '1'),
(254, 24, 'Tbsps', 'Dried Mung Beans', '2 Tbsps Dried Mung Beans', '2'),
(255, 24, 'Tbsps', 'Yellow Curry Paste', '1½ Tbsps Yellow Curry Paste', '1½'),
(256, 24, NULL, '1-Inch Piece Ginger', '1 1-Inch Piece Ginger', '1'),
(257, 24, 'Tbsp', 'Sugar', '1 Tbsp Sugar', '1'),
(258, 24, 'lb', 'Baby Bok Choy', '½ lb Baby Bok Choy', '½'),
(259, 25, NULL, 'Turkey Breast Roast', '1 Turkey Breast Roast', '1'),
(260, 25, 'cup', 'Semi-Pearled Farro', '⅔ cup Semi-Pearled Farro', '⅔'),
(261, 25, NULL, 'Apple', '1 Apple', '1'),
(262, 25, NULL, 'Lemon', '1 Lemon', '1'),
(263, 25, NULL, 'Endive', '1 Endive', '1'),
(264, 25, 'bunch', 'Chives', '1 bunch Chives', '1'),
(265, 25, 'Tbsps', 'Butter', '2 Tbsps Butter', '2'),
(266, 25, NULL, 'Shallot', '1 Shallot', '1'),
(267, 25, 'Tbsp', 'Honey', '1 Tbsp Honey', '1'),
(268, 25, 'Tbsp', 'Whole Grain Dijon Mustard', '1 Tbsp Whole Grain Dijon Mustard', '1'),
(269, 26, 'bunch', 'Mint', '1 bunch Mint', '1'),
(270, 26, NULL, 'Skin-On Salmon Fillets', '2 Skin-On Salmon Fillets', '2'),
(271, 26, 'cloves', 'Garlic', '2 cloves Garlic', '2'),
(272, 26, 'oz', 'Carrots', '6 oz Carrots', '6'),
(273, 26, NULL, 'Lemon', '1 Lemon', '1'),
(274, 26, 'lb', 'Yukon Gold Potatoes', '¾ lb Yukon Gold Potatoes', '¾'),
(275, 26, 'pinch', 'Saffron', '1 Pinch Saffron', '1'),
(276, 26, 'Tbsp', 'Honey', '1 Tbsp Honey', '1'),
(277, 26, 'cup', 'Plain Greek Yogurt', '½ cup Plain Greek Yogurt', '½'),
(278, 26, 'tsp', 'Crushed Aleppo Pepper', '½ tsp Crushed Aleppo Pepper', '½'),
(279, 26, 'tsp', 'Ground Cumin', '½ tsp Ground Cumin', '½'),
(280, 27, 'lb', 'Carrots', '½ lb Carrots', '½'),
(281, 27, 'Tbsps', 'Maple Syrup', '2 Tbsps Maple Syrup', '2'),
(282, 27, 'Tbsp', 'Butter', '1 Tbsp Butter', '1'),
(283, 27, NULL, 'Boneless, Skinless Chicken Breasts', '2 Boneless, Skinless Chicken Breasts', '2'),
(284, 27, 'lb', 'Yukon Gold Potatoes', '¾ lb Yukon Gold Potatoes', '¾'),
(285, 27, 'Tbsps', 'Crème Fraîche', '2 Tbsps Crème Fraîche', '2'),
(286, 27, 'Tbsp', 'Sherry Vinegar', '1 Tbsp Sherry Vinegar', '1'),
(287, 28, NULL, 'Strip Steaks', '2 Strip Steaks', '2'),
(288, 28, 'head', 'Butter Lettuce', '1 head Butter Lettuce', '1'),
(289, 28, 'cloves', 'Garlic', '2 cloves Garlic', '2'),
(290, 28, NULL, 'Russet Potatoes', '2 Russet Potatoes', '2'),
(291, 28, 'bunch', 'Chives', '1 bunch Chives', '1'),
(292, 28, 'Tbsps', 'Creamy Mustard Sauce', '3 Tbsps Creamy Mustard Sauce', '3'),
(293, 28, 'Tbsps', 'Butter', '2 Tbsps Butter', '2'),
(294, 28, 'Tbsp', 'Red Wine Vinegar', '1 Tbsp Red Wine Vinegar', '1'),
(295, 29, 'lbs', 'Ground Beef', '1¼ lbs Ground Beef', '1¼'),
(296, 29, NULL, 'Potato Buns', '4 Potato Buns', '4'),
(297, 29, 'cloves', 'Garlic', '2 cloves Garlic', '2'),
(298, 29, NULL, 'Scallions', '2 Scallions', '2'),
(299, 29, NULL, 'Sweet Potatoes', '2 Sweet Potatoes', '2'),
(300, 29, 'lb', 'Baby Bok Choy', '½ lb Baby Bok Choy', '½'),
(301, 29, 'Tbsps', 'Hoisin Sauce', '2 Tbsps Hoisin Sauce', '2'),
(302, 29, 'Tbsps', 'Sweet White Miso Paste', '2 Tbsps Sweet White Miso Paste', '2'),
(303, 29, 'oz', 'Dried Shiitake Mushrooms', '½ oz Dried Shiitake Mushrooms', '½'),
(304, 29, 'cup', 'Mayonnaise', '¼ cup Mayonnaise', '¼'),
(305, 30, 'oz', 'Peeled & Deveined Shrimp', '10 oz Peeled & Deveined Shrimp', '10'),
(306, 30, 'lb', 'Green Cabbage', '½ lb Green Cabbage', '½'),
(307, 30, 'oz', 'Lumaca Rigata Pasta', '6 oz Lumaca Rigata Pasta', '6'),
(308, 30, 'cloves', 'Garlic', '2 cloves Garlic', '2'),
(309, 30, NULL, '8-Ounce Can Tomato Sauce', '1 8-Ounce Can Tomato Sauce', '1'),
(310, 30, 'tsps', 'Calabrian Chile Paste', '1½ tsps Calabrian Chile Paste', '1½'),
(311, 30, 'Tbsps', 'Crème Fraîche', '2 Tbsps Crème Fraîche', '2'),
(312, 30, 'Tbsps', 'Sliced Roasted Almonds', '2 Tbsps Sliced Roasted Almonds', '2'),
(313, 30, 'Tbsps', 'Verjus Blanc', '2 Tbsps Verjus Blanc', '2'),
(314, 31, 'bunch', 'Kale', '1 bunch Kale', '1'),
(315, 31, NULL, 'Endive', '1 Endive', '1'),
(316, 31, 'cloves', 'Garlic', '2 cloves Garlic', '2'),
(317, 31, 'oz', 'Smoked Gouda Cheese', '2 oz Smoked Gouda Cheese', '2'),
(318, 31, 'oz', 'Fontina Or Aged Alpine Cheese', '2 oz Fontina Or Aged Alpine Cheese', '2'),
(319, 31, NULL, 'Red Onion', '1 Red Onion', '1'),
(320, 31, 'lb', 'Pizza Dough', '¾ lb Pizza Dough', '¾'),
(321, 31, 'oz', 'Cremini Mushrooms', '4 oz Cremini Mushrooms', '4'),
(322, 31, NULL, 'Apple', '1 Apple', '1'),
(323, 31, 'Tbsp', 'Honey', '1 Tbsp Honey', '1'),
(324, 31, 'Tbsp', 'Apple Cider Vinegar', '1 Tbsp Apple Cider Vinegar', '1'),
(325, 32, NULL, 'Boneless, Skinless Chicken Breasts', '2 Boneless, Skinless Chicken Breasts', '2'),
(326, 32, NULL, 'Flour Tortillas', '4 Flour Tortillas', '4'),
(327, 32, NULL, 'Scallions', '2 Scallions', '2'),
(328, 32, 'oz', 'Chioggia Beet', '6 oz Chioggia Beet', '6'),
(329, 32, NULL, 'Jalapeño Pepper', '1 Jalapeño Pepper', '1'),
(330, 32, NULL, 'Lime', '1 Lime', '1'),
(331, 32, NULL, 'Navel Orange', '1 Navel Orange', '1'),
(332, 32, 'Tbsps', 'Roasted Peanuts', '3 Tbsps Roasted Peanuts', '3'),
(333, 32, 'oz', 'White Cheddar Cheese', '2 oz White Cheddar Cheese', '2'),
(334, 32, 'cup', 'Mexican Crema', '¼ cup Mexican Crema', '¼'),
(335, 32, 'Tbsp', 'Mexican Spice Blend (Ancho Chile Powder, Smoked Paprika, Garlic Powder, Ground Cumin, & Dried Mexican Oregano)', '1 Tbsp Mexican Spice Blend (Ancho Chile Powder, Smoked Paprika, Garlic Powder, Ground Cumin, & Dried Mexican Oregano)', '1'),
(336, 33, 'lb', 'Ground Pork', '1 lb Ground Pork', '1'),
(337, 33, 'lb', 'Korean Rice Cakes', '1 lb Korean Rice Cakes', '1'),
(338, 33, 'cloves', 'Garlic', '2 cloves Garlic', '2'),
(339, 33, 'heads', 'Baby Bok Choy', '2 heads Baby Bok Choy', '2'),
(340, 33, 'Tbsps', 'Soy Glaze', '2 Tbsps Soy Glaze', '2'),
(341, 33, 'Tbsps', 'Gochujang', '1½ Tbsps Gochujang', '1½'),
(342, 33, NULL, '1-Inch Piece Ginger', '1 1-Inch Piece Ginger', '1'),
(343, 33, 'cup', 'Black Bean Sauce', '¼ cup Black Bean Sauce', '¼'),
(344, 33, 'cup', 'Crème Fraîche', '¼ cup Crème Fraîche', '¼'),
(345, 33, 'bunch', 'Chives', '1 bunch Chives', '1'),
(346, 34, 'cup', 'Jasmine Rice', '¾ cup Jasmine Rice', '¾'),
(347, 34, NULL, 'Carrots', '2 Carrots', '2'),
(348, 34, 'stalks', 'Celery', '2 stalks Celery', '2'),
(349, 34, 'head', 'Baby Bok Choy', '1 head Baby Bok Choy', '1'),
(350, 34, NULL, 'Orange', '1 Orange', '1'),
(351, 34, NULL, 'Lemon', '1 Lemon', '1'),
(352, 34, 'cloves', 'Garlic', '2 cloves Garlic', '2'),
(353, 34, 'oz', 'Radishes', '3 oz Radishes', '3'),
(354, 34, 'Tbsp', 'Sesame Oil', '1 Tbsp Sesame Oil', '1'),
(355, 34, 'Tbsps', 'Soy Glaze', '2 Tbsps Soy Glaze', '2'),
(356, 34, NULL, 'Cage-Free Farm Eggs', '2 Cage-Free Farm Eggs', '2'),
(357, 34, NULL, '1-Inch Piece Ginger', '1 1-Inch Piece Ginger', '1'),
(358, 34, 'Tbsps', 'Soy Marinade', '1½ Tbsps Soy Marinade', '1½'),
(359, 34, 'Tbsps', 'Roasted Peanuts', '2 Tbsps Roasted Peanuts', '2'),
(360, 35, 'cup', 'Jasmine Rice', '¾ cup Jasmine Rice', '¾'),
(361, 35, 'oz', 'Chopped Chicken Breast', '10 oz Chopped Chicken Breast', '10'),
(362, 35, 'cups', 'Light Coconut Milk', '1¾ cups Light Coconut Milk', '1¾'),
(363, 35, NULL, 'Carrots', '3 Carrots', '3'),
(364, 35, NULL, 'Lime', '1 Lime', '1'),
(365, 35, 'head', 'Baby Bok Choy', '1 head Baby Bok Choy', '1'),
(366, 35, 'cup', 'Dried Shiitake Mushrooms', '½ cup Dried Shiitake Mushrooms', '½'),
(367, 35, 'tsps', 'Golden Mountain Sauce', '2 tsps Golden Mountain Sauce', '2'),
(368, 35, 'Tbsps', 'Yellow Curry Paste', '1½ Tbsps Yellow Curry Paste', '1½'),
(369, 36, NULL, 'Tilapia Fillets', '2 Tilapia Fillets', '2'),
(370, 36, 'cup', 'Black Beluga Lentils', '½ cup Black Beluga Lentils', '½'),
(371, 36, 'cloves', 'Garlic', '2 cloves Garlic', '2'),
(372, 36, NULL, 'Lemon', '1 Lemon', '1'),
(373, 36, 'lb', 'Broccoli', '½ lb Broccoli', '½'),
(374, 36, 'bunch', 'Parsley', '1 bunch Parsley', '1'),
(375, 36, 'Tbsps', 'Butter', '2 Tbsps Butter', '2'),
(376, 36, 'oz', 'Golden Or Red Sweet Piquante Peppers', '1 oz Golden Or Red Sweet Piquante Peppers', '1'),
(377, 36, 'Tbsp', 'Capers', '1 Tbsp Capers', '1'),
(378, 37, 'oz', 'Ground Chicken', '10 oz Ground Chicken', '10'),
(379, 37, 'head', 'Butter Lettuce', '1 head Butter Lettuce', '1'),
(380, 37, NULL, 'Navel Orange', '1 Navel Orange', '1'),
(381, 37, 'oz', 'Radishes', '3 oz Radishes', '3'),
(382, 37, NULL, 'Scallions', '2 Scallions', '2'),
(383, 37, NULL, '1-Inch Piece Ginger', '1 1-Inch Piece Ginger', '1'),
(384, 37, 'cloves', 'Garlic', '2 cloves Garlic', '2'),
(385, 37, 'Tbsps', 'Coconut Aminos', '2 Tbsps Coconut Aminos', '2'),
(386, 37, 'Tbsp', 'Rice Vinegar', '1 Tbsp Rice Vinegar', '1'),
(387, 37, 'Tbsps', 'Roasted Cashews', '2 Tbsps Roasted Cashews', '2'),
(388, 37, 'tsp', 'Togarashi Seasoning (Chile Pepper, Orange Peel, Sesame Seeds, Ginger, & Seaweed)', '1 tsp Togarashi Seasoning (Chile Pepper, Orange Peel, Sesame Seeds, Ginger, & Seaweed)', '1'),
(389, 37, 'oz', 'Cremini Mushrooms', '4 oz Cremini Mushrooms', '4'),
(390, 37, NULL, 'Red Onion', '1 Red Onion', '1'),
(391, 37, NULL, 'Carrot', '1 Carrot', '1'),
(392, 37, NULL, 'Lime', '1 Lime', '1'),
(393, 38, NULL, 'Grassfed Strip Steaks', '2 Grassfed Strip Steaks', '2'),
(394, 38, 'cup', 'Jasmine Rice', '¾ cup Jasmine Rice', '¾'),
(395, 38, NULL, '1-Inch Piece Ginger', '1 1-Inch Piece Ginger', '1'),
(396, 38, 'cloves', 'Garlic', '2 cloves Garlic', '2'),
(397, 38, 'Tbsps', 'Ponzu Sauce', '2 Tbsps Ponzu Sauce', '2'),
(398, 38, 'Tbsps', 'Soy Sauce', '2 Tbsps Soy Sauce', '2'),
(399, 38, 'tsp', 'Sugar', '1 tsp Sugar', '1'),
(400, 38, 'oz', 'Snow Peas', '4 oz Snow Peas', '4'),
(401, 38, NULL, 'Carrots', '2 Carrots', '2'),
(402, 38, 'head', 'Baby Bok Choy', '1 head Baby Bok Choy', '1'),
(403, 38, NULL, 'Scallions', '2 Scallions', '2'),
(404, 38, 'Tbsp', 'Butter', '1 Tbsp Butter', '1'),
(405, 39, 'cup', 'Jasmine Rice', '¾ cup Jasmine Rice', '¾'),
(406, 39, NULL, 'Shallot', '1 Shallot', '1'),
(407, 39, 'heads', 'Baby Bok Choy', '2 heads Baby Bok Choy', '2'),
(408, 39, NULL, 'Lime', '1 Lime', '1'),
(409, 39, 'oz', 'Radishes', '6 oz Radishes', '6'),
(410, 39, 'Tbsps', 'Ponzu Sauce', '2 Tbsps Ponzu Sauce', '2'),
(411, 39, 'Tbsp', 'Soy Marinade', '1 Tbsp Soy Marinade', '1'),
(412, 39, 'Tbsp', 'Sugar', '1 Tbsp Sugar', '1'),
(413, 39, NULL, 'Grassfed Strip Steaks', '2 Grassfed Strip Steaks', '2'),
(414, 39, 'oz', 'Cremini Mushrooms', '4 oz Cremini Mushrooms', '4'),
(415, 39, NULL, '1-Inch Piece Ginger', '1 1-Inch Piece Ginger', '1'),
(416, 39, 'Tbsps', 'Sweet Chili Sauce', '2 Tbsps Sweet Chili Sauce', '2'),
(417, 40, NULL, 'Boneless, Skinless Chicken Breasts', '2 Boneless, Skinless Chicken Breasts', '2'),
(418, 40, NULL, 'Carrots', '2 Carrots', '2'),
(419, 40, NULL, 'Red Onion', '1 Red Onion', '1'),
(420, 40, 'cloves', 'Garlic', '2 cloves Garlic', '2'),
(421, 40, 'cup', 'French Green Lentils', '½ cup French Green Lentils', '½'),
(422, 40, 'bunch', 'Collard Greens', '1 bunch Collard Greens', '1'),
(423, 40, 'Tbsps', 'Tomato Paste', '2 Tbsps Tomato Paste', '2'),
(424, 40, 'tsp', 'Crushed Red Pepper Flakes', '¼ tsp Crushed Red Pepper Flakes', '¼'),
(425, 40, 'Tbsp', 'Capers', '1 Tbsp Capers', '1'),
(426, 40, 'Tbsp', 'Apple Cider Vinegar', '1 Tbsp Apple Cider Vinegar', '1'),
(427, 40, 'Tbsps', 'Crumbled Goat Cheese', '2 Tbsps Crumbled Goat Cheese', '2'),
(428, 40, 'Tbsp', 'Tuscan Spice Blend (Ground Fennel Seeds, Whole Fennel Seeds, Ground Rosemary, & Ground Sage)', '1 Tbsp Tuscan Spice Blend (Ground Fennel Seeds, Whole Fennel Seeds, Ground Rosemary, & Ground Sage)', '1');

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
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ingredients_image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `recipes`
--

INSERT INTO `recipes` (`id`, `title`, `description`, `servings`, `created_at`, `prep_time`, `ingredients`, `subtitle`, `category_id`, `image`, `ingredients_image`) VALUES
(1, 'Ancho-Orange Chicken', 'Were amping up chicken breasts with a glaze of smoky ancho chile paste and fresh orange juice in this recipe. On the side, roasted carrots and lightly creamy, golden raisin-studded rice perfectly accent the sweetness of the glaze.', 4, '2026-12-09 18:33:04', 30, 11, 'with Kale Rice & Roasted Carrots', 1, 'uploads/images-renamed/ancho-orange-chicken/dish.jpg', 'images-renamed/ancho-orange-chicken/ingredients.png'),
(2, 'Beef Medallions Mushroom Sauce', 'In this easy recipe, inspired by steak Diane an American restaurant classic, were searing beef medallions, then using the fond in the pan to make a rich, bright mushroom sauce for spooning on top. Garlic mashed potatoes and sautéed kale make for delicious, simple sides.', 2, '2026-11-28 19:59:04', 35, 9, 'with Mashed Potatoes', 2, 'uploads/images-renamed/beef-medallions-mushroom-sauce/dish.jpg', NULL),
(3, 'Broccoli & Basil Pesto Sandwiches', 'These Italian focaccia sandwiches are layered with broccoli, three cheeses, and a savory basil, cashew, and pine nut pesto, then baked in the oven to meld all the bright, aromatic flavors. On the side, were serving a refreshing salad of romaine and seasonal clementine, dressed in a creamy dressing made with fresh clementine juice.', 4, '2026-11-28 19:59:04', 25, 14, 'with Romaine & Citrus Salad', 3, 'uploads/images-renamed/broccoli-basil-pesto-sandwiches/dish.jpg', NULL),
(4, 'Broccoli & Mozzarella Calzones', 'These calzones are loaded with melty fresh mozzarella, creamy ricotta, and tender broccoli—balanced by a tangy tomato dipping sauce. For a refreshing side, were tossing crunchy romaine and briny black olives in our take on Caesar dressing.', 4, '2026-11-28 20:13:42', NULL, 12, 'with Caesar Salad', 3, 'uploads/images-renamed/broccoli-mozzarella-calzones/dish.jpg', NULL),
(5, 'Bucatini Alfredo', 'This quick-cooking recipe captures all the deliciously creamy, rich flavor of the classic Italian-American sauce—with the welcome addition of quick-braised broccoli. A dusting of pecorino cheese completes each bowl with a touch of sharpness.', 2, '2026-11-28 19:59:04', NULL, 9, 'with Broccoli', 3, 'uploads/images-renamed/bucatini-alfredo/dish.jpg', NULL),
(6, 'Bucatini & Tomato Sauce', 'Made with petite datterini tomatoes, the sauce for tonight\s bucatini highlights briny olives and capers, hot red pepper flakes, and savory Grana Padano cheese. Were mixing in roasted broccoli for contrasting texture and nutty-sweet flavor.', 2, '2026-11-28 20:11:05', NULL, 10, 'with Roasted Broccoli', 3, 'uploads/images-renamed/bucatini-tomato-sauce/dish.jpg', NULL),
(7, 'Cheesy Enchiladas Rojas', 'Our hearty vegetarian enchiladas are filled with a combination of fragrant, Mexican-spiced rice and sautéed mushrooms and kale. For even more flavor, we\re baking them under a smoky-sweet tomato sauce flavored with ancho chile paste and a layer of melty white cheddar. A dollop of lime-seasoned sour cream adds creamy, cooling balance. (You may receive green curly, dark green lacinato, or red kale.)', 4, '2026-11-28 20:14:01', NULL, 13, 'with Mushrooms & Kale', 3, 'uploads/images-renamed/cheesy-enchiladas-rojas/dish.jpg', NULL),
(8, 'Crispy Fish Sandwiches', 'These sandwiches highlight wild Alaskan pollock—flavored with aromatic seasonings, coated with panko breadcrumbs, and pan-fried for a golden-brown crust. In classic fashion, a tangy, mayo-based tartar sauce perfectly balances the fish.', 4, '2026-11-28 20:28:53', NULL, 10, 'with Tartar Sauce & Roasted Sweet Potato Wedges', 4, 'uploads/images-renamed/crispy-fish-sandwiches/dish.jpg', NULL),
(9, 'General Tso\s Chicken', 'In this quick-cooking spin on a takeout favorite, hoisin sauce, honey, sriracha, and sesame oil lend our chicken the sweet, spicy, and nutty flavors General Tso\s is known for. A light dusting of cornstarch on the chicken just before it hits the pan creates a delicately crispy exterior (and helps it soak up the irresistible sauce later).', 2, '2026-11-28 20:28:53', NULL, 11, 'with Bok Choy & Jasmine Rice', 1, 'uploads/images-renamed/general-tsos-chicken/dish.jpg', NULL),
(10, 'Hoisin-Glazed Pork Chops', 'Delightfully chewy wonton noodles tossed in a nutty, savory sauce are a delicious accompaniment to these pork chops. For depth of flavor, we\re pan-searing the pork chops, then glazing them with barbecue-like hoisin, whose sweetness perfectly matches bites of sautéed carrots in the noodles.', 4, '2026-11-28 20:33:02', NULL, 11, 'with Stir-Fried Vegetables & Wonton Noodles', 5, 'uploads/images-renamed/hoisin-glazed-pork-chops/dish.jpg', NULL),
(11, 'Honey-Butter Barramundi', 'This Middle Eastern recipe pairs crispy barramundi—served in a family-friendly pan sauce of honey and butter—with a medley of winter vegetables. For savory, herby flavor, we/re seasoning the vegetables with za/atar before roasting them.', 4, '2026-11-28 20:33:02', NULL, 11, 'with Za\atar Roasted Vegetables', 4, 'uploads/images-renamed/honey-butter-barramundi/dish.jpg', NULL),
(12, 'Kale & Ricotta Quiche', 'This crowd-pleasing quiche showcases a rich, eggy filling made with ricotta and cream —balanced by hearty sautéed kale. On the side, we\re serving a refreshing salad of crisp romaine and apple, wrapped in a creamy lemon dressing.', 4, '2026-11-28 20:44:22', NULL, 13, 'with Romaine, Apple, & Almond Salad', 3, 'uploads/images-renamed/kale-ricotta-quiche/dish.jpg', NULL),
(13, 'Mexican-Spiced Barramundi', 'This recipe has been approved by Whole30®. To learn more about their guidelines, visit Whole30.com. We\re partnering with Whole30® to bring you the first of eight weeks of delicious recipes. Zesty spiced barramundi is the perfect partner for a salad of roasted sweet potato and kale, marinated in a creamy avocado and citrus dressing to soften the leaves.', 2, '2026-11-28 20:44:22', NULL, 9, 'with Kale, Sweet Potato, & Avocado Salad', 4, 'uploads/images-renamed/mexican-spiced-barramundi/dish.jpg', NULL),
(14, 'Mushroom & Potato Tacos', 'For this hearty vegetarian meal, we\re filling soft flour tortillas with mushrooms and potato—seasoned with a zesty, chorizo-inspired blend, then roasted. A pickled pepper relish lends bright flavor to the tacos, all tied together with a creamy sauce seasoned with the same spices. Our side salad of juicy orange and crunchy romaine rounds out the dish.', 2, '2026-12-09 02:22:27', NULL, 13, 'with Romaine & Orange Salad', 3, 'uploads/images-renamed/mushroom-potato-tacos/dish.jpg', NULL),
(15, 'Parmesan-Crusted Chicken', 'In this simple, seasonal recipe, you\ll coat chicken in a combination of flour, parmesan cheese, and savory spices before pan-searing it. We\re adding more of the same spices to a bright, creamy sauce, perfect for spooning over the chicken and broccoli.', 4, '2026-12-09 04:06:46', NULL, 9, 'with Mashed Sweet Potatoes & Roasted Broccoli', 1, 'uploads/images-renamed/parmesan-crusted-chicken/dish.jpg', NULL),
(16, 'Pimento Cheeseburgers', 'Tonight, the classic cheeseburger gets an easy, Southern-style lift from pimento cheese —a zesty spread made with cheddar, mayo, pickled peppers, and spices. We\re serving our burgers with sweet potato oven fries for a flavorful, seasonal twist on the usual side.', 2, '2026-12-09 17:10:36', NULL, 7, 'with Sweet Potato Oven Fries', 2, 'uploads/images-renamed/pimento-cheeseburgers/dish.jpg', NULL),
(17, 'Pork Chorizo Tacos', 'These tacos get plenty of bold flavor from ground chorizo (a type of spiced pork sausage), cooked into a delightfully saucy filling with cabbage and fresh citrus juices. On the side, we\re livening up roasted potatoes with garlic and Cotija cheese.', 2, '2026-12-09 17:10:36', NULL, 10, 'with Cheesy Roasted Potatoes', 5, 'uploads/images-renamed/pork-chorizo-tacos/dish.jpg', NULL),
(18, 'Roasted Broccoli & Fregola Sarda Salad', 'This Middle Eastern-inspired recipe is brimming with varied flavors and textures. Toasty pearls of pasta, roasted vegetables (seasoned with savory, herby za\atar), crumbled cheese, and chopped almonds all come together in a smooth, nutty dressing.', 2, '2026-12-09 17:10:36', NULL, 11, 'with Hard-Boiled Eggs & Tahini Dressing', 3, 'uploads/images-renamed/roasted-broccoli-fregola-sarda-salad/dish.jpg', NULL),
(19, 'Roasted Brussels Sprout & Freekeh Salad', 'This Mediterranean-inspired grain salad is brimming with varied, vibrant flavors. Nutty freekeh and roasted Brussels sprouts get pops of sweetness from pickled peppers and dates, balanced by briny crumbled Feta. To dollop on top, we\re serving lemon-seasoned yogurt for extra brightness.', 2, '2026-12-09 17:10:36', NULL, 12, 'with Lemon Yogurt & Barrel-Aged Feta', 3, 'uploads/images-renamed/roasted-brussels-sprout-freekeh-salad/dish.jpg', NULL),
(20, 'Roasted Cauliflower Salad', 'Seasonal salads don\t get much more satisfying than this. We/re bringing roasted cauliflower and sautéed kale together with cheesy toasted breadcrumbs and a briny caper-studded dressing. Served on top, soft-boiled eggs add extra richness.', 2, '2026-12-09 17:10:36', NULL, 10, 'with Caper Brown Butter & Parmesan Breadcrumbs', 3, 'uploads/images-renamed/roasted-cauliflower-salad/dish.jpg', NULL),
(21, 'Roasted Chicken & Fall Vegetables', 'For this comforting autumn dinner, we\re seasoning half chickens with the classic flavors of garlic, onion, and smoked paprika, then roasting them along with sweet potatoes and Brussels sprouts. The rich chicken finds delicious contrast in a tart-sweet compote, made simply by cooking fresh cranberries and ginger with a bit of sugar and water.', 4, '2026-12-09 17:10:36', NULL, 9, 'with Cranberry & Ginger Compote', 1, 'uploads/images-renamed/roasted-chicken-fall-vegetables/dish.jpg', NULL),
(22, 'Roasted Pork & Broccoli', 'To elevate the classic savory-sweet pairing, we\re topping roasted pork with sautéed apple in this crowd-pleasing recipe. The pork and a side of broccoli, roasted on the same sheet pan, come together with a rich, warming fontina cheese sauce.', 2, '2026-12-09 17:10:36', NULL, 10, 'with Apple, Cheese Sauce, & Garlic Breadcrumbs', 5, 'uploads/images-renamed/roasted-pork-broccoli/dish.jpg', NULL),
(23, 'Roasted Red Pepper Pasta', 'In this quick-cooking recipe, whole grain pipe rigate gets pops of flavor from sweet roasted piquillo peppers and briny capers—plus a layer of exciting crunch from almonds. It all comes together in a creamy, mildly spicy sauce.', 2, '2026-12-09 17:10:36', NULL, 12, 'with Lemon-Parmesan Broccoli', 3, 'uploads/images-renamed/roasted-red-pepper-pasta/dish.jpg', NULL),
(24, 'Roasted Squash Curry', 'In this recipe, veggie curry gets a unique lift from spaghetti squash—oven-roasted, then broken into pasta-like strands with a fork. We\re finishing our squash and bok choy in a sauce made with fresh aromatics and two well-balanced pantry ingredients: spicy yellow curry paste and cooling coconut milk. A garnish of dried mung beans brings it all together with exciting crunch.', 2, '2026-12-09 17:10:36', NULL, 12, 'with Crispy Mung Beans & Jasmine Rice', 3, 'uploads/images-renamed/roasted-squash-curry/dish.jpg', NULL),
(25, 'Roasted Turkey Breast & Farro-Endive Salad', 'Fall comfort food gets a delicious lift in this recipe. A sweet, toasty compote (simply apple and shallot cooked in brown butter) balances our savory roasted turkey breast. On the side, we\re tossing warm grains with endive—first cooked with a bit of honey and lemon to brighten its mildly bitter flavor.', 2, '2026-12-09 17:10:36', NULL, 10, 'with Brown Butter Apple Compote', 1, 'uploads/images-renamed/roasted-turkey-breast-farro-endive-salad/dish.jpg', NULL),
(26, 'Salmon & Honey-Glazed Carrots', 'This elegant dish gets unique flavor from a prized spice, saffron, used two ways: added to the water used to boil the potatoes and stirred into a creamy yogurt sauce. The bright sauce is delicious spooned over rich salmon, potatoes, and carrots—which get another flavor-packed lift from a glaze of honey and fragrant cumin. Aleppo pepper adds just a hint of spice throughout the dish, balanced by cooling fresh mint.', 2, '2026-12-09 17:10:36', NULL, 11, 'with Lemon-Saffron Yogurt Sauce', 4, 'uploads/images-renamed/salmon-honey-glazed-carrots/dish.jpg', NULL),
(27, 'Seared Chicken & Mashed Potatoes', 'We\re giving seared chicken a lift with a rich pan sauce, made with sweet maple syrup and tangy sherry vinegar. It\s the perfect accompaniment for creamy mashed potatoes and roasted carrots, dressed with a bit more maple syrup.', 2, '2026-12-09 17:10:36', NULL, 7, 'with Maple-Glazed Carrots', 1, 'uploads/images-renamed/seared-chicken-mashed-potatoes/dish.jpg', NULL),
(28, 'Seared Steaks & Garlic Butter', '\"Steak frites,\" or steak with french fries, is classic French bistro fare. Tonight\s steaks get another layer of rich flavor from garlic butter, spooned over them as they cook. Creamy mustard sauce is a perfect match for the rich steaks and hearty oven-roasted fries, while a simple salad adds refreshing contrast. (You may receive crisp romaine or tender butter lettuce.)', 4, '2026-12-09 17:10:36', NULL, 8, 'with Oven Fries', 2, 'uploads/images-renamed/seared-steaks-garlic-butter/dish.jpg', NULL),
(29, 'Shiitake & Hoisin Beef Burgers', 'These Asian-inspired burgers get their irresistible umami flavor from chopped shiitake mushrooms (mixed right into the beef) and a miso-mayo spread. Piled on top, crisp ribbons of bok choy round out the burgers, served with a side of roasted sweet potato wedges.', 4, '2026-12-09 17:10:36', NULL, 10, 'with Miso Mayonnaise & Roasted Sweet Potatoes', 2, 'uploads/images-renamed/shiitake-hoisin-beef-burgers/dish.jpg', NULL),
(30, 'Shrimp Fra Diavolo', 'Tonight\s variation on the beloved Italian-American dish gets its \"devilish\" heat from Calabrian chile paste, mixed into a tangy-sweet tomato sauce. It perfectly coats shrimp, cabbage, and lumaca rigata pasta. A garnish of sliced almonds finishes the dish with contrasting crunch.', 2, '2026-12-09 17:10:36', NULL, 9, 'with Lumaca Rigata Pasta', 4, 'uploads/images-renamed/shrimp-fra-diavolo/dish.jpg', NULL),
(31, 'Smoked Gouda & Mushroom Flatbread', 'For this rustic seasonal meal, we\re topping flatbread—made by rolling out pizza dough until extra-thin—with two kinds of cheeses, including nutty smoked Gouda. Cremini mushrooms add even more irresistibly savory flavor to the flatbread, balanced by a bright, crisp endive and apple salad.', 2, '2026-12-09 17:10:36', NULL, 11, 'with Endive & Apple Salad', 3, 'uploads/images-renamed/smoked-gouda-mushroom-flatbread/dish.jpg', NULL),
(32, 'Spicy Chicken Quesadillas', 'A seasonal salad of striped Chioggia beet, juicy orange, and peanuts is a fresh pairing for these zesty quesadillas. We\re seasoning the chicken filling with both jalapeño pepper and Mexican spices—balanced by a layer of melty white cheddar. Mexican crema brightened up with lime juice is perfect for dipping.', 2, '2026-12-09 17:10:36', NULL, 11, 'with Beet & Orange Salad', 1, 'uploads/images-renamed/spicy-chicken-quesadillas/dish.jpg', NULL),
(33, 'Spicy Pork & Korean Rice Cakes', 'In this crowd-pleasing recipe, a savory and spicy sauce (balanced by a touch of cooling crème fraîche) brings together ground pork, bok choy, and aromatics. We\re mixing in delightfully chewy tteok, or rice cakes—a staple of Korean cuisine.', 4, '2026-12-09 17:10:36', NULL, 10, 'with Bok Choy', 5, 'uploads/images-renamed/spicy-pork-korean-rice-cakes/dish.jpg', NULL),
(34, 'Sweet & Sour Vegetable Stir-Fry', 'Two kinds of citrus—seasonal orange and lemon—give the sauce for our stir-fried vegetables its irresistible sweet-sour balance. The carrots, celery, and bok choy perfectly contrast a rich fried egg and fluffy, radish-studded white rice.', 2, '2026-12-09 17:10:36', NULL, 14, 'with Fried Eggs & Peanuts', 3, 'uploads/images-renamed/sweet-sour-vegetable-stir-fry/dish.jpg', NULL),
(35, 'Thai Curry Chicken', 'In tonight\s dish, the spicy and aromatic flavors of yellow curry paste—a Thai staple— shine through a lightly sweet coconut milk broth. Sautéed chicken, carrots, and bok choy give the curry plenty of hearty texture, while fluffy rice eagerly soaks up all the complex flavors. (Chefs, this curry paste packs a punch of heat, so be sure to use only as much as you\'d like!)', 2, '2026-12-09 17:10:36', NULL, 9, 'with Carrots & Bok Choy', 1, 'uploads/images-renamed/thai-curry-chicken/dish.jpg', NULL),
(36, 'Tilapia & Black Lentil Salad', 'In this dish, we\'re putting a twist on Italian gremolata: adding pickled peppers to the classic parsley, garlic, and lemon condiment. The bright, tangy flavors perk up a hearty salad of black lentils and roasted broccoli. We\re also using lemon juice as the base for an easy pan sauce to serve over our seared tilapia.', 2, '2026-12-09 17:10:36', NULL, 9, 'with Lemon Pan Sauce', 4, 'uploads/images-renamed/tilapia-black-lentil-salad/dish.jpg', NULL),
(37, 'Togarashi Chicken Lettuce Cups', 'This recipe has been approved by Whole30®. To learn more about their guidelines, visit Whole30.com. We\re partnering with Whole30® to bring you the first of eight weeks of delicious recipes. These chicken lettuce cups get their dynamic flavor from togarashi seasoning—a staple of Japanese cuisine. Juicy bites of orange add more bright flavor and color.', 2, '2026-12-09 17:10:36', NULL, 15, 'with Orange & Radishes', 1, 'uploads/images-renamed/togarashi-chicken-lettuce-cups/dish.jpg', NULL),
(38, 'Top Chef Ginger-Marinated Grassfed Steaks', 'In this recipe—inspired by our Quickfire Challenge from Top Chef Season 15 on Bravo—we\re marinating grassfed steaks in fresh ginger, soy sauce, and citrusy ponzu sauce. The extra marinade transforms into an easy pan sauce, which adds punchy flavor to the steaks and a side of jasmine rice.', 2, '2026-12-09 17:10:36', NULL, 12, 'with Stir-Fried Vegetables & Jasmine Rice', 2, 'uploads/images-renamed/top-chef-ginger-marinated-grassfed-steaks/dish.jpg', NULL),
(39, 'Top Chef Seared Grassfed Steaks', 'In this recipe, inspired by our Quickfire Challenge from Top Chef Season 15 on Bravo, simple grassfed steaks and rice get a sweet, tart, and spicy lift from glazed mushrooms and bok choy. Sliced radishes, softened a bit with lime juice, finish the dish off with subtle crunch.', 4, '2026-12-09 17:10:36', NULL, 12, 'with Sweet Chili-Glazed Vegetables', 2, 'uploads/images-renamed/top-chef-seared-grassfed-steaks/dish.jpg', NULL),
(40, 'Tuscan Chicken & Green Lentil Stew', 'In this comforting cold-weather recipe, we\re serving Tuscan-spiced chicken over tender green lentils and vegetables cooked in a light, savory tomato broth. Capers and crushed red pepper add briny flavor and a touch of heat to cut through the rich, earthy stew. (Chefs, rinsing the lentils after cooking removes excess starch, resulting in a more delicate flavor.)', 2, '2026-12-09 17:10:36', NULL, 12, 'with Goat Cheese', 1, 'uploads/images-renamed/tuscan-chicken-green-lentil-stew/dish.jpg', NULL);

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
(55, 10, 4, 'uploads/images-renamed/hoisin-glazed-pork-chops/step-4.jpg', 'Make the sauce', 'While the pork chops cook, in a bowl, whisk together the soy sauce, tahini, vinegar, and as much of the sambal oelek as you\d like, depending on how spicy you\d like the dish to be. Season with salt and pepper to taste.'),
(56, 10, 5, 'uploads/images-renamed/hoisin-glazed-pork-chops/step-5.jpg', 'Cook the noodles', 'While the pork chops continue to cook, using your hands, carefully separate the noodles and add to the pot of boiling water; cook, stirring occasionally, 2 to 4 minutes, or until tender. Turn off the heat. Drain thoroughly and return to the pot.'),
(57, 10, 6, 'uploads/images-renamed/hoisin-glazed-pork-chops/step-6.jpg', 'Finish the noodles & serve your dish', 'Add the cooked vegetables, sauce, and ¼ cup of water to the pot of cooked noodles. Cook on medium-high, stirring constantly, 30 seconds to 1 minute, or until thoroughly combined. Turn off the heat. Season with salt and pepper to taste. Serve the finished noodles topped with the glazed pork chops (including any glaze from the pan). Garnish with the sliced chives. Enjoy!'),
(58, 11, 1, 'uploads/images-renamed/honey-butter-barramundi/step-1.jpg', 'Prepare the ingredients', 'Remove the honey from the refrigerator to bring to room temperature. Place an oven rack in the center of the oven, then preheat to 450°F. Wash and dry the fresh produce. Halve the potatoes lengthwise; cut crosswise into 1/4-inch pieces. Peel the carrots; halve lengthwise, then cut crosswise into 1/2-inch pieces. Cut off and discard the ends of the radishes; quarter lengthwise, then halve crosswise. Quarter and deseed the lemon. Peel and finely chop the garlic; using the flat side of your knife, smash until it resembles a paste (or use a zester). Roughly chop the parsley leaves and stems.'),
(59, 11, 2, 'uploads/images-renamed/honey-butter-barramundi/step-2.jpg', 'Roast the vegetables', 'Place the sliced potatoes and carrot pieces on a sheet pan. Drizzle with 1 tablespoon of olive oil; season with salt, pepper, and the za\atar seasoning. Toss to coat. Arrange in an even layer on one side of the sheet pan. Roast 12 to 14 minutes, or until lightly browned. Leaving the oven on, remove from the oven. Place the radish pieces in a bowl. Drizzle with olive oil and season with salt and pepper; toss to coat. Carefully arrange on the other side of the sheet pan. Roast 10 to 12 minutes, or until tender when pierced with a fork. Remove from the oven. Evenly top with the juice of 2 lemon wedges.'),
(60, 11, 3, 'uploads/images-renamed/honey-butter-barramundi/step-3.jpg', 'Make the yogurt sauce', 'While the vegetables roast, in a bowl, combine the yogurt, the juice of the remaining lemon wedges, 1 tablespoon of olive oil, and as much of the garlic paste as you\d like. Drizzle with olive oil and season with salt and pepper to taste.'),
(61, 11, 4, 'uploads/images-renamed/honey-butter-barramundi/step-4.jpg', 'Cook the fish', 'Once the vegetables have roasted for about 10 minutes, pat the fish fillets dry with paper towels; season with salt and pepper on both sides. In a large pan (nonstick, if you have one), heat 1 tablespoon of olive oil on medium-high until hot. Add the seasoned fillets, skin side down. Cook 4 to 6 minutes on the first side, or until lightly browned. Flip and add the butter. Cook, frequently spooning the butter over the fillets, 2 to 3 minutes, or until the fish is cooked through. Leaving the melted butter and any browned bits (or fond) in the pan, transfer the cooked fillets to a plate.'),
(62, 11, 5, 'uploads/images-renamed/honey-butter-barramundi/step-5.jpg', 'Make the pan sauce', 'Add the honey (kneading the packet before opening) and 2 tablespoons of water to the pan of melted butter (be careful, as the liquid may splatter). Cook on medium-high, stirring frequently and scraping up any fond, 30 seconds to 1 minute, or until slightly thickened. Turn off the heat and season with salt and pepper to taste.'),
(63, 11, 6, 'uploads/images-renamed/honey-butter-barramundi/step-6.jpg', 'Serve your dish', 'Serve the cooked fish fillets and roasted vegetables with the yogurt sauce on the side. Top the fish with the pan sauce. Garnish with the chopped parsley. Enjoy!'),
(64, 12, 1, 'uploads/images-renamed/kale-ricotta-quiche/step-1.jpg', 'Prepare the ingredients', 'Preheat the oven to 425°F. Wash and dry the fresh produce. Peel and roughly chop the garlic. Peel and thinly slice the shallot. Remove and discard the stems of the kale; roughly chop the leaves. Quarter and deseed the lemon.'),
(65, 12, 2, 'uploads/images-renamed/kale-ricotta-quiche/step-2.jpg', 'Cook the kale', 'In a large pan, heat 2 teaspoons of olive oil on medium-high until hot. Add the chopped garlic and sliced shallot; season with salt and pepper. Cook, stirring occasionally, 1 to 2 minutes, or until softened and fragrant. Add the chopped kale, heavy cream (shaking the bottle just before opening), and 1/4 cup of water; season with salt and pepper. Cook, stirring occasionally, 4 to 5 minutes, or until the kale has wilted and most of the liquid has cooked off. Turn off the heat. Season with salt and pepper to taste.'),
(66, 12, 3, 'uploads/images-renamed/kale-ricotta-quiche/step-3.jpg', 'Make the filling', 'Crack the eggs into a large bowl. Add the ricotta cheese, the juice of 1 lemon wedge, and the spice blend; season with salt and pepper. Whisk to thoroughly combine. Stir in the cooked kale.'),
(67, 12, 4, 'uploads/images-renamed/kale-ricotta-quiche/step-4.jpg', 'Assemble & bake the quiche', 'Place the pie crust on a sheet pan, leaving it in its tin. Carefully pour the filling into the crust; season with salt and pepper. Bake 24 to 26 minutes, or until the crust is browned and the filling is set and cooked through. Remove from the oven. Let stand for at least 5 minutes before serving.'),
(68, 12, 5, 'uploads/images-renamed/kale-ricotta-quiche/step-5.jpg', 'Prepare the remaining ingredients', 'While the quiche bakes, quarter and core the apple; thinly slice lengthwise. Place in a bowl and top with the juice of 1 lemon wedge to prevent browning. Cut off and discard the root end of the lettuce; roughly chop the leaves. To make the dressing, in a large bowl, combine the crème fraîche, the juice of the remaining lemon wedges, and a drizzle of olive oil. Season with salt and pepper to taste.'),
(69, 12, 6, 'uploads/images-renamed/kale-ricotta-quiche/step-6.jpg', 'Make the salad & serve your dish', 'Just before serving, add the sliced apple and chopped lettuce to the bowl of dressing. Toss to combine; season with salt and pepper to taste. Serve the baked quiche with the salad on the side. Garnish the salad with the almonds. Enjoy!'),
(70, 13, 1, 'uploads/images-renamed/mexican-spiced-barramundi/step-1.jpg', 'Prepare & roast the sweet potato', 'Place an oven rack in the center of the oven, then preheat to 450°F. Wash and dry the fresh produce. Medium dice the sweet potato. Place on a sheet pan. Drizzle with olive oil and season with salt and pepper; toss to coat. Arrange in an even layer. Roast 20 to 22 minutes, or until browned and tender when pierced with a fork. Remove from the oven.'),
(71, 13, 2, 'uploads/images-renamed/mexican-spiced-barramundi/step-2.jpg', 'Prepare the remaining ingredients', 'While the sweet potato roasts, remove and discard the stems of the kale; finely chop the leaves and place in a large bowl. Using a peeler, remove the green rind of the lime, avoiding the white pith; mince to get 1 teaspoon of zest (or use a zester). Quarter the lime. Halve the orange; squeeze the juice into a bowl, straining out any seeds. Peel and finely chop the garlic; using the flat side of your knife, smash until it resembles a paste (or use a zester). Halve and pit the avocado.'),
(72, 13, 3, 'uploads/images-renamed/mexican-spiced-barramundi/step-3.jpg', 'Make the dressing & marinate the kale', 'Scoop the flesh of half the avocado into the bowl of orange juice. Add the lime zest, the juice of 2 lime wedges, as much of the garlic paste as you\d like, and 1 tablespoon of olive oil. Mash and whisk until smooth; season with salt and pepper. Add the dressing to the bowl of chopped kale. Using your hands, massage the dressing into the kale for 1 to 2 minutes, or until the leaves have softened slightly. Set aside to marinate, stirring occasionally, for at least 10 minutes.'),
(73, 13, 4, 'uploads/images-renamed/mexican-spiced-barramundi/step-4.jpg', 'Toast the pepitas', 'While the kale marinates, heat a large pan (nonstick, if you have one) on medium-high until hot. Add the pepitas and toast, stirring frequently, 1 to 2 minutes, or until lightly browned and fragrant. Transfer to a plate. Wipe out the pan.'),
(74, 13, 5, 'uploads/images-renamed/mexican-spiced-barramundi/step-5.jpg', 'Season & cook the fish', 'Pat the fish fillets dry with paper towels. Season on both sides with salt, pepper, and the spice blend. In the same pan, heat 2 teaspoons of olive oil on medium-high until hot. Add the seasoned fillets, skin side down. Cook 4 to 6 minutes on the first side, or until the skin is crispy. Flip and cook 1 to 3 minutes, or until cooked through. Transfer to a plate.'),
(75, 13, 6, 'uploads/images-renamed/mexican-spiced-barramundi/step-6.jpg', 'Finish the salad & serve your dish', 'Medium dice the remaining avocado half. Add the roasted sweet potato, diced avocado, and toasted pepitas to the bowl of marinated kale. Gently toss to combine; season with salt and pepper to taste. Serve the cooked fish over the finished salad, with the remaining lime wedges on the side. Enjoy!'),
(76, 14, 1, 'uploads/images-renamed/mushroom-potato-tacos/step-1.jpg', 'Prepare & roast the vegetables', 'Preheat the oven to 450°F. Wash and dry the fresh produce. Quarter the mushrooms. Quarter the potatoes lengthwise, then cut crosswise into 1/2-inch pieces. Place the vegetables on a sheet pan. Drizzle with olive oil and season with salt, pepper, and 3/4 of the spice blend; toss to coat. Arrange in an even layer. Roast 21 to 23 minutes, or until browned and tender when pierced with a fork. Remove from the oven.'),
(77, 14, 2, 'uploads/images-renamed/mushroom-potato-tacos/step-2.jpg', 'Prepare the remaining ingredients', 'While the vegetables roast, roughly chop the piquante peppers. Peel and small dice the shallot. Cut off and discard the root end of the lettuce; roughly chop the leaves. Peel and medium dice the orange. Cut off and discard the ends of the radishes; halve lengthwise, then thinly slice crosswise. Roughly chop the jalapeño pepper; thoroughly wash your hands and cutting board immediately after handling. In a bowl, combine the sour cream, a drizzle of olive oil, and as much of the remaining spice blend as you\d like (you may have extra). Season with salt and pepper to taste.'),
(78, 14, 3, 'uploads/images-renamed/mushroom-potato-tacos/step-3.jpg', 'Warm the tortillas', 'While the vegetables continue to roast, place the tortillas on a large piece of aluminum foil. Tightly wrap to seal. Place directly onto the oven rack and warm 5 to 7 minutes, or until heated through and pliable. Transfer to a work surface and carefully unwrap.'),
(79, 14, 4, 'uploads/images-renamed/mushroom-potato-tacos/step-4.jpg', 'Make the pepper relish', 'While the tortillas warm, in a medium bowl, combine the chopped piquante peppers, diced shallot, half the vinegar, and as much of the chopped jalapeño pepper as you\d like, depending on how spicy you\d like the dish to be. Drizzle with olive oil and season with salt and pepper to taste.'),
(80, 14, 5, 'uploads/images-renamed/mushroom-potato-tacos/step-5.jpg', 'Make the salad', 'While the tortillas continue to warm, in a medium bowl, combine the chopped lettuce, diced orange, sliced radishes, peanuts, and remaining vinegar. Drizzle with olive oil and season with salt and pepper to taste.'),
(81, 14, 6, 'uploads/images-renamed/mushroom-potato-tacos/step-6.jpg', 'Assemble the tacos & serve your dish', 'Spread a layer of the seasoned sour cream onto the warmed tortillas. Top with the roasted vegetables and pepper relish. Serve the tacos with the salad on the side. Enjoy!'),
(82, 15, 1, 'uploads/images-renamed/parmesan-crusted-chicken/step-1.jpg', 'Prepare the ingredients', 'Place an oven rack in the center of the oven, then preheat to 450°F. Heat a medium pot of salted water to boiling on high. Wash and dry the fresh produce. Cut off and discard the bottom 1/2 inch of the broccoli stem; cut the broccoli into small pieces, keeping the florets intact. Quarter and deseed the lemon. Peel and medium dice the sweet potatoes.'),
(83, 15, 2, 'uploads/images-renamed/parmesan-crusted-chicken/step-2.jpg', 'Roast the broccoli', 'Place the broccoli pieces on a sheet pan. Drizzle with olive oil and season with salt and pepper; toss to coat. Arrange in an even layer. Roast 16 to 18 minutes, or until browned and tender when pierced with a fork. Remove from the oven. Evenly top with the juice of 2 lemon wedges.'),
(84, 15, 3, 'uploads/images-renamed/parmesan-crusted-chicken/step-3.jpg', 'Cook & mash the sweet potatoes', 'While the broccoli roasts, add the diced sweet potatoes to the pot of boiling water. Cook 14 to 16 minutes, or until tender when pierced with a fork. Turn off the heat. Drain thoroughly and return to the pot. Add the butter and a drizzle of olive oil. Using a fork, mash to your desired consistency; season with salt and pepper to taste. Cover to keep warm.'),
(85, 15, 4, 'uploads/images-renamed/parmesan-crusted-chicken/step-4.jpg', 'Coat the chicken', 'While the sweet potatoes cook, on a large plate, combine the flour, half the cheese, and all but a pinch of the spice blend; season with salt and pepper. Pat the chicken dry with paper towels; season with salt and pepper on both sides. Working one piece at a time, thoroughly coat the seasoned chicken in the flour mixture (tapping off any excess). Transfer to a separate plate.'),
(86, 15, 5, 'uploads/images-renamed/parmesan-crusted-chicken/step-5.jpg', 'Cook the chicken', 'While the sweet potatoes continue to cook, in a large pan (nonstick, if you have one), heat 2 teaspoons of olive oil on medium-high until hot. Add the coated chicken and cook 5 to 7 minutes per side, or until golden brown and cooked through. Turn off the heat.'),
(87, 15, 6, 'uploads/images-renamed/parmesan-crusted-chicken/step-6.jpg', 'Make the sauce & serve your dish', 'While the chicken cooks, in a bowl, combine the mayonnaise, remaining spice blend, and the juice of the remaining lemon wedges; season with salt and pepper to taste. Serve the cooked chicken, roasted broccoli, and mashed sweet potatoes with the sauce on the side. Garnish the chicken with the remaining cheese. Enjoy!'),
(88, 16, 1, 'uploads/images-renamed/pimento-cheeseburgers/step-1.jpg', 'Prepare & roast the sweet potato', 'Place an oven rack in the center of the oven, then preheat to 450°F. Wash and dry the fresh produce. Cut the sweet potato lengthwise into 1-inch wedges. Transfer to a sheet pan. Drizzle with olive oil and season with salt and pepper; toss to coat. Arrange in an even layer, skin side down. Roast 21 to 23 minutes, or until browned and tender when pierced with a fork. Set aside in a warm place.'),
(89, 16, 2, 'uploads/images-renamed/pimento-cheeseburgers/step-2.jpg', 'Prepare the remaining ingredients', 'While the sweet potato roasts, grate the cheese on the large side of a box grater. Place in a medium bowl. Finely chop the peppers. Halve the buns.'),
(90, 16, 3, 'uploads/images-renamed/pimento-cheeseburgers/step-3.jpg', 'Make the pimento cheese', 'While the sweet potato continues to roast, add the mayonnaise, spice blend, and peppers to the bowl of cheese. Stir to thoroughly combine; season with salt and pepper to taste.'),
(91, 16, 4, 'uploads/images-renamed/pimento-cheeseburgers/step-4.jpg', 'Form & cook the patties', 'While the sweet potato continues to roast, place the ground beef in a bowl; season with salt and pepper. Gently mix to incorporate. Using your hands, form the mixture into two ¾-inch-thick patties; transfer to a plate. In a medium pan (nonstick, if you have one), heat 1 teaspoon of olive oil on medium-high until hot. Add the patties and cook 3 to 4 minutes per side for medium-rare, or until browned and cooked to your desired degree of doneness. Leaving any browned bits (or fond) in the pan, transfer to a plate.'),
(92, 16, 5, 'uploads/images-renamed/pimento-cheeseburgers/step-5.jpg', 'Toast the buns', 'While the sweet potato continues to roast, add the buns, cut side down, to the pan of reserved fond. Toast on medium-high 30 seconds to 1 minute, or until lightly browned. Transfer to a work surface.'),
(93, 16, 6, 'uploads/images-renamed/pimento-cheeseburgers/step-6.jpg', 'Assemble the burgers & plate your dish', 'Divide half the pimento cheese between the bottoms of the toasted buns. Top with the cooked patties and remaining pimento cheese. Complete the burgers with the bun tops. Divide the burgers and roasted sweet potato between 2 dishes. Enjoy!'),
(94, 17, 1, 'uploads/images-renamed/pork-chorizo-tacos/step-1.jpg', 'Prepare & roast the potatoes', 'Preheat the oven to 450°F. Wash and dry the fresh produce. Halve the potatoes lengthwise, then cut crosswise into 1/4-inch pieces. Place on a sheet pan. Drizzle with olive oil and season with salt and pepper; toss to coat. Arrange in an even layer. Roast 22 to 24 minutes, or until browned and tender when pierced with a fork. Carefully transfer to a large bowl.'),
(95, 17, 2, 'uploads/images-renamed/pork-chorizo-tacos/step-2.jpg', 'Prepare the remaining ingredients', 'While the potatoes roast, cut out and discard the core of the cabbage; thinly slice the leaves. Halve the orange; squeeze the juice into a bowl, straining out any seeds. Cut off and discard the ends of the radishes; halve lengthwise, then thinly slice crosswise. Peel and finely chop the garlic; using the flat side of your knife, smash until it resembles a paste (or use a zester). Quarter the lime. In a bowl, combine the crème fraîche and the juice of 1 lime wedge. Drizzle with olive oil and season with salt and pepper to taste.'),
(96, 17, 3, 'uploads/images-renamed/pork-chorizo-tacos/step-3.jpg', 'Make the filling', 'While the potatoes continue to roast, in a medium pan, heat 2 teaspoons of olive oil on medium-high until hot. Add the ground chorizo; season with salt and pepper. Cook, frequently breaking the meat apart with a spoon, 3 to 5 minutes, or until browned. Add the sliced cabbage; season with salt and pepper. Cook, stirring occasionally, 2 to 3 minutes, or until slightly softened. Add the orange juice and 1/2 cup of water; season with salt and pepper. Cook, stirring occasionally, 6 to 7 minutes, or until the cabbage has softened and the chorizo is cooked through. Turn off the heat and stir in the juice of 2 lime wedges; season with salt and pepper to taste.'),
(97, 17, 4, 'uploads/images-renamed/pork-chorizo-tacos/step-4.jpg', 'Warm the tortillas & season the radishes', 'While the filling cooks, place the tortillas on a large piece of aluminum foil and tightly wrap to seal. Place directly onto the oven rack and warm 5 to 7 minutes, or until heated through and pliable. Transfer to a work surface and carefully unwrap. While the tortillas warm, in a bowl, combine the sliced radishes and the juice of the remaining lime wedge. Drizzle with olive oil and season with salt and pepper.'),
(98, 17, 5, 'uploads/images-renamed/pork-chorizo-tacos/step-5.jpg', 'Finish the potatoes', 'While the tortillas continue to warm, add the cheese and as much of the garlic paste as you\d like to the bowl of roasted potatoes. Stir to coat; season with salt and pepper to taste.'),
(99, 17, 6, 'uploads/images-renamed/pork-chorizo-tacos/step-6.jpg', 'Assemble the tacos & serve your dish', 'Divide the filling, seasoned radishes, and lime crème fraîche among the warmed tortillas. Serve the tacos with the finished potatoes on the side. Enjoy!'),
(100, 18, 1, 'uploads/images-renamed/roasted-broccoli-fregola-sarda-salad/step-1.jpg', 'Prepare & roast the vegetables', 'Place an oven rack in the center of the oven, then preheat to 450°F. Heat a medium pot of salted water to boiling on high. Heat a small pot of water to boiling on high. Wash and dry the fresh produce. Cut off and discard the bottom 1/2 inch of the broccoli stem; cut the broccoli into small pieces, keeping the florets intact. Peel and thinly slice the onion. Place the vegetables on a sheet pan. Drizzle with olive oil and season with salt, pepper, and the za\atar seasoning; toss to coat. Arrange in an even layer. Roast 20 to 22 minutes, or until browned and tender when pierced with a fork. Remove from the oven.'),
(101, 18, 2, 'uploads/images-renamed/roasted-broccoli-fregola-sarda-salad/step-2.jpg', 'Prepare the remaining ingredients', 'While the vegetables roast, quarter and deseed the lemon. Peel and finely chop the garlic; using the flat side of your knife, smash until it resembles a paste (or use a zester). Roughly chop the almonds. Using a fork, crumble the cheese into small pieces. Pick the mint leaves off the stems; discard the stems.'),
(102, 18, 3, 'uploads/images-renamed/roasted-broccoli-fregola-sarda-salad/step-3.jpg', 'Cook the pasta', 'While the vegetables continue to roast, add the pasta to the medium pot of boiling water and cook 14 to 16 minutes, or until tender. Turn off the heat. Drain thoroughly and return to the pot.'),
(103, 18, 4, 'uploads/images-renamed/roasted-broccoli-fregola-sarda-salad/step-4.jpg', 'Cook & peel the eggs', 'While the pasta cooks, carefully add the eggs to the small pot of boiling water and cook for exactly 9 minutes. Drain and rinse under cold water for 30 seconds to 1 minute to stop the cooking process. When cool enough to handle, carefully peel the cooked eggs. Transfer to a cutting board and thinly slice into rounds; season with salt and pepper.'),
(104, 18, 5, 'uploads/images-renamed/roasted-broccoli-fregola-sarda-salad/step-5.jpg', 'Make the dressing', 'While the eggs cook, in a bowl, whisk together the tahini, the juice of all 4 lemon wedges, 2 tablespoons of water, and as much of the garlic paste as you\d like. Slowly whisk in 2 tablespoons of olive oil until well combined; season with salt and pepper to taste.'),
(105, 18, 6, 'uploads/images-renamed/roasted-broccoli-fregola-sarda-salad/step-6.jpg', 'Finish & serve your dish', 'Add the roasted vegetables, chopped almonds, crumbled cheese, dressing, and a drizzle of olive oil to the pot of cooked pasta. Stir to combine; season with salt and pepper to taste. Serve the finished salad topped with the seasoned eggs and a drizzle of olive oil. Garnish with the mint leaves (tearing just before adding). Enjoy!'),
(106, 19, 1, 'uploads/images-renamed/roasted-brussels-sprout-freekeh-salad/step-1.jpg', 'Prepare & roast the vegetables', 'Place an oven rack in the center of the oven, then preheat to 450°F. Heat a medium pot of salted water to boiling on high. Line a sheet pan with aluminum foil. Wash and dry the fresh produce. Cut off and discard the stem ends of the Brussels sprouts; halve lengthwise. Peel the carrots; halve lengthwise, then cut crosswise into 1-inch pieces. Place the vegetables on the sheet pan. Drizzle with olive oil and season with salt and pepper; toss to coat. Arrange in an even layer. Roast 14 to 16 minutes, or until browned and tender when pierced with a fork. Remove from the oven.'),
(107, 19, 2, 'uploads/images-renamed/roasted-brussels-sprout-freekeh-salad/step-2.jpg', 'Cook the freekeh', 'While the vegetables roast, peel 1 garlic clove; using the flat side of your knife, gently smash to flatten. Add the smashed garlic and freekeh to the pot of boiling water. Cook, uncovered, 20 to 22 minutes, or until tender. Turn off the heat. Drain thoroughly and return to the pot.'),
(108, 19, 3, 'uploads/images-renamed/roasted-brussels-sprout-freekeh-salad/step-3.jpg', 'Prepare the remaining ingredients', 'While the freekeh cooks, using a peeler, remove the yellow rind of the lemon, avoiding the white pith; mince the rind to get 2 teaspoons of zest (or use a zester). Quarter and deseed the lemon. Peel and finely chop the remaining garlic clove; using the flat side of your knife, smash until it resembles a paste (or use a zester). Roughly chop the almonds. Pit and roughly chop the dates. Pick the mint leaves off the stems; discard the stems.'),
(109, 19, 4, 'uploads/images-renamed/roasted-brussels-sprout-freekeh-salad/step-4.jpg', 'Make the lemon yogurt', 'While the freekeh continues to cook, in a bowl, combine the yogurt, lemon zest, the juice of 1 lemon wedge, and as much of the garlic paste as you\d like. Drizzle with olive oil and season with salt and pepper to taste.'),
(110, 19, 5, 'uploads/images-renamed/roasted-brussels-sprout-freekeh-salad/step-5.jpg', 'Finish the salad', 'To the pot of cooked freekeh, add the peppers, chopped almonds and dates, roasted vegetables, the juice of the remaining lemon wedges, half the mint leaves (tearing just before adding), and as much of the red pepper flakes as you\d like, depending on how spicy you\d like the dish to be. Drizzle with olive oil and stir to combine. Season with salt and pepper to taste.'),
(111, 19, 6, 'uploads/images-renamed/roasted-brussels-sprout-freekeh-salad/step-6.jpg', 'Serve your dish', 'Serve the finished salad with the lemon yogurt on the side. Garnish the salad with the cheese (crumbling before adding), remaining mint leaves (tearing just before adding), and a drizzle of olive oil. Enjoy!'),
(112, 20, 1, 'uploads/images-renamed/roasted-cauliflower-salad/step-1.jpg', 'Prepare & roast the cauliflower', 'Place an oven rack in the center of the oven, then preheat to 450°F. Heat a small pot of water to boiling on high. Wash and dry the fresh produce. Cut out and discard the core of the cauliflower; cut into small pieces. Place on a sheet pan. Drizzle with olive oil and season with salt and pepper; toss to coat. Arrange in an even layer. Roast 22 to 24 minutes, or until lightly browned and tender when pierced with a fork. Carefully transfer to a large bowl.'),
(113, 20, 2, 'uploads/images-renamed/roasted-cauliflower-salad/step-2.jpg', 'Prepare the remaining ingredients', 'While the cauliflower roasts, peel and thinly slice the shallot. Peel and roughly chop the garlic. Remove and discard the stems of the kale; roughly chop. Using a peeler, remove the yellow rind of the lemon, avoiding the white pith; mince the rind to get 2 teaspoons of zest (or use a zester). Quarter and deseed the lemon.'),
(114, 20, 3, 'uploads/images-renamed/roasted-cauliflower-salad/step-3.jpg', 'Cook & peel the eggs', 'While the cauliflower continues to roast, carefully add the eggs to the pot of boiling water and cook for exactly 7 minutes. Drain and rinse under cold water for 30 seconds to 1 minute to stop the cooking process. When cool enough to handle, carefully peel the cooked eggs.'),
(115, 20, 4, 'uploads/images-renamed/roasted-cauliflower-salad/step-4.jpg', 'Make the parmesan breadcrumbs', 'While the eggs cook, in a medium pan (nonstick, if you have one), heat 2 teaspoons of olive oil on medium-high until hot. Add the breadcrumbs; season with salt and pepper. Toast, stirring frequently, 2 to 4 minutes, or until lightly browned. Transfer to a bowl and stir in the cheese; season with salt and pepper to taste. Wipe out the pan.'),
(116, 20, 5, 'uploads/images-renamed/roasted-cauliflower-salad/step-5.jpg', 'Cook the kale', 'In the same pan, heat 1 tablespoon of olive oil on medium-high until hot. Add the sliced shallot and chopped garlic; season with salt and pepper. Cook, stirring frequently, 1 to 2 minutes, or until softened. Add the chopped kale and ¼ cup of water; season with salt and pepper. Cook, stirring occasionally, 3 to 4 minutes, or until the kale has wilted and the water has cooked off. Turn off the heat. Stir in the lemon zest. Transfer to the bowl of roasted cauliflower. Gently stir to combine; season with salt and pepper to taste. Wipe out the pan.'),
(117, 20, 6, 'uploads/images-renamed/roasted-cauliflower-salad/step-6.jpg', 'Make the brown butter & plate your dish', 'In the same pan, heat the butter on medium-high until melted. Cook, stirring frequently and swirling the pan, 1 to 2 minutes, or until browned and nuttily fragrant. (Be careful not to overcook, as the butter can burn easily.) Turn off the heat. Stir in the capers and the juice of all 4 lemon wedges; season with salt and pepper to taste. Top the finished cauliflower and kale with the brown butter, parmesan breadcrumbs, and peeled eggs; season the eggs with salt and pepper. Enjoy!'),
(118, 21, 1, 'uploads/images-renamed/roasted-chicken-fall-vegetables/step-1.jpg', 'Roast the chicken', 'Preheat the oven to 450°F. Line a sheet pan with aluminum foil. Pat the chicken dry with paper towels and place on the foil. Season on both sides with salt, pepper, and the spice blend. Drizzle with olive oil and turn to coat; arrange skin side up. Roast 36 to 38 minutes, or until browned and cooked through. (An instant-read thermometer inserted into the thickest part of the thigh should register 165ºF.) Reserving any drippings on the sheet pan, transfer to a cutting board and let rest for at least 5 minutes.'),
(119, 21, 2, 'uploads/images-renamed/roasted-chicken-fall-vegetables/step-2.jpg', 'Prepare the ingredients', 'While the chicken roasts, wash and dry the fresh produce. Medium dice the sweet potatoes. Cut off and discard the ends of the Brussels sprouts; halve lengthwise.'),
(120, 21, 3, 'uploads/images-renamed/roasted-chicken-fall-vegetables/step-3.jpg', 'Roast the vegetables', 'While the chicken continues to roast, place the sweet potatoes and Brussels sprouts on a separate sheet pan. Drizzle with olive oil and season with salt and pepper; toss to coat. Arrange in an even layer. Roast, stirring halfway through, 24 to 26 minutes, or until lightly browned and tender when pierced with a fork. Remove from the oven and top with the vinegar; carefully stir to coat. Set aside in a warm place.'),
(121, 21, 4, 'uploads/images-renamed/roasted-chicken-fall-vegetables/step-4.jpg', 'Prepare the remaining ingredients', 'While the vegetables roast, peel and finely chop the ginger. Roughly chop the walnuts.'),
(122, 21, 5, 'uploads/images-renamed/roasted-chicken-fall-vegetables/step-5.jpg', 'Make the compote', 'While the vegetables continue to roast, in a small saucepan, combine the cranberries, sugar, ginger, and 1/4 cup of water; season with salt and pepper. Heat to boiling on high. Once boiling, reduce the heat to medium-high. Cook, stirring occasionally, 4 to 6 minutes, or until thickened and the cranberries are mostly broken down; season with salt and pepper to taste. Transfer to a serving dish.'),
(123, 21, 6, 'uploads/images-renamed/roasted-chicken-fall-vegetables/step-6.jpg', 'Carve the chicken & serve your dish', 'Using a sharp, sturdy knife, cut along the leg of the rested chicken to separate the thigh and breast. Cut the breast in half crosswise through the bone (keeping the wing intact). Cut through the joint connecting the drumstick to the thigh. Divide the carved chicken and finished vegetables among 4 dishes. Top with any reserved drippings. Garnish with the walnuts. Serve the compote on the side. Enjoy!'),
(124, 22, 1, 'uploads/images-renamed/roasted-pork-broccoli/step-1.jpg', 'Roast the pork & broccoli', 'Place an oven rack in the center of the oven, then preheat to 450°F. Line a sheet pan with aluminum foil. Wash and dry the fresh produce. Cut off and discard the bottom 1/2 inch of the broccoli stem; cut the broccoli into large pieces, keeping the florets intact. Place on the sheet pan. Drizzle with olive oil and season with salt and pepper; toss to coat. Arrange in an even layer on one side of the sheet pan. Pat the pork dry with paper towels; season on all sides with salt, pepper, and the spice blend. Place on the other side of the sheet pan. Drizzle with olive oil; turn to coat. Roast, rotating the sheet pan halfway through, 26 to 28 minutes, or until the broccoli is browned and the pork is cooked through. (An instant-read thermometer inserted into the pork should register 145°F.) Remove from the oven. Transfer the roasted pork to a cutting board and let rest for at least 5 minutes.'),
(125, 22, 2, 'uploads/images-renamed/roasted-pork-broccoli/step-2.jpg', 'Prepare the ingredients', 'While the pork and broccoli roast, peel and finely chop the garlic; using the side of your knife, smash until it resembles a paste (or use a zester). Core and medium dice the apple. Small dice the cheese.'),
(126, 22, 3, 'uploads/images-renamed/roasted-pork-broccoli/step-3.jpg', 'Make the garlic breadcrumbs', 'While the pork and broccoli continue to roast, in a medium pan, heat a drizzle of olive oil on medium-high until hot. Add the breadcrumbs and half the garlic paste. Cook, stirring constantly, 2 to 3 minutes, or until golden brown. Transfer to a plate; immediately season with salt and pepper. Wipe out the pan.'),
(127, 22, 4, 'uploads/images-renamed/roasted-pork-broccoli/step-4.jpg', 'Cook the apple', 'While the pork and broccoli continue to roast, in the same pan, heat a drizzle of olive oil on medium-high until hot. Add the diced apple; season with salt and pepper. Cook, stirring occasionally, 3 to 5 minutes, or until slightly softened. Add the vinegar and cook, stirring constantly, 30 seconds to 1 minute, or until the liquid has cooked off. Transfer to a bowl; season with salt and pepper to taste. Cover with aluminum foil to keep warm. Rinse and wipe out the pan.'),
(128, 22, 5, 'uploads/images-renamed/roasted-pork-broccoli/step-5.jpg', 'Make the cheese sauce', 'While the pork rests, in the same pan, heat 1 ½ tablespoons of olive oil on medium-high until hot. Add the flour and remaining garlic paste; season with salt and pepper. Cook, stirring constantly, 30 seconds to 1 minute, or until lightly browned and fragrant. Add the milk and 1/2 cup of water; season with salt and pepper. Cook, whisking frequently, 2 to 3 minutes, or until thickened. Add the diced cheese; season with salt and pepper. Cook, whisking constantly, 1 to 2 minutes, or until the cheese has melted. Turn off the heat and season with salt and pepper to taste.'),
(129, 22, 6, 'uploads/images-renamed/roasted-pork-broccoli/step-6.jpg', 'Slice the pork & serve your dish', 'Find the lines of muscle (or grain) on the rested pork; thinly slice crosswise against the grain. Serve the sliced pork with the roasted broccoli and cheese sauce. Top the pork with the cooked apple and garlic breadcrumbs. Enjoy!'),
(130, 23, 1, 'uploads/images-renamed/roasted-red-pepper-pasta/step-1.jpg', 'Prepare & roast the broccoli', 'Place an oven rack in the center of the oven, then preheat to 450°F. Heat a large pot of salted water to boiling on high. Wash and dry the fresh produce. Quarter and deseed the lemon. Cut off and discard the bottom 1/2 inch of the broccoli stem; cut the broccoli into small pieces, keeping the florets intact. Place on a sheet pan. Drizzle with olive oil and season with salt and pepper; toss to coat. Arrange in an even layer. Roast 16 to 18 minutes, or until browned and tender when pierced when pierced with a fork. Remove from the oven. Evenly top with the juice of 2 lemon wedges.'),
(131, 23, 2, 'uploads/images-renamed/roasted-red-pepper-pasta/step-2.jpg', 'Cook the pasta', 'While the broccoli roasts, add the pasta to the pot of boiling water and cook 8 to 10 minutes, or until al dente (still slightly firm to the bite). Reserving ½ cup of the pasta cooking water, drain thoroughly.'),
(132, 23, 3, 'uploads/images-renamed/roasted-red-pepper-pasta/step-3.jpg', 'Prepare the remaining ingredients', 'While the pasta cooks, peel and roughly chop the garlic. Finely chop the peppers.'),
(133, 23, 4, 'uploads/images-renamed/roasted-red-pepper-pasta/step-4.jpg', 'Make the sauce', 'While the pasta continues to cook, in a medium pan, heat 2 teaspoons of olive oil on medium-high until hot. Add the capers and chopped garlic and peppers; season with salt and pepper. Cook, stirring frequently, 2 to 3 minutes, or until lightly browned. Add the tomato paste and as much of the chile paste as you\'d like, depending on how spicy you\'d like the dish to be. Cook, stirring constantly, 1 to 2 minutes, or until dark red and fragrant. Turn off the heat; add the heavy cream (shaking the bottle just before opening) and 1/4 cup of water. Stir to combine; season with salt and pepper to taste.'),
(134, 23, 5, 'uploads/images-renamed/roasted-red-pepper-pasta/step-5.jpg', 'Finish the pasta & serve your dish', 'To the pan of sauce, add the cooked pasta, butter, and half the reserved pasta cooking water. Cook on medium-high, stirring vigorously, 30 seconds to 1 minute, or until the pasta is thoroughly coated. (If the sauce seems dry, gradually add the remaining pasta cooking water to achieve your desired consistency.) Turn off the heat and season with salt and pepper to taste. Serve the finished pasta with the roasted broccoli and remaining lemon wedges on the side. Garnish the pasta with the almonds and half the cheese. Garnish the broccoli with the remaining cheese. Enjoy!'),
(135, 24, 1, 'uploads/images-renamed/roasted-squash-curry/step-1.jpg', 'Prepare & roast the squash', 'Place an oven rack in the center of the oven, then preheat to 450°F. Wash and dry the fresh produce. Using a sharp, sturdy knife, carefully halve the squash lengthwise; using a spoon, scoop out and discard the pulp and seeds. Place in a baking dish, cut side up. Drizzle with olive oil and season with salt and pepper; arrange cut side down. Fill the dish with 1/4 inch of water. Roast 32 to 35 minutes, or until the cut side of the squash is tender when pierced with a fork. Remove from the oven.'),
(136, 24, 2, 'uploads/images-renamed/roasted-squash-curry/step-2.jpg', 'Cook the rice', 'While the squash roasts, in a small saucepan, combine the rice, lime leaf, a big pinch of salt, and 1 cup of water. Heat to boiling on high. Once boiling, cover and reduce the heat to low. Cook 12 to 14 minutes, or until the water has been absorbed and the rice is tender. Turn off the heat. Carefully remove and discard the lime leaf. Fluff the cooked rice with a fork. Cover and set aside in a warm place.'),
(137, 24, 3, 'uploads/images-renamed/roasted-squash-curry/step-3.jpg', 'Prepare the remaining ingredients', 'While the rice cooks, peel and thinly slice the onion. Peel and finely chop the ginger. Quarter the lime. Cut off and discard the root end of the bok choy; thinly slice crosswise. Pick the mint leaves off the stems; discard the stems.'),
(138, 24, 4, 'uploads/images-renamed/roasted-squash-curry/step-4.jpg', 'Cook the aromatics', 'While the rice continues to cook, in a large pan (nonstick, if you have one), heat 2 teaspoons of olive oil on medium-high until hot. Add the sliced onion; season with salt and pepper. Cook, stirring occasionally, 3 to 4 minutes, or until slightly softened. Add the chopped ginger; season with salt and pepper. Cook, stirring frequently, 1 to 2 minutes, or until lightly browned and fragrant.'),
(139, 24, 5, 'uploads/images-renamed/roasted-squash-curry/step-5.jpg', 'Make the curry sauce', 'To the pan, add the coconut milk (shaking the can just before opening), sugar, and as much of the curry paste as you\d like, depending on how spicy you\d like the dish to be; season with salt and pepper. Cook, stirring occasionally, 3 to 4 minutes, or until slightly thickened. Turn off the heat and season with salt and pepper to taste.'),
(140, 24, 6, 'uploads/images-renamed/roasted-squash-curry/step-6.jpg', 'Finish the curry & serve your dish', 'When cool enough to handle, using a fork, scrape the flesh of the roasted squash into a bowl; separate any clumps. (The result should resemble cooked spaghetti.) Discard the skins. Add the squash and sliced bok choy to the pan of curry. Cook on medium-high, stirring frequently, 2 to 3 minutes, or until thoroughly combined. Turn off the heat. Stir in the juice of 2 lime wedges; season with salt and pepper to taste. Top the cooked rice with the finished curry. Garnish with the mung beans and mint leaves (tearing just before adding). Serve with the remaining lime wedges on the side. Enjoy!'),
(141, 25, 1, 'uploads/images-renamed/roasted-turkey-breast-farro-endive-salad/step-1.jpg', 'Sear & roast the turkey', 'Remove the honey from the refrigerator to bring to room temperature. Place an oven rack in the center of the oven; preheat to 450°F. Heat a medium pot of salted water to boiling on high. Line a sheet pan with foil. Remove and discard the netting from the turkey; season with salt and pepper on both sides. In a large pan, heat 2 teaspoons of olive oil on medium-high until hot. Add the seasoned turkey, skin side down. Cook 4 to 6 minutes on the first side, or until lightly browned. Flip and cook 3 to 5 minutes, or until lightly browned. Leaving any browned bits (or fond) in the pan on the stove, transfer to the sheet pan, skin side up. Roast 15 to 17 minutes, or until cooked through. (An instant-read thermometer should register 165ºF.) Transfer to a cutting board and let rest for at least 5 minutes.'),
(142, 25, 2, 'uploads/images-renamed/roasted-turkey-breast-farro-endive-salad/step-2.jpg', 'Cook the farro', 'While the turkey roasts, add the farro to the pot of boiling water and cook, uncovered, 17 to 19 minutes, or until tender. Drain thoroughly and return to the pot. Set aside in a warm place.'),
(143, 25, 3, 'uploads/images-renamed/roasted-turkey-breast-farro-endive-salad/step-3.jpg', 'Prepare the ingredients', 'While the farro cooks, wash and dry the fresh produce. Peel and finely chop the shallot. Cut off and discard the root end of the endive; thinly slice crosswise. Quarter and deseed the lemon. Core and small dice the apple. Cut the chives into 1/2-inch pieces.'),
(144, 25, 4, 'uploads/images-renamed/roasted-turkey-breast-farro-endive-salad/step-4.jpg', 'Cook the endive', 'While the farro continues to cook, add 2 teaspoons of olive oil to the pan of reserved fond; heat on medium-high until hot. Add half the chopped shallot; season with salt and pepper. Cook, stirring constantly, 30 seconds to 1 minute, or until softened. Add the sliced endive; season with salt and pepper. Cook, stirring frequently, 1 to 2 minutes, or until softened. Add half the honey (kneading the packet before opening) and the juice of 2 lemon wedges. Cook, stirring constantly, 30 seconds to 1 minute, or until thoroughly combined. Transfer to a bowl and season with salt and pepper to taste. Rinse and wipe out the pan.'),
(145, 25, 5, 'uploads/images-renamed/roasted-turkey-breast-farro-endive-salad/step-5.jpg', 'Make the compote', 'While the farro continues to cook, in the same pan, heat the butter on medium-high until melted. Cook, stirring frequently and swirling the pan, 1 to 2 minutes, or until browned and nuttily fragrant. Add the diced apple and remaining chopped shallot; season with salt and pepper. Cook, stirring frequently, 1 to 2 minutes, or until slightly softened. Add the juice of the remaining lemon wedges and the remaining honey. Cook, stirring constantly, 30 seconds to 1 minute, or until thoroughly combined. Turn off the heat and season with salt and pepper to taste.'),
(146, 25, 6, 'uploads/images-renamed/roasted-turkey-breast-farro-endive-salad/step-6.jpg', 'Make the farro salad & serve your dish', 'Add the cooked endive, mustard, half the sliced chives, and a drizzle of olive oil to the pot of cooked farro. Stir to combine; season with salt and pepper to taste. Thinly slice the rested turkey crosswise. Serve the sliced turkey with the farro salad. Top the turkey with the compote. Garnish with the remaining sliced chives and a drizzle of olive oil. Enjoy!'),
(147, 26, 1, 'uploads/images-renamed/salmon-honey-glazed-carrots/step-1.jpg', 'Prepare & cook the potatoes', 'Remove the honey from the refrigerator to bring to room temperature. Wash, dry, and medium dice the potatoes. In a small pot, combine the potatoes, half the saffron, and a big pinch of salt. Add enough water to cover the potatoes by ½ inch. Heat to boiling on high. Once boiling, cook 10 to 12 minutes, or until the potatoes are tender when pierced with a fork. Drain thoroughly and return to the pot. Set aside in a warm place.'),
(148, 26, 2, 'uploads/images-renamed/salmon-honey-glazed-carrots/step-2.jpg', 'Prepare the remaining ingredients', 'While the potatoes cook, wash and dry the remaining fresh produce. Peel the carrots; cut into ½-inch-thick pieces on an angle. Peel and roughly chop the garlic. Pick the mint leaves off the stems; discard the stems. Using a peeler, remove the rind of the lemon, avoiding the pith; mince to get 2 teaspoons of zest (or use a zester). Quarter and deseed the lemon. In a medium bowl, combine the remaining saffron and the juice of 1 lemon wedge.'),
(149, 26, 3, 'uploads/images-renamed/salmon-honey-glazed-carrots/step-3.jpg', 'Cook & glaze the carrots', 'In a medium pan (nonstick, if you have one), heat 2 teaspoons of olive oil on medium-high until hot. Add the carrots and garlic; season with salt and pepper. Cook, stirring occasionally, 2 to 3 minutes, or until slightly softened. Add the cumin and honey (kneading the packet before opening). Cook, stirring constantly, 30 seconds to 1 minute, or until fragrant. Add ¾ cup of water. Cook, stirring occasionally, 8 to 10 minutes, or until the carrots are softened and glazed. Transfer to a bowl. Season with salt and pepper to taste.'),
(150, 26, 4, 'uploads/images-renamed/salmon-honey-glazed-carrots/step-4.jpg', 'Make the yogurt sauce', 'While the carrots cook, to the bowl of saffron-lemon juice mixture, add the yogurt, lemon zest, a drizzle of olive oil, and up to half the Aleppo pepper. Stir to combine; season with salt and pepper to taste.'),
(151, 26, 5, 'uploads/images-renamed/salmon-honey-glazed-carrots/step-5.jpg', 'Cook the salmon', 'While the carrots continue to cook, pat the salmon fillets dry with paper towels; season with salt and pepper on both sides. Rinse and wipe out the pan used to glaze the carrots. In the same pan, heat 1 tablespoon of olive oil on medium-high until hot. Add the seasoned fillets, skinless side down. Cook 3 to 4 minutes on the first side, or until lightly browned. Flip and cook 2 to 3 minutes, or until lightly browned and cooked to your desired degree of doneness. Turn off the heat.'),
(152, 26, 6, 'uploads/images-renamed/salmon-honey-glazed-carrots/step-6.jpg', 'Finish & plate your dish', 'While the salmon cooks, add the glazed carrots, the juice of the remaining lemon wedges, half the mint (tearing the leaves just before adding), and as much of the remaining Aleppo pepper as you\d like to the pot of cooked potatoes. Drizzle with olive oil; stir to combine. Season with salt and pepper to taste. Divide between 2 dishes. Top each with a cooked salmon fillet and a spoonful of the yogurt sauce. Garnish with the remaining mint (tearing the leaves just before adding). Serve with the remaining yogurt sauce on the side. Enjoy!'),
(153, 27, 1, 'uploads/images-renamed/seared-chicken-mashed-potatoes/step-1.jpg', 'Prepare the ingredients', 'Place an oven rack in the center of the oven, then preheat to 450°F. Heat a medium pot of salted water to boiling on high. Wash and dry the fresh produce. Peel the carrots; quarter lengthwise, then halve crosswise. Large dice the potatoes.'),
(154, 27, 2, 'uploads/images-renamed/seared-chicken-mashed-potatoes/step-2.jpg', 'Roast & glaze the carrots', 'Place the sliced carrots on a sheet pan. Drizzle with olive oil and season with salt and pepper; toss to coat. Arrange in an even layer. Roast 15 to 17 minutes, or until lightly browned and tender when pierced with a fork. Carefully transfer to a large bowl. Add half the maple syrup; stir to coat. Season with salt and pepper to taste. Loosely cover with aluminum foil to keep warm.'),
(155, 27, 3, 'uploads/images-renamed/seared-chicken-mashed-potatoes/step-3.jpg', 'Cook & mash the potatoes', 'While the carrots roast, add the diced potatoes to the pot of boiling water; cook 14 to 16 minutes, or until tender when pierced with a fork. Turn off the heat. Drain thoroughly and return to the pot. Add the crème fraîche and 1 tablespoon of olive oil. Using a fork, mash to your desired consistency. Season with salt and pepper to taste. Cover to keep warm.'),
(156, 27, 4, 'uploads/images-renamed/seared-chicken-mashed-potatoes/step-4.jpg', 'Cook the chicken', 'While the potatoes cook, pat the chicken dry with paper towels; season with salt and pepper on both sides. In a medium pan, heat 2 teaspoons of olive oil on medium-high until hot. Add the seasoned chicken and cook 5 to 7 minutes per side, or until browned and cooked through. Leaving any browned bits (or fond) in the pan, transfer to a cutting board.'),
(157, 27, 5, 'uploads/images-renamed/seared-chicken-mashed-potatoes/step-5.jpg', 'Make the pan sauce', 'Add the vinegar and remaining maple syrup to the pan of reserved fond (be careful, as the liquid may splatter). Cook on medium-high, stirring constantly and scraping up any fond, 30 seconds to 1 minute, or until thoroughly combined. Turn off the heat. Stir in the butter until thoroughly combined. Season with salt and pepper to taste.'),
(158, 27, 6, 'uploads/images-renamed/seared-chicken-mashed-potatoes/step-6.jpg', 'Slice the chicken & serve your dish', 'Slice the cooked chicken crosswise. Serve the sliced chicken with the mashed potatoes and glazed carrots. Top the chicken with the pan sauce. Enjoy!'),
(159, 28, 1, 'uploads/images-renamed/seared-steaks-garlic-butter/step-1.jpg', 'Prepare & roast the potatoes', 'Place an oven rack in the center of the oven, then preheat to 450°F. Wash and dry the fresh produce. Cut the potatoes lengthwise into 1/2-inch-thick sticks. Place on a sheet pan. Drizzle with olive oil and season with salt and pepper; toss to coat. Arrange in an even layer. Roast, flipping halfway through, 22 to 24 minutes, or until lightly browned and tender when pierced with a fork. Remove from the oven.'),
(160, 28, 2, 'uploads/images-renamed/seared-steaks-garlic-butter/step-2.jpg', 'Prepare the remaining ingredients', 'While the potatoes roast, peel and finely chop the garlic. Cut off and discard the root end of the lettuce; roughly chop the leaves. Thinly slice the chives.'),
(161, 28, 3, 'uploads/images-renamed/seared-steaks-garlic-butter/step-3.jpg', 'Make the vinaigrette', 'While the potatoes continue to roast, in a bowl, combine the vinegar and 1/4 of the creamy mustard sauce. Slowly whisk in 2 teaspoons of olive oil until well combined. Season with salt and pepper to taste.'),
(162, 28, 4, 'uploads/images-renamed/seared-steaks-garlic-butter/step-4.jpg', 'Cook the steaks & make the garlic butter', 'While the potatoes continue to roast, pat the steaks dry with paper towels. Season with salt and pepper on both sides. In a large pan, heat 1 tablespoon of olive oil on medium-high until hot. Add the seasoned steaks and cook 4 to 5 minutes on the first side, or until lightly browned. Flip and cook 2 to 3 minutes, or until lightly browned. Add the chopped garlic and butter. Cook, frequently spooning the butter over the steaks, 1 to 2 minutes for medium-rare, or until the steaks are browned and cooked to your desired degree of doneness. Transfer the cooked steaks to a cutting board. Let rest for at least 5 minutes. Transfer the garlic butter to a bowl.'),
(163, 28, 5, 'uploads/images-renamed/seared-steaks-garlic-butter/step-5.jpg', 'Make the salad', 'While the steaks rest, place the chopped lettuce in a large bowl. Add enough of the vinaigrette to coat the lettuce (you may have extra vinaigrette). Toss to coat; season with salt and pepper to taste.'),
(164, 28, 6, 'uploads/images-renamed/seared-steaks-garlic-butter/step-6.jpg', 'Slice the steaks & serve your dish', 'Find the lines of muscle (or grain) on the rested steaks; thinly slice crosswise against the grain. Serve the sliced steaks with the roasted potatoes and salad. Drizzle the steaks and potatoes with the garlic butter. Garnish the salad with the sliced chives. Serve with the remaining creamy mustard sauce on the side. Enjoy!'),
(165, 29, 1, 'uploads/images-renamed/shiitake-hoisin-beef-burgers/step-1.jpg', 'Prepare & roast the sweet potatoes', 'Place an oven rack in the center of the oven, then preheat to 450°F. Wash and dry the sweet potatoes; cut lengthwise into 1-inch wedges. Place on a sheet pan. Drizzle with olive oil and season with salt and pepper; toss to coat. Arrange in an even layer, skin side down. Roast 22 to 24 minutes, or until browned and tender when pierced with a fork. Remove from the oven.'),
(166, 29, 2, 'uploads/images-renamed/shiitake-hoisin-beef-burgers/step-2.jpg', 'Prepare the remaining ingredients', 'While the sweet potatoes roast, wash and dry the remaining fresh produce. In a bowl, combine the mushrooms and 1 cup of hot water; let stand for at least 10 minutes to rehydrate. Peel and finely chop the garlic; using the flat side of your knife, smash until it resembles a paste (or use a zester). Cut off and discard the root ends of the scallions; thinly slice, separating the white bottoms and green tops. Cut off and discard the root end of the bok choy; thinly slice. Place in a bowl. Drizzle with olive oil and season with salt and pepper; toss to coat. Halve the buns. In a bowl, combine the miso paste and mayonnaise; season with salt and pepper to taste.'),
(167, 29, 3, 'uploads/images-renamed/shiitake-hoisin-beef-burgers/step-3.jpg', 'Form the patties', 'While the sweet potatoes continue to roast, drain the rehydrated mushrooms. Transfer to a cutting board; finely chop. In a large bowl, combine the chopped mushrooms, ground beef, garlic paste, sliced white bottoms of the scallions, and hoisin sauce; season with salt and pepper. Gently mix to combine. Using your hands, form into four ½-inch-thick patties. Transfer to a plate.'),
(168, 29, 4, 'uploads/images-renamed/shiitake-hoisin-beef-burgers/step-4.jpg', 'Cook the patties', 'While the sweet potatoes continue to roast, in a large pan (nonstick, if you have one), heat 2 teaspoons of olive oil on medium-high until hot. Add the patties and cook 3 to 4 minutes per side, or until browned and cooked to your desired degree of doneness. Leaving any browned bits (or fond) in the pan, transfer to a plate.'),
(169, 29, 5, 'uploads/images-renamed/shiitake-hoisin-beef-burgers/step-5.jpg', 'Toast the buns', 'Working in batches if necessary, add the buns, cut side down, to the pan of reserved fond. (If the pan seems dry, add a drizzle of olive oil.) Toast on medium-high 30 seconds to 1 minute, or until lightly browned. Transfer to a work surface.'),
(170, 29, 6, 'uploads/images-renamed/shiitake-hoisin-beef-burgers/step-6.jpg', 'Assemble the burgers & serve your dish', 'Divide the miso mayonnaise, cooked patties, and seasoned bok choy among the toasted buns. Serve the burgers with the roasted sweet potatoes. Garnish the sweet potatoes with the sliced green tops of the scallions. Enjoy!'),
(171, 30, 1, 'uploads/images-renamed/shrimp-fra-diavolo/step-1.jpg', 'Prepare the ingredients', 'Fill a medium pot with water; add a big pinch of salt and heat to boiling on high. Wash and dry the fresh produce. Cut out and discard the core of the cabbage; thinly slice the leaves. Peel and roughly chop the garlic.'),
(172, 30, 2, 'uploads/images-renamed/shrimp-fra-diavolo/step-2.jpg', 'Cook the shrimp', 'Pat the shrimp dry with paper towels; season with salt and pepper. In a medium pan, heat a drizzle of olive oil on medium-high until hot. Add the seasoned shrimp; cook, stirring occasionally, 3 to 4 minutes, or until opaque and cooked through. Leaving any browned bits (or fond) in the pan, transfer to a plate. Set aside in a warm place.'),
(173, 30, 3, 'uploads/images-renamed/shrimp-fra-diavolo/step-3.jpg', 'Cook the cabbage', 'Add the sliced cabbage to the pan of reserved fond; season with salt and pepper. (If the pan seems dry, add a drizzle of olive oil.) Cook on medium-high, stirring occasionally, 2 to 3 minutes, or until slightly softened. Add the verjus and 1/4 cup of water; season with salt and pepper. Cook, stirring occasionally and scraping up any fond, 3 to 5 minutes, or until the cabbage has softened and the water has cooked off. Transfer to the plate of cooked shrimp. Wipe out the pan.'),
(174, 30, 4, 'uploads/images-renamed/shrimp-fra-diavolo/step-4.jpg', 'Cook the pasta', 'While the cabbage cooks, add the pasta to the pot of boiling water. Cook, stirring occasionally, 9 to 11 minutes, or until al dente (still slightly firm to the bite). Reserving 1/2 cup of the pasta cooking water, drain thoroughly.'),
(175, 30, 5, 'uploads/images-renamed/shrimp-fra-diavolo/step-5.jpg', 'Make the sauce', 'While the pasta cooks, in the same pan, heat 2 teaspoons of olive oil on medium-high until hot. Add the chopped garlic; season with salt and pepper. Cook, stirring constantly, 30 seconds to 1 minute, or until softened and fragrant. Add the tomato sauce, 1/3 cup of water, and as much of the chile paste as you\'d like, depending on how spicy you\'d like the dish to be; season with salt and pepper. Cook, stirring occasionally, 4 to 5 minutes, or until thickened. Season with salt and pepper to taste.'),
(176, 30, 6, 'uploads/images-renamed/shrimp-fra-diavolo/step-6.jpg', 'Finish & serve your dish', 'Add the cooked pasta, cooked shrimp and cabbage, and half the reserved pasta cooking water to the pan. Cook, stirring vigorously, 1 to 2 minutes, or until coated. (If the sauce seems dry, gradually add the remaining pasta cooking water to achieve your desired consistency.) Turn off the heat; stir in the crème fraîche until thoroughly combined. Season with salt and pepper to taste. Top the finished pasta with the almonds and a drizzle of olive oil. Enjoy!'),
(177, 31, 1, 'uploads/images-renamed/smoked-gouda-mushroom-flatbread/step-1.jpg', 'Prepare the ingredients', 'Remove the dough and honey from the refrigerator to bring to room temperature. Place an oven rack in the center of the oven, then preheat to 475°F. Wash and dry the fresh produce. Thinly slice the mushrooms. Peel and roughly chop the garlic. Peel and thinly slice the onion. Remove and discard the stems of the kale; roughly chop the leaves. Grate both cheeses on the large side of a box grater (discarding any rind). Combine in a bowl.'),
(178, 31, 2, 'uploads/images-renamed/smoked-gouda-mushroom-flatbread/step-2.jpg', 'Start the vegetables', 'In a large pan (nonstick, if you have one), heat a drizzle of olive oil on medium-high until hot. Add the sliced mushrooms in an even layer. Cook, without stirring, 2 to 3 minutes, or until lightly browned. Add the chopped garlic and sliced onion; season with salt and pepper. Cook, stirring occasionally, 2 to 3 minutes, or until lightly browned and fragrant.'),
(179, 31, 3, 'uploads/images-renamed/smoked-gouda-mushroom-flatbread/step-3.jpg', 'Finish the vegetables', 'Add the chopped kale to the pan; season with salt and pepper. Cook, stirring frequently, 1 to 2 minutes, or until slightly wilted. Add 1/4 cup of water; season with salt and pepper. Cook, stirring occasionally, 3 to 4 minutes, or until the kale has wilted and the water has cooked off. Turn off the heat. Season with salt and pepper to taste.'),
(180, 31, 4, 'uploads/images-renamed/smoked-gouda-mushroom-flatbread/step-4.jpg', 'Assemble & bake the flatbread', 'Lightly oil a sheet pan. On a work surface, using your hands and a rolling pin (or a wine bottle), gently stretch and roll the dough to a 1/8-inch thickness. (If the dough is resistant, let rest for 5 minutes.) Carefully transfer the dough to the sheet pan; rub the dough into the pan to coat the bottom in oil. Leaving a 1-inch border around the edges, evenly top the prepared dough with the finished vegetables, grated cheeses, and a drizzle of olive oil. Season with salt and pepper. Bake, rotating the sheet pan halfway through, 14 to 16 minutes, or until the crust has browned and the cheese has melted. Remove from the oven and let stand for at least 2 minutes.'),
(181, 31, 5, 'uploads/images-renamed/smoked-gouda-mushroom-flatbread/step-5.jpg', 'Prepare the remaining ingredients', 'While the flatbread bakes, cut off and discard the root end of the endive; roughly chop the leaves. Core, quarter, and thinly slice the apple. To make the dressing, in a large bowl, whisk together the vinegar, honey (kneading the packet before opening), and 1 tablespoon of olive oil until thoroughly combined. Season with salt and pepper to taste.'),
(182, 31, 6, 'uploads/images-renamed/smoked-gouda-mushroom-flatbread/step-6.jpg', 'Make the salad & serve your dish', 'Just before serving, add the chopped endive and sliced apple to the bowl of dressing. Toss to combine; season with salt and pepper to taste. Serve the baked flatbread with the salad on the side. Enjoy!'),
(183, 32, 1, 'uploads/images-renamed/spicy-chicken-quesadillas/step-1.jpg', 'Prepare & cook the beet', 'Heat a small pot of salted water to boiling on high. Wash and dry the fresh produce. Peel the beet and cut lengthwise into 1/4-inch wedges. Once the pot of water is boiling, add the beet wedges and cook, uncovered, 22 to 24 minutes, or until tender when pierced with a fork. Drain and rinse under cold water for 30 seconds to 1 minute to stop the cooking process. Pat dry with paper towels and transfer to a large bowl.'),
(184, 32, 2, 'uploads/images-renamed/spicy-chicken-quesadillas/step-2.jpg', 'Prepare the remaining ingredients', 'While the beet cooks, cut off and discard the root ends of the scallions; thinly slice, separating the white bottoms and green tops. Using a peeler, remove the green rind of the lime, avoiding the white pith; mince to get 2 teaspoons of zest (or use a zester). Quarter the lime. Grate the cheese on the large side of a box grater. Peel the orange; halve lengthwise, then thinly slice crosswise. To make the lime crema, in a bowl, combine the crema and the juice of 2 lime wedges; season with salt and pepper to taste. Cut out and discard the stem, ribs, and seeds of the pepper; finely chop. Thoroughly wash your hands, knife, and cutting board immediately after handling the pepper.'),
(185, 32, 3, 'uploads/images-renamed/spicy-chicken-quesadillas/step-3.jpg', 'Cook & chop the chicken', 'While the beet continues to cook, pat the chicken dry with paper towels; season on both sides with salt, pepper, and the spice blend. In a large pan (nonstick, if you have one), heat 2 teaspoons of olive oil on medium-high until hot. Add the seasoned chicken; cook 3 to 4 minutes per side, or until browned and cooked through. Transfer to a cutting board; when cool enough to handle, roughly chop. Transfer to a medium bowl. Rinse and wipe out the pan.'),
(186, 32, 4, 'uploads/images-renamed/spicy-chicken-quesadillas/step-4.jpg', 'Make the filling & assemble the quesadillas', 'To the bowl of chopped chicken, add the sliced white bottoms of the scallions, lime zest, the juice of 1 lime wedge, a drizzle of olive oil, and as much of the chopped pepper as you\d like, depending on how spicy you\d like the dish to be. Stir to combine; season with salt and pepper to taste. Place the tortillas on a work surface. Sprinkle the grated cheese onto 1 side of each tortilla. Evenly top with the filling. Fold each tortilla in half over the filling.'),
(187, 32, 5, 'uploads/images-renamed/spicy-chicken-quesadillas/step-5.jpg', 'Cook the quesadillas', 'In the same pan, heat 2 teaspoons of olive oil on medium until hot. Add the quesadillas; cook 2 to 3 minutes per side, or until the tortillas are browned and the cheese has melted. (If the pan seems dry, add a drizzle of olive oil before flipping.) Transfer to a cutting board; immediately season with salt and pepper.'),
(188, 32, 6, 'uploads/images-renamed/spicy-chicken-quesadillas/step-6.jpg', 'Make the salad & serve your dish', 'While the quesadillas cook, add the sliced orange, peanuts, the juice of the remaining lime wedge, and a drizzle of olive oil to the bowl of cooked beet. Stir to combine; season with salt and pepper to taste. Cut the cooked quesadillas in half. Garnish the quesadillas and salad with the sliced green tops of the scallions. Serve with the lime crema on the side. Enjoy!'),
(189, 33, 1, 'uploads/images-renamed/spicy-pork-korean-rice-cakes/step-1.jpg', 'Prepare the ingredients', 'Heat a large pot of salted water to boiling on high. Wash and dry the fresh produce. Peel and finely chop the ginger. Peel and roughly chop the garlic. Cut off and discard the root end of the bok choy; roughly chop the leaves and stems, keeping them separate. Thinly slice the chives.'),
(190, 33, 2, 'uploads/images-renamed/spicy-pork-korean-rice-cakes/step-2.jpg', 'Cook the pork', 'In a large pan, heat 2 teaspoons of olive oil on medium until hot. Add the ground pork (removing and discarding the paper lining from the bottom); season with salt and pepper. Cook, frequently breaking the meat apart with a spoon, 4 to 6 minutes, or until lightly browned.'),
(191, 33, 3, 'uploads/images-renamed/spicy-pork-korean-rice-cakes/step-3.jpg', 'Add the aromatics', 'Add the chopped ginger and garlic to the pan; season with salt and pepper. Cook, stirring occasionally, 2 to 3 minutes, or until softened and the pork is cooked through.'),
(192, 33, 4, 'uploads/images-renamed/spicy-pork-korean-rice-cakes/step-4.jpg', 'Make the sauce', 'To the pan, add the chopped bok choy stems, soy glaze, black bean sauce, ½ cup of water, and as much of the gochujang as you\d like, depending on how spicy you\d like the dish to be. Cook, stirring occasionally, 3 to 4 minutes, or until the bok choy stems have softened and the liquid has thickened. Turn off the heat. Season with salt and pepper to taste.'),
(193, 33, 5, 'uploads/images-renamed/spicy-pork-korean-rice-cakes/step-5.jpg', 'Cook the rice cakes', 'While the sauce cooks, add the rice cakes to the pot of boiling water and cook 2 to 3 minutes, or until tender. Drain thoroughly.'),
(194, 33, 6, 'uploads/images-renamed/spicy-pork-korean-rice-cakes/step-6.jpg', 'Finish & serve your dish', 'Add the cooked rice cakes and chopped bok choy leaves to the pan of cooked pork and sauce; season with salt and pepper. Cook on medium-high, stirring frequently, 1 to 2 minutes, or until the rice cakes are thoroughly coated and the bok choy leaves are slightly wilted. Turn off the heat; stir in the crème fraîche and half the sliced chives. Season with salt and pepper to taste. Garnish the finished pork and rice cakes with the remaining sliced chives. Enjoy!'),
(195, 34, 1, 'uploads/images-renamed/sweet-sour-vegetable-stir-fry/step-1.jpg', 'Prepare the ingredients & marinate the radish', 'Wash and dry the fresh produce. Peel the carrots; thinly slice on an angle. Slice the celery on an angle into 1/2-inch-thick pieces. Halve the orange; squeeze the juice into a medium bowl, straining out any seeds. Peel and roughly chop the garlic. Peel and finely chop the ginger. Cut off and discard the root end of the bok choy; roughly chop. Quarter and deseed the lemon. Cut off and discard the ends of the radishes; small dice. Place in a bowl and top with the juice of 1 lemon wedge and half the sesame oil. Season with salt and pepper. Set aside to marinate, stirring occasionally, for at least 10 minutes. Season with salt and pepper to taste.'),
(196, 34, 2, 'uploads/images-renamed/sweet-sour-vegetable-stir-fry/step-2.jpg', 'Cook the rice', 'While the radishes marinate, in a medium saucepan, combine the rice, a big pinch of salt, and 1 1/2 cups of water; heat to boiling on high. Once boiling, cover and reduce the heat to low. Cook 12 to 14 minutes, or until the water has been absorbed and the rice is tender. Turn off the heat and fluff with a fork. Cover to keep warm.'),
(197, 34, 3, 'uploads/images-renamed/sweet-sour-vegetable-stir-fry/step-3.jpg', 'Start the stir-fry', 'While the rice cooks, in a large pan (nonstick, if you have one), heat 2 teaspoons of olive oil on medium-high until hot. Add the sliced carrots and celery; season with salt and pepper. Cook, stirring occasionally, 6 to 7 minutes, or until slightly softened.'),
(198, 34, 4, 'uploads/images-renamed/sweet-sour-vegetable-stir-fry/step-4.jpg', 'Make the sauce', 'While the vegetables cook, to the bowl of orange juice, add the soy glaze, soy marinade, and the juice of the remaining lemon wedges. Stir to combine; season with salt and pepper to taste.'),
(199, 34, 5, 'uploads/images-renamed/sweet-sour-vegetable-stir-fry/step-5.jpg', 'Finish the stir-fry', 'To the pan of vegetables, add the chopped garlic and ginger and remaining sesame oil. Cook, stirring constantly, 30 seconds to 1 minute, or until fragrant. Add the sauce and chopped bok choy; cook, stirring constantly, 1 to 2 minutes, or until the bok choy leaves have wilted. Transfer to a bowl and season with salt and pepper to taste. Rinse and wipe out the pan.'),
(200, 34, 6, 'uploads/images-renamed/sweet-sour-vegetable-stir-fry/step-6.jpg', 'Fry the eggs & serve your dish', 'In the same pan, heat 2 teaspoons of olive oil on medium-high until hot. Keeping them separate, crack the eggs into the pan; season with salt and pepper. Cook 4 to 5 minutes, or until the whites are set and the yolks are cooked to your desired degree of doneness. Turn off the heat. Stir the marinated radishes (including any marinating liquid) into the saucepan of cooked rice. Serve the finished rice with the finished stir-fry. Top with the fried eggs and peanuts. Enjoy!'),
(201, 35, 1, 'uploads/images-renamed/thai-curry-chicken/step-1.jpg', 'Prepare the ingredients & rehydrate the mushrooms', 'Wash and dry the fresh produce. In a bowl, combine the mushrooms and 1 cup of warm water. Let stand for at least 10 minutes. Peel the carrots; thinly slice into rounds. Cut off and discard the root end of the bok choy; thinly slice the stems and roughly chop the leaves, keeping them separate. Quarter the lime.'),
(202, 35, 2, 'uploads/images-renamed/thai-curry-chicken/step-2.jpg', 'Cook the rice', 'In a small saucepan, combine the rice, a big pinch of salt, and 1 1/2 cups of water; heat to boiling on high. Once boiling, cover and reduce the heat to low. Cook 12 to 14 minutes, or until the water has been absorbed and the rice is tender. Turn off the heat and fluff with a fork. Cover and set aside in a warm place.'),
(203, 35, 3, 'uploads/images-renamed/thai-curry-chicken/step-3.jpg', 'Brown the chicken', 'While the rice cooks, pat the chicken dry with paper towels; season with salt and pepper. In a large pan, heat 1 tablespoon of olive oil on medium-high until hot. Add the seasoned chicken; cook, stirring occasionally, 3 to 4 minutes, or until lightly browned. Leaving any browned bits (or fond) in the pan, transfer to a plate.'),
(204, 35, 4, 'uploads/images-renamed/thai-curry-chicken/step-4.jpg', 'Chop the mushrooms & start the curry', 'While the chicken browns, drain the rehydrated mushrooms. Transfer to a cutting board and roughly chop. Add 2 teaspoons of olive oil to the pan of reserved fond; heat on medium-high until hot. Add the sliced carrots and as much of the curry paste as you\d like, depending on how spicy you\d like the dish to be; season with salt and pepper. Cook, stirring frequently, 1 to 2 minutes, or until slightly softened and fragrant.'),
(205, 35, 5, 'uploads/images-renamed/thai-curry-chicken/step-5.jpg', 'Finish the curry & serve your dish', 'To the pan, add the browned chicken, sliced bok choy stems, Golden Mountain sauce, chopped mushrooms, and coconut milk (shaking the can just before opening); season with salt and pepper. Heat to boiling on high. Once boiling, reduce the heat to medium-high and cook, stirring occasionally, 4 to 5 minutes, or until the liquid is slightly reduced in volume. Add the chopped bok choy leaves. Cook, stirring occasionally, 2 to 3 minutes, or until the liquid is slightly thickened and the chicken is cooked through. Turn off the heat and stir in the juice of 2 lime wedges. Season with salt and pepper to taste. Serve the finished curry and cooked rice with the remaining lime wedges on the side. Enjoy!'),
(206, 36, 1, 'uploads/images-renamed/tilapia-black-lentil-salad/step-1.jpg', 'Cook the lentils', 'Place an oven rack in the center of the oven, then preheat to 450°F. Heat a medium saucepan of salted water to boiling on high. Once boiling, add the lentils and cook, uncovered, 24 to 26 minutes, or until tender. Turn off the heat. Drain thoroughly and rinse under warm water; return to the pot. Cover to keep warm.'),
(207, 36, 2, 'uploads/images-renamed/tilapia-black-lentil-salad/step-2.jpg', 'Prepare & roast the broccoli', 'While the lentils cook, wash and dry the fresh produce. Cut off and discard the bottom 1/2 inch of the broccoli stem; cut the broccoli into small pieces, keeping the florets intact. Place on a sheet pan. Drizzle with olive oil and season with salt and pepper; toss to coat. Arrange in an even layer. Roast 15 to 17 minutes, or until browned and tender when pierced with a fork. Remove from the oven.'),
(208, 36, 3, 'uploads/images-renamed/tilapia-black-lentil-salad/step-3.jpg', 'Prepare the remaining ingredients', 'While the broccoli roasts, peel the garlic. Roughly chop 1 clove. Finely chop the remaining clove; using the flat side of your knife, smash until it resembles a paste (or use a zester). Using a peeler, remove the yellow rind of the lemon, avoiding the white pith; mince the rind to get 2 teaspoons of zest (or use a zester). Quarter and deseed the lemon. Roughly chop the peppers. Finely chop the parsley leaves and stems. To make the gremolata, in a bowl, combine the lemon zest, chopped peppers, half the chopped parsley, the juice of 2 lemon wedges, 1 tablespoon of olive oil, and as much of the garlic paste as you\d like. Season with salt and pepper to taste.'),
(209, 36, 4, 'uploads/images-renamed/tilapia-black-lentil-salad/step-4.jpg', 'Cook the fish', 'Pat the fish fillets dry with paper towels; season with salt and pepper on both sides. In a large pan (nonstick, if you have one), heat 2 teaspoons of olive oil on medium-high until hot. Add the seasoned fillets and cook 2 to 3 minutes per side, or until lightly browned and cooked through. Leaving any browned bits (or fond) in the pan, transfer to a plate.'),
(210, 36, 5, 'uploads/images-renamed/tilapia-black-lentil-salad/step-5.jpg', 'Make the pan sauce', 'Add the capers, chopped garlic, butter, and 1 tablespoon of olive oil to the pan of reserved fond; season with salt and pepper. Cook on medium-high, stirring constantly and scraping up any fond, 1 to 2 minutes, or until browned and fragrant. Turn off the heat; stir in the juice of the remaining lemon wedges (be careful, as the liquid may splatter). Season with salt and pepper to taste.'),
(211, 36, 6, 'uploads/images-renamed/tilapia-black-lentil-salad/step-6.jpg', 'Finish the lentils & serve your dish', 'To the saucepan of cooked lentils, add the roasted broccoli and gremolata. Stir to combine; season with salt and pepper to taste. Serve the finished lentils with the cooked fish fillets. Top the fish with the pan sauce. Garnish with the remaining chopped parsley. Enjoy!'),
(212, 37, 1, 'uploads/images-renamed/togarashi-chicken-lettuce-cups/step-1.jpg', 'Prepare the ingredients', 'Wash and dry the fresh produce. Cut off and discard the root end of the lettuce; separate 8 large leaves. Peel and thinly slice the red onion. Thinly slice the mushrooms. Peel the carrot and grate on the large side of a box grater. Cut off and discard the ends of the radishes; thinly slice into rounds. Peel and finely chop the garlic and ginger. Thinly slice the scallions. Quarter the lime. Peel the orange; cut into bite-sized pieces.'),
(213, 37, 2, 'uploads/images-renamed/togarashi-chicken-lettuce-cups/step-2.jpg', 'Cook the vegetables', 'In a large pan, heat 2 teaspoons of olive oil on medium-high until hot. Add the sliced onion and mushrooms; season with salt and pepper. Cook, stirring occasionally, 4 to 6 minutes, or until softened and browned. Transfer to a large bowl.'),
(214, 37, 3, 'uploads/images-renamed/togarashi-chicken-lettuce-cups/step-3.jpg', 'Cook the chicken', 'In the same pan, heat 2 teaspoons of olive oil on medium-high until hot. Add the ground chicken, chopped garlic and ginger, and the togarashi seasoning; season with salt and pepper. Cook, frequently breaking the meat apart with a spoon, 4 to 6 minutes, or until browned and cooked through. Add the coconut aminos and vinegar; cook, stirring, 1 minute, or until coated. Turn off the heat.'),
(215, 37, 4, 'uploads/images-renamed/togarashi-chicken-lettuce-cups/step-4.jpg', 'Make the filling', 'Add the cooked chicken, grated carrot, sliced radishes, half the scallions, and the juice of 2 lime wedges to the bowl of cooked vegetables. Stir to combine; season with salt and pepper to taste.'),
(216, 37, 5, 'uploads/images-renamed/togarashi-chicken-lettuce-cups/step-5.jpg', 'Assemble the lettuce cups & serve your dish', 'Divide the filling among the lettuce leaves. Top with the orange pieces, the cashews, and the remaining scallions. Serve with the remaining lime wedges on the side. Enjoy!'),
(217, 38, 1, 'uploads/images-renamed/top-chef-ginger-marinated-grassfed-steaks/step-1.jpg', 'Marinate the steaks', 'Wash and dry the fresh produce. Peel and finely chop the ginger and garlic. In a large bowl, whisk together the ponzu sauce, soy sauce, sugar, half the chopped ginger, and half the chopped garlic. Pat the steaks dry with paper towels and add to the bowl; turn to coat. Set aside to marinate for at least 10 minutes, turning occasionally.'),
(218, 38, 2, 'uploads/images-renamed/top-chef-ginger-marinated-grassfed-steaks/step-2.jpg', 'Cook the rice', 'While the steaks marinate, in a medium pot, combine the rice, a big pinch of salt, and 1 1/2 cups of water; heat to boiling on high. Once boiling, cover and reduce the heat to low. Cook 12 to 14 minutes, or until the water has been absorbed and the rice is tender. Turn off the heat and fluff with a fork. Cover to keep warm.'),
(219, 38, 3, 'uploads/images-renamed/top-chef-ginger-marinated-grassfed-steaks/step-3.jpg', 'Prepare the vegetables', 'While the rice cooks, peel the carrots; thinly slice on an angle. Snap off and discard the stem ends of the snow peas; remove the strings. Cut off and discard the root end of the bok choy; roughly chop. Cut off and discard the root ends of the scallions; thinly slice, separating the white bottoms and green tops.'),
(220, 38, 4, 'uploads/images-renamed/top-chef-ginger-marinated-grassfed-steaks/step-4.jpg', 'Cook the steaks', 'Reserving the marinade, transfer the steaks to a plate; season with salt and pepper on both sides. In a large pan, heat 2 teaspoons of olive oil on medium-high until hot. Add the steaks and cook 4 to 5 minutes per side for medium-rare, or until browned and cooked to your desired degree of doneness. Transfer to a cutting board and let rest for at least 5 minutes. Wipe out the pan.'),
(221, 38, 5, 'uploads/images-renamed/top-chef-ginger-marinated-grassfed-steaks/step-5.jpg', 'Stir-fry the vegetables', 'In the same pan, heat 2 teaspoons of olive oil on medium-high until hot. Add the sliced carrots and white bottoms of the scallions; season with salt and pepper. Cook, stirring frequently, 2 to 3 minutes, or until slightly softened. Add the snow peas, chopped bok choy, and the remaining ginger and garlic. Cook, stirring frequently, 2 to 3 minutes, or until the vegetables are tender-crisp. Transfer to a bowl; season with salt and pepper to taste.'),
(222, 38, 6, 'uploads/images-renamed/top-chef-ginger-marinated-grassfed-steaks/step-6.jpg', 'Make the pan sauce & serve your dish', 'Add the reserved marinade and 2 tablespoons of water to the same pan. Cook on medium-high, stirring frequently, 1 to 2 minutes, or until slightly reduced. Turn off the heat and stir in the butter until melted. Thinly slice the rested steaks against the grain. Serve the sliced steaks with the cooked rice and stir-fried vegetables. Top the steaks and rice with the pan sauce. Garnish with the sliced green tops of the scallions. Enjoy!'),
(223, 39, 1, 'uploads/images-renamed/top-chef-seared-grassfed-steaks/step-1.jpg', 'Prepare the ingredients & make the glaze', 'Wash and dry the fresh produce. Quarter the mushrooms. Peel and thinly slice the shallot. Peel and finely chop the ginger. Cut off and discard the root end of the bok choy; roughly chop. Quarter the lime. Cut off and discard the ends of the radishes; thinly slice into rounds. Place in a bowl and top with the juice of 1 lime wedge and a drizzle of olive oil; season with salt and pepper. Stir to coat. In a bowl, combine the ponzu sauce, sweet chili sauce, sugar, 1/4 cup of water, and as much of the soy marinade as you\d like.'),
(224, 39, 2, 'uploads/images-renamed/top-chef-seared-grassfed-steaks/step-2.jpg', 'Cook the rice', 'In a medium pot, combine the rice, a big pinch of salt, and 1 1/2 cups of water; heat to boiling on high. Once boiling, cover and reduce the heat to low. Cook 12 to 14 minutes, or until the water has been absorbed and the rice is tender. Turn off the heat and fluff with a fork. Cover to keep warm.'),
(225, 39, 3, 'uploads/images-renamed/top-chef-seared-grassfed-steaks/step-3.jpg', 'Cook the steaks', 'While the rice cooks, pat the steaks dry with paper towels; season with salt and pepper on both sides. In a large pan, heat 2 tablespoons of olive oil on medium-high until hot. Add the seasoned steaks and cook 4 to 5 minutes per side for medium-rare, or until browned and cooked to your desired degree of doneness. Leaving any browned bits (or fond) in the pan, transfer to a cutting board and let rest for at least 5 minutes.'),
(226, 39, 4, 'uploads/images-renamed/top-chef-seared-grassfed-steaks/step-4.jpg', 'Cook the vegetables', 'While the steaks rest, add 1 tablespoon of olive oil to the pan of reserved fond; heat on medium-high until hot. Add the quartered mushrooms in an even layer. Cook, without stirring, 3 to 4 minutes, or until lightly browned and slightly softened. Add the sliced shallot and chopped ginger; season with salt and pepper. Cook, stirring constantly, 30 seconds to 1 minute, or until fragrant.'),
(227, 39, 5, 'uploads/images-renamed/top-chef-seared-grassfed-steaks/step-5.jpg', 'Glaze the vegetables', 'Add the glaze and chopped bok choy to the pan; season with salt and pepper. Cook, stirring occasionally, 4 to 5 minutes, or until the glaze is slightly thickened and the vegetables have softened. Turn off the heat and stir in the juice of the remaining lime wedges. Season with salt and pepper to taste.'),
(228, 39, 6, 'uploads/images-renamed/top-chef-seared-grassfed-steaks/step-6.jpg', 'Slice the steaks & serve your dish', 'Find the lines of muscle (or grain) on the rested steaks; thinly slice crosswise against the grain. Serve the sliced steaks with the cooked rice and glazed vegetables. Garnish with the marinated radishes (draining before adding). Enjoy!'),
(229, 40, 1, 'uploads/images-renamed/tuscan-chicken-green-lentil-stew/step-1.jpg', 'Cook the lentils', 'Heat a medium pot of salted water to boiling on high. Once boiling, add the lentils and cook, uncovered, 27 to 29 minutes, or until tender. Drain thoroughly and rinse under warm water 30 seconds to 1 minute, or until the water runs clear.'),
(230, 40, 2, 'uploads/images-renamed/tuscan-chicken-green-lentil-stew/step-2.jpg', 'Prepare the ingredients', 'While the lentils cook, wash and dry the fresh produce. Peel and thinly slice the onion. Peel and roughly chop the garlic. Peel and medium dice the carrots. Roughly chop the capers. Remove and discard the stems of the collard greens; roughly chop the leaves.'),
(231, 40, 3, 'uploads/images-renamed/tuscan-chicken-green-lentil-stew/step-3.jpg', 'Cook the chicken', 'While the lentils continue to cook, pat the chicken dry with paper towels; season on both sides with salt, pepper, and half the spice blend. In a large pan, heat 2 teaspoons of olive oil on medium-high until hot. Add the seasoned chicken and cook 5 to 7 minutes per side, or until browned and cooked through. Leaving any browned bits (or fond) in the pan, transfer to a cutting board.'),
(232, 40, 4, 'uploads/images-renamed/tuscan-chicken-green-lentil-stew/step-4.jpg', 'Cook the vegetables', 'Add the sliced onion, chopped garlic, and diced carrots to pan of reserved fond; season with salt and pepper. (If the pan seems dry, add 2 teaspoons of olive oil.) Cook on medium-high, stirring frequently, 4 to 5 minutes, or until softened and fragrant. Add the tomato paste, chopped capers, remaining spice blend, and as much of the red pepper flakes as you\'d like, depending on how spicy you\'d like the dish to be. Cook, stirring constantly, 30 seconds to 1 minute, or until dark red and fragrant. Add the chopped collard greens and 2 cups of water; season with salt and pepper. Cook, stirring occasionally and scraping up any fond, 8 to 9 minutes, or until the collard greens have wilted and the liquid has thickened. Turn off the heat.'),
(233, 40, 5, NULL, 'Warm the chicken in the stew', 'Return the cooked chicken (and any juices from the cutting board) to the pan of cooked vegetables, nestling it into the stew. Cook on medium, covered, 2 to 3 minutes, or until the chicken is warmed through. Transfer the chicken back to the cutting board.'),
(234, 40, 6, 'uploads/images-renamed/tuscan-chicken-green-lentil-stew/step-6.jpg', 'Slice the chicken & serve your dish', 'Slice the cooked chicken crosswise. Add the cooked lentils and vinegar to the pan of cooked vegetables. Stir to combine. Season with salt and pepper to taste. Serve the finished lentils and vegetables topped with the sliced chicken. Garnish with the cheese. Enjoy!');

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
  MODIFY `category_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `ingredients`
--
ALTER TABLE `ingredients`
  MODIFY `ingredient_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=429;

--
-- AUTO_INCREMENT for table `recipes`
--
ALTER TABLE `recipes`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `recipe_steps`
--
ALTER TABLE `recipe_steps`
  MODIFY `step_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=235;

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
