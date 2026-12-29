create schema sales_data;

-- ------ ------------ --------- -----
create table customers(
id integer generated always as identity primary key,
name text not null,
email text unique not null,
city TEXT
);
create table orders(
id integer generated always as identity primary key,
customer_id integer  not null references customers(id),
product text not null,
amount numeric(10,2) not null check(amount>0),
created_at timestamptz default now()
);

insert into customers(name,email,city) values
('Asha','asha@example.com','Kathmandu'),
('Bikash','bikash@example.com','Pokhara'),
('Chitra','chitraexample.com','Kathmandu');

insert into orders(customer_id,product,amount) values
(1,'Laptop',85000),
(1,'Mouse',1200),
(2,'Keyboard',2500);



-- select (read data)
select * from customers c ;
select * from orders o ;
-- -- -- -- -- -- -- -- 

select name,city from customers c
where city ='Kathmandu'
order by name;

--remove case sensitivity
select name,city from customers c
where city ilike 'kathManDU'
order by name;

select name from customers where name ilike 'a%';

-- update and delete 
update customers set city='Lalitpur'
where name='Chitra'
returning *;

-- insert data
insert into customers (name,email) values
('Yogesh','yogeshtimsina61@gamil.com');

select * from customers c ;

-- delete 
delete from customers where name='Yogesh';

-- Fails: there is no customer 99
INSERT INTO orders (customer_id, product, amount) VALUES (99, 'Pen', 50);


-- Join
-- only customer with order inner join 
select c.name,o.product,o.amount
from customers c
join orders o on o.customer_id=c.id;

-- left join all customers even without orders
select c.name,o.product
from customers c
left join orders o on o.customer_id =c.id;

-- grouping
select c.name,count(o.id) as total_orders,sum(o.amount) as total_spent
from customers c
join orders o on c.id =o.customer_id 
group by c.id,c.name
having sum(o.amount)>2000
order by total_spent desc;

-- subqueries

select product,amount from orders 
where amount>(select avg(amount) from orders);

select name from customers c 
where not exists (select 1 from orders o where o.customer_id =c.id);

-- from  basic again
create table channels(
channel_id integer generated always as identity primary key,
handle text not null unique,
email text not null unique,
created_at TIMESTAMPTZ not null default now()
);

create table videos(
video_id integer generated always as identity primary key,
title text not null,
description text ,
duration_sec integer check(duration_sec>0),
slug text not null unique check(length(slug) between 1 and 50),
channel_id integer not null references channels(channel_id)
on delete cascade
);

create table comments(
comment_id integer generated always as identity primary key,
channel_id integer not null references channels(channel_id)
on delete set null ,
video_id integer not null references videos (video_id)
on delete cascade,
reply_to integer  references comments (comment_id)
on delete cascade,
body text not null,
created_at timestamptz not null default now(),
unique(channel_id,video_id,created_at) 
); 

-- MODIFYING

