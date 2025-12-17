CREATE TABLE IF NOT EXISTS Recipes (
    recipe_id INT PRIMARY KEY,
    recipe_name VARCHAR(255) NOT NULL,
    description TEXT
);

CREATE TABLE IF NOT EXISTS Ingredients (
    ingredient_id INT PRIMARY KEY,
    ingredient_name VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS RecipeIngredients (
    recipe_id INT,
    ingredient_id INT,
    amount VARCHAR(100),
    PRIMARY KEY (recipe_id, ingredient_id),
    FOREIGN KEY (recipe_id) REFERENCES Recipes(recipe_id),
    FOREIGN KEY (ingredient_id) REFERENCES Ingredients(ingredient_id)
);

ALTER TABLE Recipes
ADD COLUMN recipe_url VARCHAR(500);

INSERT INTO Recipes (recipe_id, recipe_name, description) VALUES
(1, 'Mac and Cheese', 'Baked mac and cheese'),
(2, 'Meatloaf', 'Classic meatloaf with glaze'),
(3, 'Biscuits', 'Easy homeade biscuits'),
(4, 'Creamy Garlic Chicken', 'Creamy garlic chicken'),
(5, 'Banana Pudding', 'Magnolia Bakery style banana pudding'),
(6, 'Chicken Alfredo', 'Classic chicken fettuccine alfredo'),
(7, 'Vanilla Cake', 'Homemade vanilla cake with frosting'),
(8, 'Baked Salmon', 'Simple oven baked salmon'),
(9,  'Louisiana_Red_Beans_and_Rice', 'Authentic Louisiana red beans and rice'),
(10, 'Broccoli_Cheese_Casserole', 'Broccoli casserole with cheese'),
(11, 'Tacos', 'Ground beef tacos'),
(12, 'Fluffy_French_Toast', 'Fluffy French toast'),
(13, 'Garden_Salad', 'Fresh garden salad'),
(14, 'Chili', 'Hearty beef chili'),
(15, 'Peach_Cobbler', 'Classic peach cobbler');

UPDATE Recipes
SET recipe_url = 'https://www.thechunkychef.com/family-favorite-baked-mac-and-cheese/'
WHERE recipe_id = 1;

UPDATE Recipes
SET recipe_url = 'https://natashaskitchen.com/meatloaf-recipe/'
WHERE recipe_id = 2;

UPDATE Recipes
SET recipe_url = 'https://sugarspunrun.com/easy-homemade-biscuits/'
WHERE recipe_id = 3;

UPDATE Recipes
SET recipe_url = 'https://www.tasteofhome.com/recipes/creamy-garlic-chicken-recipe/'
WHERE recipe_id = 4;

UPDATE Recipes
SET recipe_url = 'https://www.the-girl-who-ate-everything.com/magnolia-bakerys-famous-banana-pudding/'
WHERE recipe_id = 5;

UPDATE Recipes
SET recipe_url = 'https://bellyfull.net/chicken-alfredo-recipe/'
WHERE recipe_id = 6;

UPDATE Recipes
SET recipe_url = 'https://preppykitchen.com/1448-2/'
WHERE recipe_id = 7;

UPDATE Recipes
SET recipe_url = 'https://www.lecremedelacrumb.com/best-easy-healthy-baked-salmon/'
WHERE recipe_id = 8;

UPDATE Recipes
SET recipe_url = 'https://www.allrecipes.com/recipe/58211/authentic-louisiana-red-beans-and-rice/'
WHERE recipe_id = 9;

UPDATE Recipes
SET recipe_url = 'https://www.allrecipes.com/recipe/13606/awesome-broccoli-cheese-casserole/'
WHERE recipe_id = 10;

UPDATE Recipes
SET recipe_url = 'https://feelgoodfoodie.net/recipe/ground-beef-tacos-napa-cabbage-guacamole/'
WHERE recipe_id = 11;

UPDATE Recipes
SET recipe_url = 'https://www.allrecipes.com/recipe/16895/fluffy-french-toast/'
WHERE recipe_id = 12;

UPDATE Recipes
SET recipe_url = 'https://momsdish.com/recipe/773/ultimate-garden-salad-recipe'
WHERE recipe_id = 13;

UPDATE Recipes
SET recipe_url = 'https://www.spendwithpennies.com/the-best-chili-recipe/'
WHERE recipe_id = 14;

UPDATE Recipes
SET recipe_url = 'https://tastesbetterfromscratch.com/peach-cobbler/'
WHERE recipe_id = 15;

INSERT INTO Ingredients (ingredient_id, ingredient_name) VALUES
(1, 'Dried elbow pasta'),
(2, 'Unsalted butter'),
(3, 'All-purpose flour'),
(4, 'Whole milk'),
(5, 'Half and half'),
(6, 'Medium cheddar cheese'),
(7, 'Gruyere cheese'),
(8, 'Salt'),
(9, 'Black pepper'),
(10, 'Paprika'),
(11, 'Lean ground beef'),
(12, 'Onion'),
(13, 'Garlic'),
(14, 'Breadcrumbs'),
(15, 'Eggs'),
(16, 'Ketchup'),
(17, 'Garlic powder'),
(18, 'Heavy whipping cream'),
(19, 'Chicken broth'),
(20, 'Parmesan cheese'),
(21, 'Fresh parsley'),
(22, 'Olive oil'),
(23, 'Baking powder'),
(24, 'Granulated sugar'),
(25, 'Italian seasoning'),
(26, 'White vinegar'),
(27, 'Brown sugar'),
(28, 'Onion powder'),
(29, 'Boneless skinless chicken breasts'),
(30, 'Vanilla pudding mix'),
(31, 'Bananas'),
(32, 'Sweetened condensed milk'),
(33, 'Nilla wafers'),
(34, 'Fettuccine pasta'),
(35, 'Kosher salt'),
(36, 'Extra virgin olive oil'),
(37, 'Butter (unsalted)'),
(38, 'Garlic (minced)'),
(39, 'Parmesan cheese (freshly grated)'),
(40, 'All-purpose flour (cake recipe)'),
(41, 'Baking powder'),
(42, 'Granulated sugar (cake batter)'),
(43, 'Unsalted butter (room temp)'),
(44, 'Vanilla extract'),
(45, 'Buttermilk'),
(46, 'Powdered sugar'),
(47, 'Cream or milk'),
(48, 'Salmon fillets'),
(49, 'Italian herb seasoning blend'),
(50, 'Lemon'),
(51, 'Dry kidney beans'),
(52, 'Green bell pepper'),
(53, 'Celery'),
(54, 'Bay leaves'),
(55, 'Dried parsley'),
(56, 'Dried thyme'),
(57, 'Cajun seasoning'),
(58, 'Cayenne pepper'),
(59, 'Dried sage'),
(60, 'Andouille sausage'),
(61, 'Long grain white rice'),
(62, 'Condensed cream of mushroom soup'),
(63, 'Mayonnaise'),
(64, 'Frozen broccoli florets'),
(65, 'Sharp cheddar cheese'),
(66, 'Corn tortillas'),
(67, 'Flour tortillas'),
(68, 'Lettuce'),
(69, 'Tomatoes'),
(70, 'Red onions'),
(71, 'Mixed greens'),
(72, 'Avocado'),
(73, 'Cucumbers'),
(74, 'Green onions'),
(75, 'Fresh dill'),
(76, 'Jalapeño'),
(77, 'Crushed tomatoes'),
(78, 'Kidney beans (canned)'),
(79, 'Diced tomatoes (canned)'),
(80, 'Beef broth'),
(81, 'Beer'),
(82, 'Tomato paste'),
(83, 'Peaches'),
(84, 'Cinnamon');

#Mac and Cheese
INSERT INTO RecipeIngredients VALUES
(1,1,'1 lb'),
(1,2,'1/2 cup'),
(1,3, '1/2 cup'),
(1,4, '1 1/2 cups'),
(1,5,'2 1/2 cups'),
(1,6,'4 cups shredded'),
(1,7,'2 cups shredded'),
(1,8,'1/2 Tbsp'),
(1,9,'1/2 tsp'),
(1,10,'1/4 tsp');

#Meatloaf
INSERT INTO RecipeIngredients VALUES
(2,11,NULL),
(2,12,NULL),
(2,13,NULL),
(2,14,NULL),
(2,15,NULL),
(2,16,NULL),
(2,4,NULL),
(2,21,NULL),
(2,25,NULL),
(2,8,NULL),
(2,9,NULL),
(2,26,NULL),
(2,27,NULL),
(2,17,NULL),
(2,28,NULL);

#Biscuits
INSERT INTO RecipeIngredients VALUES
(3,3,'2 cups'),
(3,23,'1 tbsp'),
(3,24,'1 tbsp'),
(3,8,'1 tsp'),
(3,2,'6 tbsp'),
(3,4,'3/4 cup');

#Creamy Garlic Chicken
INSERT INTO RecipeIngredients VALUES
(4,29,NULL),
(4,3,NULL),
(4,8,NULL),
(4,9,NULL),
(4,22,NULL),
(4,2,NULL),
(4,13,NULL),
(4,12,NULL),
(4,18,NULL),
(4,19,NULL),
(4,17,NULL),
(4,20,NULL),
(4,21,NULL);

#Banana Pudding
INSERT INTO RecipeIngredients VALUES
(5,30,NULL),
(5,31,NULL),
(5,32,NULL),
(5,18,NULL),
(5,33,NULL);

#Chicken Alfredo
INSERT INTO RecipeIngredients VALUES
(6,34,'16 oz'),
(6,29,'1 lb'),
(6,25,'1 tsp'),
(6,35,'3/4 tsp'),
(6,9,'1/4 tsp'),
(6,36,'2 tbsp'),
(6,37,'1 tbsp'),
(6,37,'1/2 cup'),
(6,18,'2 cups'),
(6,38,'1 clove'),
(6,17,'3/4 tsp'),
(6,25,'3/4 tsp'),
(6,8,'1/4 tsp'),
(6,9,'1/4 tsp'),
(6,39,'2 cups');

#Vanilla Cake
INSERT INTO RecipeIngredients VALUES
(7,40,'2 1/2 cups'),
(7,41,'2 1/4 tsp'),
(7,8,'3/4 tsp'),
(7,42,'1 2/3 cups'),
(7,43,'3/4 cup'),
(7,15,'3'),
(7,44,'1 tbsp'),
(7,45,'1 cup'),
(7,43,'1 1/2 cups'),
(7,8,'1/4 tsp'),
(7,46,'5 cups'),
(7,47,'1/4 cup'),
(7,44,'2 tsp');

#Baked Salmon
INSERT INTO RecipeIngredients VALUES
(8,48,NULL),
(8,22,NULL),
(8,8,NULL),
(8,9,NULL),
(8,13,NULL),
(8,49,NULL),
(8,50,NULL);

#Louisana Red Beans and Rice
INSERT INTO RecipeIngredients VALUES
(9,51,'1 lb'),
(9,22,'1/4 cup'),
(9,12,'1 large'),
(9,52,'1'),
(9,53,'2 stalks'),
(9,13,'2 tbsp'),
(9,61,'2 cups'),
(9,54,'2'),
(9,55,'1 tbsp'),
(9,56,'1 tsp'),
(9,57,'1 tsp'),
(9,58,'1/2 tsp'),
(9,59,'1/4 tsp'),
(9,60,'1 lb'),
(9,8,NULL),
(9,9,NULL);

#Brocoli Cheese Casserole
INSERT INTO RecipeIngredients VALUES
(10,62,'1 can'),
(10,63,'1 cup'),
(10,15,'1 large'),
(10,12,'1/4 cup'),
(10,64,'3 packages'),
(10,65,'8 oz'),
(10,8,NULL),
(10,9,NULL),
(10,10,'1 dash');

#Tacos
INSERT INTO RecipeIngredients VALUES
(11,36,'1 tbsp'),
(11,11,'1 lb'),
(11,76,'1'),
(11,17,'1/2 tsp'),
(11,57,'2 tsp'),
(11,25,'2 tsp'),
(11,8,'1/2 tsp'),
(11,9,'1/2 tsp'),
(11,82,'2 tbsp'),
(11,66,NULL),
(11,67,NULL),
(11,68,NULL),
(11,65,NULL),
(11,69,NULL),
(11,70,NULL);

#Fluffy French Toast
INSERT INTO RecipeIngredients VALUES
(12,3,'1/4 cup'),
(12,4,'1 cup'),
(12,15,'3'),
(12,24,'1 tbsp'),
(12,44,'1 tsp'),
(12,86,'1/2 tsp'),
(12,8,'1 pinch'),
(12,85,'12 slices');

#Garden Salad
INSERT INTO RecipeIngredients VALUES
(13,22,'1/4 cup'),
(13,26,'2 tbsp'),
(13,9,'1/2 tsp'),
(13,8,'1/2 tsp'),
(13,71,'1 lb'),
(13,72,'1'),
(13,73,'1 cup'),
(13,69,'1 cup'),
(13,74,'1/4 cup'),
(13,75,'3 tbsp');

#Chili
INSERT INTO RecipeIngredients VALUES
(14,11,'2 lb'),
(14,12,'1'),
(14,76,'1'),
(14,13,'4 cloves'),
(14,57,'2.5 tbsp'),
(14,25,'1 tsp'),
(14,52,'1'),
(14,77,'14.5 oz'),
(14,78,'19 oz'),
(14,79,'14.5 oz'),
(14,80,'1.5 cups'),
(14,81,'1 cup'),
(14,82,'1 tbsp'),
(14,27,'1 tbsp'),
(14,8,NULL);

#Peach Cobbler
INSERT INTO RecipeIngredients VALUES
(15,83,'5 peaches'),
(15,24,'3/4 cup'),
(15,8,'1/4 tsp'),
(15,37,'6 tbsp'),
(15,3,'1 cup'),
(15,24,'1 cup'),
(15,41,'2 tsp'),
(15,8,'1/4 tsp'),
(15,4,'3/4 cup'),
(15,84,NULL);