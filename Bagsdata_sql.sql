CREATE TABLE bags (
bag_id INT PRIMARY KEY,
bag_name VARCHAR(50) NOT NULL,
brand VARCHAR(50),
category VARCHAR(50),
price DECIMAL(10, 2),
quantity_in_stock INT
);

INSERT INTO bags (bag_id, bag_name, brand, category, price, quantity_in_stock)
VALUES
(1, 'Voyager Backpack', 'Tumi', 'Backpack', 450.00, 75),
(2, 'Classic Duffle', 'Patagonia', 'Duffle', 120.00, 150),
(3, 'Heritage Tote', 'Herschel', 'Tote', 85.00, 200),
(4, 'Messenger Pro', 'Bellroy', 'Messenger Bag', 180.00, 60),
(5, 'City Sling', 'Fjallraven', 'Sling Bag', 65.00, 110);

select * from bags;

-- This adds new columns to the table.

ALTER TABLE bags ADD COLUMN material VARCHAR(50);
ALTER TABLE bags ADD COLUMN color VARCHAR(20) DEFAULT 'Black';
ALTER TABLE bags ADD COLUMN is_waterproof BOOLEAN;
ALTER TABLE bags ADD COLUMN strap_type VARCHAR(50);
ALTER TABLE bags ADD COLUMN compartment_count INT;

select * from bags;

-- This removes existing columns from the table.

ALTER TABLE bags DROP COLUMN material;
ALTER TABLE bags DROP COLUMN color;
ALTER TABLE bags DROP COLUMN is_waterproof;
ALTER TABLE bags DROP COLUMN strap_type;
ALTER TABLE bags DROP COLUMN compartment_count;

select * from bags;

-- This changes the data type or constraints of existing columns.

ALTER TABLE bags ALTER COLUMN price TYPE DECIMAL(12, 2);
ALTER TABLE bags ALTER COLUMN bag_name TYPE VARCHAR(100);
ALTER TABLE bags ALTER COLUMN quantity_in_stock TYPE SMALLINT;
ALTER TABLE bags ALTER COLUMN brand TYPE VARCHAR(50);
ALTER TABLE bags ALTER COLUMN bag_id TYPE INT;
ALTER TABLE bags ADD CONSTRAINT check_bag_id_positive CHECK (bag_id >= 0);

select * from bags;

-- This renames existing columns.

ALTER TABLE bags RENAME COLUMN bag_name TO product_name;
ALTER TABLE bags RENAME COLUMN quantity_in_stock TO current_stock;
ALTER TABLE bags RENAME COLUMN price TO unit_price;
ALTER TABLE bags RENAME COLUMN brand TO manufacturer;
ALTER TABLE bags RENAME COLUMN category TO product_category;

select * from bags;

-- This renames the entire table.

ALTER TABLE bags RENAME TO luggage;
ALTER TABLE luggage RENAME TO travel_gear;
ALTER TABLE travel_gear RENAME TO accessories;
ALTER TABLE accessories RENAME TO bag_inventory;
ALTER TABLE bag_inventory RENAME TO bags;

select * from bags;