--  \d comments
-- ═══════════════════════════════════════════
-- CHANNELS (100)
-- ═══════════════════════════════════════════
INSERT INTO channels (handle, email, created_at) VALUES
('devdaily',          'devdaily@example.com',       '2024-01-15 09:00:00+00'),
('cookingwithluna',   'luna@example.com',           '2024-03-22 14:30:00+00'),
('trailrunner',       'trails@example.com',         '2024-06-10 07:45:00+00'),
('quantumbits',       'quantumbits@example.com',    '2024-02-01 10:00:00+00'),
('gardenhack',        'gardenhack@example.com',     '2024-04-18 08:00:00+00'),
('synthwavebeats',    'synthwavebeats@example.com', '2024-05-05 22:00:00+00'),
('mechanicmike',      'mechanicmike@example.com',   '2024-01-30 16:00:00+00'),
('datastories',       'datastories@example.com',    '2024-07-12 11:00:00+00'),
('yarnandwood',       'yarnandwood@example.com',    '2024-03-08 13:00:00+00'),
('climbreport',       'climbreport@example.com',    '2024-08-20 06:00:00+00'),
('pixelpainter',      'pixelpainter@example.com',   '2024-02-14 15:00:00+00'),
('fintechweekly',     'fintechweekly@example.com',  '2024-09-01 09:00:00+00'),
('bakingfromscratch', 'bakingfromscratch@example.com','2024-04-02 07:00:00+00'),
('astrophotog',       'astrophotog@example.com',    '2024-10-15 21:00:00+00'),
('rustlang',          'rustlang@example.com',       '2024-01-20 12:00:00+00'),
('urbanforaging',     'urbanforaging@example.com',  '2024-05-25 10:00:00+00'),
('k8sdeepdive',       'k8sdeepdive@example.com',    '2024-06-01 08:00:00+00'),
('minimalistliving',  'minimalistliving@example.com','2024-07-07 14:00:00+00'),
('roadtripdiaries',   'roadtripdiaries@example.com','2024-08-08 17:00:00+00'),
('chessopenings',     'chessopenings@example.com',  '2024-09-09 11:00:00+00'),
('sourdoughlab',      'sourdoughlab@example.com',   '2024-10-10 09:00:00+00'),
('gamedevjam',        'gamedevjam@example.com',     '2024-11-11 18:00:00+00'),
('birdwatching',      'birdwatching@example.com',   '2024-01-25 06:00:00+00'),
('welding101',        'welding101@example.com',     '2024-02-28 13:00:00+00'),
('linuxtips',         'linuxtips@example.com',      '2024-03-15 10:00:00+00'),
('fermentation',      'fermentation@example.com',   '2024-04-20 15:00:00+00'),
('surflog',           'surflog@example.com',        '2024-05-30 05:00:00+00'),
('mlfromscratch',     'mlfromscratch@example.com',  '2024-06-15 09:00:00+00'),
('potterywheel',      'potterywheel@example.com',   '2024-07-20 12:00:00+00'),
('hikingmaps',        'hikingmaps@example.com',     '2024-08-25 07:00:00+00'),
('cybersecpulse',     'cybersecpulse@example.com',  '2024-09-15 16:00:00+00'),
('homelab',           'homelab@example.com',        '2024-10-05 11:00:00+00'),
('noodlenation',      'noodlenation@example.com',   '2024-11-01 19:00:00+00'),
('woodworkingshop',   'woodworkingshop@example.com','2024-12-01 08:00:00+00'),
('skateboardlife',    'skateboardlife@example.com', '2024-01-10 14:00:00+00'),
('devopsdaily',       'devopsdaily@example.com',    '2024-02-05 10:00:00+00'),
('plantparent',       'plantparent@example.com',    '2024-03-10 09:00:00+00'),
('coldbrewco',        'coldbrewco@example.com',     '2024-04-15 07:00:00+00'),
('3dprintlab',        '3dprintlab@example.com',     '2024-05-10 12:00:00+00'),
('trailmix',          'trailmix@example.com',       '2024-06-20 16:00:00+00'),
('sqlwizard',         'sqlwizard@example.com',      '2024-07-05 10:00:00+00'),
('macroshoot',        'macroshoot@example.com',     '2024-08-10 13:00:00+00'),
('brotbaker',         'brotbaker@example.com',      '2024-09-20 06:00:00+00'),
('dronepilot',        'dronepilot@example.com',     '2024-10-20 08:00:00+00'),
('lowlevel',          'lowlevel@example.com',       '2024-11-20 11:00:00+00'),
('compostking',       'compostking@example.com',    '2024-12-10 09:00:00+00'),
('boardgamesnight',   'boardgamesnight@example.com','2024-01-05 20:00:00+00'),
('cyclingpro',        'cyclingpro@example.com',     '2024-02-10 07:00:00+00'),
('regexmaster',       'regexmaster@example.com',    '2024-03-20 15:00:00+00'),
('knotwork',          'knotwork@example.com',       '2024-04-25 10:00:00+00'),
('streetfood',        'streetfood@example.com',     '2024-05-15 18:00:00+00'),
('nasaexplains',      'nasaexplains@example.com',   '2024-06-05 12:00:00+00'),
('gitflow',           'gitflow@example.com',        '2024-07-15 09:00:00+00'),
('aquascaping',       'aquascaping@example.com',    '2024-08-05 14:00:00+00'),
('pastafromscratch',  'pastafromscratch@example.com','2024-09-10 11:00:00+00'),
('mountainbike',      'mountainbike@example.com',   '2024-10-01 06:00:00+00'),
('wasmtime',          'wasmtime@example.com',       '2024-11-05 10:00:00+00'),
('canningclub',       'canningclub@example.com',    '2024-12-05 13:00:00+00'),
('trailshoes',        'trailshoes@example.com',     '2024-01-08 08:00:00+00'),
('dockerdeepdive',    'dockerdeepdive@example.com', '2024-02-12 09:00:00+00'),
('herbharvest',       'herbharvest@example.com',    '2024-03-18 07:00:00+00'),
('ramennation',       'ramennation@example.com',    '2024-04-08 19:00:00+00'),
('climbingbeta',      'climbingbeta@example.com',   '2024-05-20 10:00:00+00'),
('postgresperf',      'postgresperf@example.com',   '2024-06-25 11:00:00+00'),
('breadclub',         'breadclub@example.com',      '2024-07-25 08:00:00+00'),
('hikewild',          'hikewild@example.com',       '2024-08-15 05:00:00+00'),
('apifirst',          'apifirst@example.com',       '2024-09-25 12:00:00+00'),
('pizzanight',        'pizzanight@example.com',     '2024-10-12 17:00:00+00'),
('kayakadventure',    'kayakadventure@example.com', '2024-11-15 06:00:00+00'),
('systemdesign',      'systemdesign@example.com',   '2024-12-15 10:00:00+00'),
('picklingpro',       'picklingpro@example.com',    '2024-01-12 14:00:00+00'),
('trailcam',          'trailcam@example.com',       '2024-02-08 07:00:00+00'),
('rustasync',         'rustasync@example.com',      '2024-03-25 11:00:00+00'),
('tacosunday',        'tacosunday@example.com',     '2024-04-12 18:00:00+00'),
('bouldering',        'bouldering@example.com',     '2024-05-08 09:00:00+00'),
('dataviz',           'dataviz@example.com',        '2024-06-18 13:00:00+00'),
('sourdoughclub',     'sourdoughclub@example.com',  '2024-07-10 08:00:00+00'),
('trailhead',         'trailhead@example.com',      '2024-08-28 06:00:00+00'),
('microservices',     'microservices@example.com',  '2024-09-18 10:00:00+00'),
('fermentlab',        'fermentlab@example.com',     '2024-10-25 15:00:00+00'),
('trailblaze',        'trailblaze@example.com',     '2024-11-25 07:00:00+00'),
('codegolf',          'codegolf@example.com',       '2024-12-20 12:00:00+00'),
('compost101',        'compost101@example.com',     '2024-01-18 09:00:00+00'),
('trailrunner2',      'trailrunner2@example.com',   '2024-02-22 06:00:00+00'),
('sqltuning',         'sqltuning@example.com',      '2024-03-05 10:00:00+00'),
('bakinglab',         'bakinglab@example.com',      '2024-04-05 07:00:00+00'),
('trailmix2',         'trailmix2@example.com',      '2024-05-05 14:00:00+00'),
('devtools',          'devtools@example.com',       '2024-06-08 11:00:00+00'),
('noodlebar',         'noodlebar@example.com',      '2024-07-18 19:00:00+00'),
('hikemore',          'hikemore@example.com',       '2024-08-08 05:00:00+00'),
('cloudnative',       'cloudnative@example.com',    '2024-09-05 10:00:00+00'),
('picklemaker',       'picklemaker@example.com',    '2024-10-18 13:00:00+00'),
('trailrun',          'trailrun@example.com',       '2024-11-08 07:00:00+00'),
('queryplan',         'queryplan@example.com',      '2024-12-08 09:00:00+00'),
('breadlab',          'breadlab@example.com',       '2024-01-22 08:00:00+00'),
('trailcrew',         'trailcrew@example.com',      '2024-02-15 06:00:00+00'),
('devperf',           'devperf@example.com',        '2024-03-28 11:00:00+00'),
('tastylab',          'tastylab@example.com',       '2024-04-22 18:00:00+00'),
('trailgo',           'trailgo@example.com',        '2024-05-28 07:00:00+00');

INSERT INTO channels (handle, email, created_at) VALUES
('trailgo2', 'trailgo2@example.com', '2024-06-01 08:00:00+00'); 
select count(*) from channels;
-- ═══════════════════════════════════════════
-- VIDEOS (100)
-- ═══════════════════════════════════════════  


INSERT INTO videos (title, description, duration_sec, slug, channel_id) VALUES
('Postgres Identity Columns Explained', 'A deep dive into generated always as identity', 482, 'postgres-identity-columns', 1),
('Building a REST API in 30 Minutes', 'From zero to deployed with Express', 1847, 'build-rest-api-30-min', 1),
('5-Minute Garlic Butter Pasta', 'Weeknight dinner, no stress', 312, 'garlic-butter-pasta', 2),
('Sourdough Starter Troubleshooting', 'Why your starter is flat and what to do', 724, 'sourdough-starter-fix', 2),
('Dawn Patrol: Boulder Ridge Trail', '4km loop with switchbacks', 956, 'boulder-ridge-dawn-patrol', 3),
('Trail Running Form: 3 Cues', 'Quick form check before your next run', 288, 'trail-running-form-3-cues', 3),
('Quantum Error Correction Basics', 'Surface codes in plain English', 1245, 'quantum-error-correction', 4),
('Composting 101: Brown vs Green', 'The carbon to nitrogen ratio explained', 678, 'composting-brown-green', 5),
('Synthwave Production Tips', 'Layering pads and arps in Ableton', 1532, 'synthwave-production-tips', 6),
('DIY Brake Pad Replacement', '2015 Honda Civic front brakes', 894, 'diy-brake-pad-replacement', 7),
('Visualizing Climate Data', 'Matplotlib meets real datasets', 1102, 'visualizing-climate-data', 8),
('Macrame Plant Hanger Tutorial', 'Beginner-friendly pattern', 756, 'macrame-plant-hanger', 9),
('Crag Report: Smith Rock', 'New beta on 4 routes', 1423, 'crag-report-smith-rock', 10),
('Pixel Art Landscape in 20 Min', 'Using Aseprite and a 32x32 grid', 1200, 'pixel-art-landscape', 11),
('Open Banking API Deep Dive', 'PSD2 and the future of fintech', 987, 'open-banking-api', 12),
('Sourdough Croissants from Scratch', 'Lamination + fermentation', 1654, 'sourdough-croissants', 13),
('Milky Way Over the Desert', 'Narrowband stacking in 45 min', 2100, 'milky-way-desert', 14),
('Rust Ownership in 15 Minutes', 'Move semantics without the jargon', 900, 'rust-ownership-15-min', 15),
('Foraging Wild Garlic', 'Where to find ramsons in spring', 543, 'foraging-wild-garlic', 16),
('Kubernetes Networking Explained', 'CNI plugins and service mesh', 1345, 'k8s-networking-explained', 17),
('Decluttering My Garage', 'Before and after, what I kept', 876, 'decluttering-garage', 18),
('I-90 Road Trip: Seattle to NYC', 'Day 3 through the Adirondacks', 2340, 'i90-road-trip-day3', 19),
('Sicilian Defense: Najdorf', 'Key lines and traps', 1890, 'sicilian-najdorf', 20),
('Starter Maintenance Schedule', 'Weekly feeding vs refrigeration', 432, 'starter-maintenance', 21),
('48-Hour Game Jam Postmortem', 'What worked and what failed', 1123, 'game-jam-postmortem', 22),
('Backyard Birds of Spring', '12 species and their calls', 654, 'backyard-birds-spring', 23),
('MIG Welding: First Pass', 'Stick vs MIG for beginners', 789, 'mig-welding-first-pass', 24),
('tmux for Developers', 'Window and pane management', 567, 'tmux-for-developers', 25),
('Hot Sauce from Scratch', 'Fermented jalapeño habanero blend', 912, 'hot-sauce-from-scratch', 26),
('Surf Report: North Shore', 'Winter swells and lineups', 445, 'surf-report-north-shore', 27),
('Neural Net from Scratch', 'Backprop in NumPy, no frameworks', 1678, 'neural-net-from-scratch', 28),
('Throwing a Mug on the Wheel', 'Centering to trimming', 1345, 'throwing-mug-wheel', 29),
('Trail Maps for the Pacific Crest', 'Section 7: Sierra High Route', 823, 'pct-sierra-high-route', 30),
('Zero Trust Architecture', 'Beyond the perimeter model', 1234, 'zero-trust-architecture', 31),
('Homelab: Proxmox Cluster', '3 nodes, 48 cores, under $500', 1567, 'homelab-proxmox-cluster', 32),
('Udon Noodles at Home', 'Fresh noodles in 40 minutes', 2400, 'udon-noodles-home', 33),
('Shaker Table Build', 'From rough lumber to finished', 2100, 'shaker-table-build', 34),
('Ollie and Pop Shoveit', 'Basic trick breakdown', 345, 'ollie-pop-shoveit', 35),
('CI/CD with GitHub Actions', 'Multi-stage builds and caching', 1098, 'ci-cd-github-actions', 36),
('Monstera Care Guide', 'Light, water, and propagation', 678, 'monstera-care-guide', 37),
('Cold Brew: 4 Methods Compared', 'Ratio, time, and grind size', 834, 'cold-brew-4-methods', 38),
('Printing a Gear Assembly', 'PETG vs TPU for functional parts', 1123, 'printing-gear-assembly', 39),
('Trail Mix for Endurance', 'Macro targets for 6+ hour efforts', 456, 'trail-mix-endurance', 40),
('Window Functions in Postgres', 'RANK, DENSE_RANK, and LAG', 987, 'window-functions-postgres', 41),
('Macro Photography: Water Drops', 'Rig setup and lighting', 1234, 'macro-water-drops', 42),
('Rye Bread: 100% Whole Grain', 'Hydration and crumb structure', 1456, 'rye-bread-100-whole', 43),
('FPV Drone: First Flight', 'Building and flying a 5" freestyle quad', 1678, 'fpv-drone-first-flight', 44),
('Writing a Simple Shellcode', 'x86-64, no syscalls library', 1890, 'simple-shellcode-x86', 45),
('Compost Bin Build: 3 Bin System', 'Pallet construction and airflow', 987, 'compost-bin-3-system', 46),
('Board Game Night: Strategy Picks', 'Top 5 for 2-4 players', 1345, 'board-game-strategy-picks', 47),
('Cycling: Winter Training Plan', 'Base phase on a trainer', 765, 'cycling-winter-training', 48),
('Regex for Log Parsing', 'Extracting timestamps and error codes', 543, 'regex-log-parsing', 49),
('Celtic Knot: Trinity Pattern', 'Card and pencil method', 876, 'celtic-knot-trinity', 50),
('Street Food: Bangkok', '7 stalls, 3 baht to 150 baht', 1567, 'street-food-bangkok', 51),
('James Webb: First Deep Field', 'What the data actually shows', 1234, 'jwst-first-deep-field', 52),
('Git Rebase vs Merge', 'When to use which, and why', 654, 'git-rebase-vs-merge', 53),
('Aquascape: Iwagumi Layout', 'Seiryu stone and dwarf hairgrass', 1456, 'aquascape-iwagumi', 54),
('Fresh Pasta: Tagliatelle', 'Rolling, cutting, and cooking', 987, 'fresh-pasta-tagliatelle', 55),
('Mountain Bike: Trail Building', 'Reading terrain and setting features', 1123, 'mtb-trail-building', 56),
('WebAssembly for Python', 'Pyodide and the browser runtime', 1345, 'wasm-for-python', 57),
('Canning Tomatoes: Water Bath', 'Sanitization and headspace', 876, 'canning-tomatoes-water-bath', 58),
('Trail Shoe Review: 2024', '10 shoes, 500km each', 1678, 'trail-shoe-review-2024', 59),
('Docker Compose: Multi-Service', 'Networking, volumes, and health checks', 1234, 'docker-compose-multi', 60),
('Herb Garden in 6 Months', 'What survived and what died', 789, 'herb-garden-6-months', 61),
('Tonkotsu Ramen at Home', '12-hour bone broth, chashu, egg', 2340, 'tonkotsu-ramen-home', 62),
('Bouldering: V0 to V4', 'Training progression and tips', 1098, 'bouldering-v0-to-v4', 63),
('Postgres Index Tuning', 'B-tree vs GIN vs BRIN, when to use each', 1456, 'postgres-index-tuning', 64),
('No-Knead Bread: 24-Hour', 'Overnight fridge method', 678, 'no-knead-bread-24h', 65),
('Wild Camping: Rules and Spots', 'Legal wild camping in Europe', 987, 'wild-camping-rules', 66),
('API Design: REST vs GraphQL', 'Trade-offs and when to pick each', 1234, 'api-rest-vs-graphql', 67),
('Neapolitan Pizza: 72-Hour Dough', 'High hydration, wood-fired oven', 1567, 'neapolitan-pizza-72h', 68),
('Kayak: River Class II-III', 'Reading water and eddy hopping', 1345, 'kayak-river-class-ii', 69),
('System Design: URL Shortener', 'Snowflake IDs, caching, and redirects', 1890, 'system-design-url-shortener', 70),
('Pickled Vegetables: 5 Recipes', 'Cucumber, carrot, radish, green tomato, okra', 1123, 'pickled-vegetables-5', 71),
('Trail Cam: Deer Season', 'What 3 months of footage showed', 789, 'trail-cam-deer-season', 72),
('Rust Async: Tokio Internals', 'Tasks, wakers, and the runtime', 1567, 'rust-async-tokio', 73),
('Taco Tuesday: Birria', 'Consommé for dipping, made from scratch', 1234, 'taco-tuesday-birria', 74),
('Bouldering: Campus Training', 'Progression and injury prevention', 654, 'bouldering-campus-training', 75),
('Data Viz: Choosing the Right Chart', 'When to use scatter vs line vs bar', 876, 'data-viz-right-chart', 76),
('Sourdough: Shaping and Scoring', 'Pre-shape, final shape, and blade work', 987, 'sourdough-shaping-scoring', 77),
('Trailhead: App Review', 'Offline maps and elevation profiles', 432, 'trailhead-app-review', 78),
('Microservices: Saga Pattern', 'Choreography vs orchestration', 1456, 'microservices-saga-pattern', 79),
('Kombucha: First Brew', 'SCOBY care and troubleshooting', 1123, 'kombucha-first-brew', 80),
('Trail Blazing: Color Codes', 'How to read and set blazes', 567, 'trail-blazing-color-codes', 81),
('Code Golf: Collatz in 30 Bytes', 'Python, JS, and C solutions', 345, 'code-golf-collatz', 82),
('Compost: Troubleshooting Odor', 'Too wet, too hot, or too cold', 678, 'compost-troubleshooting-odor', 83),
('Trail Run: 50km Ultra Prep', 'Nutrition, gear, and pacing', 1678, 'trail-run-50km-prep', 84),
('SQL Query Plan Reading', 'Seq scan vs index scan, cost estimation', 1234, 'sql-query-plan-reading', 85),
('Baking: Lamination Basics', 'Butter block, folds, and rest', 1456, 'baking-lamination-basics', 86),
('Trail Mix: Calorie Density', 'Grams per 100 kcal for ultrarunning', 456, 'trail-mix-calorie-density', 87),
('Dev Tools: VS Code Extensions', 'Top 10 that actually save time', 876, 'vs-code-extensions-top10', 88),
('Noodle Bar: Dan Dan Mian', 'Sichuan peppercorn oil and pork filling', 1345, 'noodle-bar-dan-dan', 89),
('Hike More: Desert Trails', '5 trails under 10km, low elevation gain', 987, 'hike-more-desert-trails', 90),
('Cloud Native: Service Mesh', 'Istio vs Linkerd, what you actually need', 1567, 'cloud-native-service-mesh', 91),
('Pickle Maker: Brine vs Vinegar', 'Fermentation vs preservation', 789, 'pickle-brine-vs-vinegar', 92),
('Trail Run: Gear Checklist', 'What to carry for 20km in the mountains', 543, 'trail-run-gear-checklist', 93),
('Query Plan: EXPLAIN ANALYZE', 'Reading actual vs estimated rows', 1123, 'query-plan-explain-analyze', 94),
('Bread Lab: Hydration Curve', '65% to 90%, what happens to crumb', 1234, 'bread-lab-hydration-curve', 95),
('Trail Crew: Group Etiquette', 'Pacing, breaks, and leaving no trace', 654, 'trail-crew-group-etiquette', 96),
('Dev Perf: Profiling Node.js', 'CPU, heap, and event loop lag', 1345, 'dev-perf-profiling-node', 97),
('Taste Lab: Acid Balancing', 'How to fix a sauce that is too sweet or too flat', 876, 'taste-lab-acid-balancing', 98),
('Trail Go: GPS vs Map', 'When to trust which, and why', 567, 'trail-go-gps-vs-map', 99),
('Postgres: Partitioning', 'Range, list, and hash, with real examples', 1456, 'postgres-partitioning', 100),
('Baking: Yeast vs Sourdough', 'Flavor, structure, and schedule', 1123, 'baking-yeast-vs-sourdough', 100),
('Trail: Scrambling Basics', 'Hands-on terrain, when to bail', 987, 'trail-scrambling-basics', 100);

-- ═══════════════════════════════════════════
-- COMMENTS (120, including replies)
-- ═══════════════════════════════════════════
INSERT INTO comments (channel_id, video_id, reply_to, body, created_at) VALUES
(1, 212, (SELECT comment_id FROM comments WHERE channel_id=1 AND video_id=212 AND created_at='2024-07-01 11:30:00+00'), 'Same behaviour since 10, no changes in 15.', '2024-07-01 12:05:00+00'),
(1, 213, (SELECT comment_id FROM comments WHERE channel_id=1 AND video_id=213 AND created_at='2024-07-02 10:15:00+00'), 'I use express-rate-limit, works great with the middleware chain.', '2024-07-02 11:00:00+00'),
(2, 215, (SELECT comment_id FROM comments WHERE channel_id=2 AND video_id=215 AND created_at='2024-07-04 08:20:00+00'), 'Same here, switching to 1:2:1 fixed it overnight.', '2024-07-04 09:15:00+00'),
(2, 215, (SELECT comment_id FROM comments WHERE channel_id=2 AND video_id=215 AND created_at='2024-07-04 10:00:00+00'), 'That is acetone, normal during stress. Feed it twice and it clears up.', '2024-07-04 10:45:00+00'),
(3, 217, (SELECT comment_id FROM comments WHERE channel_id=3 AND video_id=217 AND created_at='2024-07-05 15:30:00+00'), 'Shorten your stride and increase cadence. Think "quick feet".', '2024-07-05 16:00:00+00'),
(4, 218, (SELECT comment_id FROM comments WHERE channel_id=4 AND video_id=218 AND created_at='2024-07-06 10:30:00+00'), 'Logical qubit needs ~1000 physical qubits at current error rates.', '2024-07-06 11:15:00+00'),
(5, 219, (SELECT comment_id FROM comments WHERE channel_id=5 AND video_id=219 AND created_at='2024-07-07 13:00:00+00'), 'Turn every 2 weeks. Without turning it gets anaerobic at the bottom.', '2024-07-07 14:00:00+00'),
(6, 220, (SELECT comment_id FROM comments WHERE channel_id=6 AND video_id=220 AND created_at='2024-07-08 21:00:00+00'), 'Moog Sub 37 with a bit of chorus and lowpass at 800Hz.', '2024-07-08 22:00:00+00'),
(7, 221, (SELECT comment_id FROM comments WHERE channel_id=7 AND video_id=221 AND created_at='2024-07-09 09:30:00+00'), 'Spec is 25 Nm. I use a torque wrench for everything on the car.', '2024-07-09 10:00:00+00'),
(8, 222, (SELECT comment_id FROM comments WHERE channel_id=8 AND video_id=222 AND created_at='2024-07-10 12:00:00+00'), 'It is the NOAA GISTEMP v4, linked in the description.', '2024-07-10 13:00:00+00'),
(9, 223, (SELECT comment_id FROM comments WHERE channel_id=9 AND video_id=223 AND created_at='2024-07-11 16:00:00+00'), 'Worsted weight (4) is perfect. DK works too but the hanger will be more delicate.', '2024-07-11 17:00:00+00'),
(10, 224, (SELECT comment_id FROM comments WHERE channel_id=10 AND video_id=224 AND created_at='2024-07-12 08:00:00+00'), 'Mostly yes, the shaded faces get thin ice but the sun-facing slabs are fine.', '2024-07-12 09:00:00+00'),
(11, 225, (SELECT comment_id FROM comments WHERE channel_id=11 AND video_id=225 AND created_at='2024-07-13 15:00:00+00'), '16 colors for the sky, 32 for the foreground. Total 48 but they are shared.', '2024-07-13 16:00:00+00'),
(12, 226, (SELECT comment_id FROM comments WHERE channel_id=12 AND video_id=226 AND created_at='2024-07-14 10:00:00+00'), 'PSD3 is in draft. UK banks are still on PSD2 but preparing for the switch.', '2024-07-14 11:00:00+00'),
(13, 227, (SELECT comment_id FROM comments WHERE channel_id=13 AND video_id=227 AND created_at='2024-07-15 08:00:00+00'), 'Butter should be firm but not hard. If it leaks your kitchen is too warm. Aim for 18°C.', '2024-07-15 09:00:00+00'),
(14, 228, (SELECT comment_id FROM comments WHERE channel_id=14 AND video_id=228 AND created_at='2024-07-16 22:00:00+00'), '30 min subs at ISO 1600. For Ha noise, try shorter subs (10 min) and more of them.', '2024-07-16 23:00:00+00'),
(15, 229, (SELECT comment_id FROM comments WHERE channel_id=15 AND video_id=229 AND created_at='2024-07-17 11:00:00+00'), 'Ownership rules are the same across editions. The 2024 edition is about default changes.', '2024-07-17 12:00:00+00'),
(16, 230, (SELECT comment_id FROM comments WHERE channel_id=16 AND video_id=230 AND created_at='2024-07-18 11:00:00+00'), 'Crush a leaf. Ramsons smells like garlic, lily of the valley does not.', '2024-07-18 12:00:00+00'),
(17, 231, (SELECT comment_id FROM comments WHERE channel_id=17 AND video_id=231 AND created_at='2024-07-19 09:00:00+00'), 'Cilium with eBPF can replace most of what Istio does at the L4/L7 layer.', '2024-07-19 10:00:00+00'),
(18, 232, (SELECT comment_id FROM comments WHERE channel_id=18 AND video_id=232 AND created_at='2024-07-20 15:00:00+00'), 'Half donated, half sold on the local marketplace. The power tools went fast.', '2024-07-20 16:00:00+00'),
(19, 233, (SELECT comment_id FROM comments WHERE channel_id=19 AND video_id=233 AND created_at='2024-07-21 18:00:00+00'), 'About 6-7 hours. We stopped in Lake Placid for the night on day 3.', '2024-07-21 19:00:00+00'),
(20, 234, (SELECT comment_id FROM comments WHERE channel_id=20 AND video_id=234 AND created_at='2024-07-22 12:00:00+00'), 'That is the next video. Coming next week.', '2024-07-22 13:00:00+00'),
(21, 235, (SELECT comment_id FROM comments WHERE channel_id=21 AND video_id=235 AND created_at='2024-07-23 09:00:00+00'), 'Up to 2 weeks. Beyond that it starts to get acidic and you need to dilute.', '2024-07-23 10:00:00+00'),
(22, 236, (SELECT comment_id FROM comments WHERE channel_id=22 AND video_id=236 AND created_at='2024-07-24 19:00:00+00'), 'Godot. The 2D workflow is so fast for a jam. Unity felt too heavy.', '2024-07-24 20:00:00+00'),
(23, 237, (SELECT comment_id FROM comments WHERE channel_id=23 AND video_id=237 AND created_at='2024-07-25 07:00:00+00'), 'Merlin app for audio ID, Sibley guide for visual. They complement each other well.', '2024-07-25 08:00:00+00'),
(24, 238, (SELECT comment_id FROM comments WHERE channel_id=24 AND video_id=238 AND created_at='2024-07-26 14:00:00+00'), 'Around 220-240A. If the puddle looks too wide you are too hot.', '2024-07-26 15:00:00+00'),
(25, 239, (SELECT comment_id FROM comments WHERE channel_id=25 AND video_id=239 AND created_at='2024-07-27 11:00:00+00'), 'Yes, that is one of its main selling points. Detach and reattach and your sessions are intact.', '2024-07-27 12:00:00+00'),
(26, 240, (SELECT comment_id FROM comments WHERE channel_id=26 AND video_id=240 AND created_at='2024-07-28 16:00:00+00'), '3:1 by weight. Adjust to taste but the habanero is the backbone.', '2024-07-28 17:00:00+00'),
(27, 241, (SELECT comment_id FROM comments WHERE channel_id=27 AND video_id=241 AND created_at='2024-07-29 06:00:00+00'), 'Waves were 8-10 ft. I ride a 6"2 shortboard for that size.', '2024-07-29 07:00:00+00'),
(28, 242, (SELECT comment_id FROM comments WHERE channel_id=28 AND video_id=242 AND created_at='2024-07-30 10:00:00+00'), 'The math is the same, the gradient flow through conv layers is just a bit more complex.', '2024-07-30 11:00:00+00'),
(29, 243, (SELECT comment_id FROM comments WHERE channel_id=29 AND video_id=243 AND created_at='2024-07-31 13:00:00+00'), 'Speckled stoneware. Pinholes are usually from a glaze that is too thick or a firing that ramps too fast.', '2024-07-31 14:00:00+00'),
(30, 244, (SELECT comment_id FROM comments WHERE channel_id=30 AND video_id=244 AND created_at='2024-08-01 07:00:00+00'), 'About 4 days. We bailed one day due to weather.', '2024-08-01 08:00:00+00'),
(31, 245, (SELECT comment_id FROM comments WHERE channel_id=31 AND video_id=245 AND created_at='2024-08-02 17:00:00+00'), 'Yes, device posture is one of the signals. FIDO2 keys are the current best practice.', '2024-08-02 18:00:00+00'),
(32, 246, (SELECT comment_id FROM comments WHERE channel_id=32 AND video_id=246 AND created_at='2024-08-03 12:00:00+00'), 'Each node is an i5-12400. For VLANs I use a Linux bridge with tagged interfaces.', '2024-08-03 13:00:00+00'),
(33, 247, (SELECT comment_id FROM comments WHERE channel_id=33 AND video_id=247 AND created_at='2024-08-04 20:00:00+00'), '100% bread flour (high protein). Yes, freeze them uncooked on a tray then bag them.', '2024-08-04 21:00:00+00'),
(34, 248, (SELECT comment_id FROM comments WHERE channel_id=34 AND video_id=248 AND created_at='2024-08-05 09:00:00+00'), 'Festool Domino for the dados. Finish is Boesky oil, fully food-safe and easy to maintain.', '2024-08-05 10:00:00+00'),
(35, 249, (SELECT comment_id FROM comments WHERE channel_id=35 AND video_id=249 AND created_at='2024-08-06 15:00:00+00'), 'About 3 weeks of daily practice. I ride a Baker Old Skool, 8.125" wide.', '2024-08-06 16:00:00+00'),
(36, 250, (SELECT comment_id FROM comments WHERE channel_id=36 AND video_id=250 AND created_at='2024-08-07 11:00:00+00'), 'Yes, use the actions/cache action with the package-lock.json as the key.', '2024-08-07 12:00:00+00'),
(37, 251, (SELECT comment_id FROM comments WHERE channel_id=37 AND video_id=251 AND created_at='2024-08-08 10:00:00+00'), 'Moving is a common trigger. Give it 2 weeks to adjust. If it keeps dropping, check for root rot.', '2024-08-08 11:00:00+00'),
(38, 252, (SELECT comment_id FROM comments WHERE channel_id=38 AND video_id=252 AND created_at='2024-08-09 08:00:00+00'), 'I use a fine mesh cloth. Paper does add that flavor. If you must use paper, pre-wet it.', '2024-08-09 09:00:00+00'),
(39, 253, (SELECT comment_id FROM comments WHERE channel_id=39 AND video_id=253 AND created_at='2024-08-10 13:00:00+00'), 'PETG at 230°C nozzle, 80°C bed, 0.2mm layers. For warping, reduce cooling fan to 50%.', '2024-08-10 14:00:00+00'),
(40, 254, (SELECT comment_id FROM comments WHERE channel_id=40 AND video_id=254 AND created_at='2024-08-11 17:00:00+00'), 'Gels are separate. The trail mix is for steady-state fuel, gels are for surges.', '2024-08-11 18:00:00+00'),
(41, 255, (SELECT comment_id FROM comments WHERE channel_id=41 AND video_id=255 AND created_at='2024-08-12 11:00:00+00'), 'Yes, the syntax is identical. SQL Server has had window functions since 2005.', '2024-08-12 12:00:00+00'),
(42, 256, (SELECT comment_id FROM comments WHERE channel_id=42 AND video_id=256 AND created_at='2024-08-13 14:00:00+00'), '100mm f/2.8 macro. For DOF I stack 20-30 frames and merge in Helicon Focus.', '2024-08-13 15:00:00+00'),
(43, 257, (SELECT comment_id FROM comments WHERE channel_id=43 AND video_id=257 AND created_at='2024-08-14 07:00:00+00'), '85% hydration with a 20% levain. Rye needs more water than wheat. Try 80% as a starting point.', '2024-08-14 08:00:00+00'),
(44, 258, (SELECT comment_id FROM comments WHERE channel_id=44 AND video_id=258 AND created_at='2024-08-15 09:00:00+00'), 'BetaFPV SuperG. The range is better and the sticks feel smoother.', '2024-08-15 10:00:00+00'),
(45, 259, (SELECT comment_id FROM comments WHERE channel_id=45 AND video_id=259 AND created_at='2024-08-16 12:00:00+00'), 'You would need to disable CFG or use a different approach. The video targets Linux x86-64.', '2024-08-16 13:00:00+00'),
(46, 260, (SELECT comment_id FROM comments WHERE channel_id=46 AND video_id=260 AND created_at='2024-08-17 10:00:00+00'), '1 cubic meter minimum per bin. For a small yard, 3 pallet bins stacked side by side works well.', '2024-08-17 11:00:00+00'),
(47, 261, (SELECT comment_id FROM comments WHERE channel_id=47 AND video_id=261 AND created_at='2024-08-18 21:00:00+00'), 'Patchwork and 7 Wonders Duel are both excellent at 2 players.', '2024-08-18 22:00:00+00'),
(48, 262, (SELECT comment_id FROM comments WHERE channel_id=48 AND video_id=262 AND created_at='2024-08-19 08:00:00+00'), 'For a recreational rider, base is 75-85% of FTP. You should be able to hold it for 2+ hours.', '2024-08-19 09:00:00+00'),
(49, 263, (SELECT comment_id FROM comments WHERE channel_id=49 AND video_id=263 AND created_at='2024-08-20 16:00:00+00'), 'Production. We pipe it through a small Go service that writes structured events.', '2024-08-20 17:00:00+00'),
(50, 264, (SELECT comment_id FROM comments WHERE channel_id=50 AND video_id=264 AND created_at='2024-08-21 11:00:00+00'), 'I use 8x8 inches. 5x5 is too small for the trinity pattern.', '2024-08-21 12:00:00+00'),
(51, 265, (SELECT comment_id FROM comments WHERE channel_id=51 AND video_id=265 AND created_at='2024-08-22 19:00:00+00'), 'Som tam was 50 baht. Night market video is in the works, probably next month.', '2024-08-22 20:00:00+00'),
(52, 266, (SELECT comment_id FROM comments WHERE channel_id=52 AND video_id=266 AND created_at='2024-08-23 13:00:00+00'), 'Yes, the full dataset was released and there are papers coming out on it for the next few years.', '2024-08-23 14:00:00+00'),
(53, 267, (SELECT comment_id FROM comments WHERE channel_id=53 AND video_id=267 AND created_at='2024-08-24 11:00:00+00'), 'A merge queue is basically an automated rebase with conflict resolution.', '2024-08-24 12:00:00+00'),
(54, 268, (SELECT comment_id FROM comments WHERE channel_id=54 AND video_id=268 AND created_at='2024-08-25 15:00:00+00'), 'I run 30 ppm via a drop counter. Algae on the glass is usually too much light or nutrient.', '2024-08-25 16:00:00+00'),
(55, 269, (SELECT comment_id FROM comments WHERE channel_id=55 AND video_id=269 AND created_at='2024-08-26 12:00:00+00'), 'Room temperature water is fine. The friction from rolling warms it up anyway.', '2024-08-26 13:00:00+00'),
(56, 270, (SELECT comment_id FROM comments WHERE channel_id=56 AND video_id=270 AND created_at='2024-08-27 07:00:00+00'), 'A round-point shovel for the berms and a flat mattock for the cut. A rake for smoothing.', '2024-08-27 08:00:00+00');  

-- basic join
select v.title,c.handle
from videos v
join channels c 
on v.channel_id =c.channel_id ;

-- left join
select v.title,c.handle
from channels c 
left join videos v 
on v.channel_id =c.channel_id ;

select c.handle,coalesce(v.title,'(no videos)')
from channels c 
left join videos v 
on v.channel_id =c.channel_id ;
-- (left side table ma null aaunu ko satta no videos as a message aauxa)


-- UPDATE JOIN
CREATE TABLE product_segment (
    id SERIAL PRIMARY KEY,
    segment VARCHAR NOT NULL,
    discount NUMERIC (4, 2)
);


INSERT INTO
    product_segment (segment, discount)
VALUES
    ('Grand Luxury', 0.05),
    ('Luxury', 0.06),
    ('Mass', 0.1);

CREATE TABLE product(
    id SERIAL PRIMARY KEY,
    name VARCHAR NOT NULL,
    price NUMERIC(10,2),
    net_price NUMERIC(10,2),
    segment_id INT NOT NULL,
    FOREIGN KEY(segment_id) REFERENCES product_segment(id)
);


INSERT INTO
    product (name, price, segment_id)
VALUES
    ('diam', 804.89, 1),
    ('vestibulum aliquet', 228.55, 3),
    ('lacinia erat', 366.45, 2),
    ('scelerisque quam turpis', 145.33, 3),
    ('justo lacinia', 551.77, 2),
    ('ultrices mattis odio', 261.58, 3),
    ('hendrerit', 519.62, 2),
    ('in hac habitasse', 843.31, 1),
    ('orci eget orci', 254.18, 3),
    ('pellentesque', 427.78, 2),
    ('sit amet nunc', 936.29, 1),
    ('sed vestibulum', 910.34, 1),
    ('turpis eget', 208.33, 3),
    ('cursus vestibulum', 985.45, 1),
    ('orci nullam', 841.26, 1),
    ('est quam pharetra', 896.38, 1),
    ('posuere', 575.74, 2),
    ('ligula', 530.64, 2),
    ('convallis', 892.43, 1),
    ('nulla elit ac', 161.71, 3);

update product
set net_price=price-price*discount
from product_segment
where product.segment_id=product_segment.id
returning *;


-- delete 
delete from product
where id=1
returning *;

-- USING
select c.id ,c.name,o.amount from customers c
join orders o using (id);

-- UPSERT
-- in postgres, upsert in insert on conflict
-- customer
INSERT INTO customers (id, name, email, city)
OVERRIDING SYSTEM VALUE
VALUES (1, 'Asha', 'a@example.com', 'Kathmandu')
ON CONFLICT (id)
DO UPDATE SET
  name  = EXCLUDED.name,
  email = EXCLUDED.email,
  city  = EXCLUDED.city;

-- order
INSERT INTO orders (id, customer_id, product, amount, created_at)
OVERRIDING SYSTEM VALUE
VALUES (101, 1, 'Keyboard', 2500, now())
ON CONFLICT (id)
DO UPDATE SET
  product = EXCLUDED.product,
  amount  = EXCLUDED.amount;

-- merge
-- customers
merge into customers as c
using (values (1, 'Asha', 'a@example.com', 'Kathmandu'))
  as s(id, name, email, city)
on c.id = s.id
when matched then
  update set name = s.name, email = s.email, city = s.city
when not matched then
  insert (id, name, email, city)
  overriding system value
  values (s.id, s.name, s.email, s.city);

-- orders
merge into orders as o
using (values (101, 1, 'Keyboard', 2500))
  as s(id, customer_id, product, amount)
on o.id = s.id
when matched then
  update set product = s.product, amount = s.amount
when not matched then
  insert (id, customer_id, product, amount, created_at)
  overriding system value
  values (s.id, s.customer_id, s.product, s.amount, now());

-- POSTGRESQL TRANSACTION
/*
 * a database transaction is a single unit of work that consists of one or more operation
 * 
 * -> START THE TRANSACTION
 * BEGIN TRANSACTION
 * BEGIN WORK
 * BEGIN
 * 
 * -> APPLY THE CHANGES TO DATABASE
 * COMMIT WORK
 * COMMIT TRANSACTION
 * COMMIT
 * 
 * -> UNDO THE CHANGES TO DATABASE
 * ROLLBACK WORK
 * ROLLBACK TRANSACTION
 * ROLLBACK
 * */



