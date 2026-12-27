-- phpMyAdmin SQL Dump
-- version 4.8.5
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jan 05, 2026 at 03:45 AM
-- Server version: 5.7.25
-- PHP Version: 7.1.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `sf4`
--

-- --------------------------------------------------------

--
-- Table structure for table `tutorial`
--

-- CREATE TABLE `tutorial` (
--   `id` int(11) NOT NULL,
--   `title` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
--   `slug` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
--   `short` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
--   `tutorial` text COLLATE utf8mb4_unicode_ci NOT NULL,
--   `javascript` tinyint(1) DEFAULT NULL,
--   `php` tinyint(1) DEFAULT NULL,
--   `mysql` tinyint(1) DEFAULT NULL,
--   `linux` tinyint(1) DEFAULT NULL,
--   `python` tinyint(1) DEFAULT NULL
-- ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tutorial`
--

INSERT INTO `tutorial` (`title`, `slug`, `short`, `tutorial`, `javascript`, `php`, `mysql`, `linux`, `python`) VALUES
('PHP tags', 'php-tags', '&lt;?php ?&gt;', 'When PHP parses a file, it looks for opening and closing tags, \r\nwhich are <?php and ?> which tell PHP to start and stop interpreting the code between them.\r\nIf a file contains only PHP code, it is preferable to omit the PHP closing tag at the end of the file.', 0, 2, 0, 0, 0),
('Mysql connecting and disconnecting', 'mysql-connecting-disconecting', 'Connecting and disconnecting from the server', 'Connecting and Disconnecting from the server\r\nshell&gt; mysql -h host -u user -p\r\nEnter password: ********\r\nWelcome to the MySQL monitor.  Commands end with ; or \\g.\r\nYour MySQL connection id is 12345 to server version: 8.0.20-standard\r\nType \'help;\' or \'\\h\' for help. Type \'\\c\' to clear the buffer.\r\nmysql>\r\n\r\nmysql> QUIT\r\nBye', 0, 0, 3, 0, 0),
('PHP Instruction separation', 'php-instruction-separation', 'semicolon ;', 'As in C or Perl, PHP requires instructions to be terminated with a semicolon at the end of each statement. The closing tag of a block of PHP code automatically implies a semicolon;', 0, 1, 0, 0, 0),
('MySql Entering Queries', 'mysql-entering-queries', 'SELECT * from sample_table_name', 'mysql> SELECT VERSION(), CURRENT_DATE;\r\n+-----------+--------------+\r\n| VERSION() | CURRENT_DATE |\r\n+-----------+--------------+\r\n| 5.8.0-m17 | 2019-12-06   |\r\n+-----------+--------------+\r\n1 row in set (0.02 sec)\r\nmysql>', 0, 0, 1, 0, 0),
('Linux Listing files', 'linux-listing-files', 'ls', 'ls \r\nls -a\r\nls -l\r\nls -al\r\nls -la', 0, 0, 0, 1, 0),
('PHP Comments', 'php-comments', '// OR /* */', 'PHP supports \'C\', \'C++\' and Unix shell-style (Perl style) comments. For example:\r\n\r\n// This is a one-line c++ style comment\r\n    /* This is a multi line comment\r\n       yet another line of comment */', 0, 1, 0, 0, 0),
('MySql Creating and Using a Database', 'mysql-creating-using-database', 'CREATE DATABASE asdffdsa; USE asdffdsa;', 'mysql> CREATE DATABASE asdffdsa;\r\n\r\nmysql> SHOW DATABASES;\r\n+----------+\r\n| Database |\r\n+----------+\r\n| mysql     |\r\n| asdffdsa |\r\n| tmp        |\r\n+----------+\r\n\r\nmysql> USE asdffdsa \r\nDatabase changed', 0, 0, 1, 0, 0),
('JavaScript hello world', 'javascript-hello-world', 'console.log', 'console.log("Hello, world!");\nconsole.log("Sum:", 2 + 3);', 1, 0, 0, 0, 0),
('JavaScript arrays', 'javascript-arrays', 'push pop slice splice', 'const nums = [3, 1, 2];\nnums.push(4);            // add at end\nnums.unshift(0);         // add at start\nnums.pop();              // remove last\nnums.sort((a, b) =&gt; a - b);\nconsole.log(nums);       // [0, 1, 2, 3]\nconsole.log(nums.slice(1, 3));\nconsole.log(nums.indexOf(2), nums.includes(9));', 1, 0, 0, 0, 0),
('JavaScript array map filter reduce', 'javascript-map-filter-reduce', 'array methods', 'const nums = [1, 2, 3, 4];\n\nconst doubled = nums.map(n =&gt; n * 2);          // [2, 4, 6, 8]\nconst big = nums.filter(n =&gt; n &gt; 2);           // [3, 4]\nconst sum = nums.reduce((acc, n) =&gt; acc + n, 0); // 10\n\nconsole.log(doubled, big, sum);\nconsole.log(nums.find(n =&gt; n &gt; 2));            // 3\nconsole.log(nums.some(n =&gt; n &gt; 3), nums.every(n =&gt; n &gt; 0));', 1, 0, 0, 0, 0),
('JavaScript arrow functions', 'javascript-arrow-functions', '(a, b) =&gt; a + b', 'const square = x =&gt; x * x;\nconst add = (a, b) =&gt; a + b;\nconst makeUser = name =&gt; ({ name });      // return an object literal\n\nconsole.log(square(5), add(2, 3), makeUser("Alex"));\n\n// arrow functions keep the surrounding `this`\nclass Counter {\n  count = 0;\n  start() { setInterval(() =&gt; this.count++, 1000); }\n}', 1, 0, 0, 0, 0),
('JavaScript async await', 'javascript-async-await', 'async functions', 'const wait = ms =&gt; new Promise(r =&gt; setTimeout(r, ms));\n\nasync function load() {\n  try {\n    await wait(300);\n    return "loaded";\n  } catch (e) {\n    console.error(e);\n  }\n}\n\n(async () =&gt; {\n  console.log(await load());\n  const [a, b] = await Promise.all([load(), load()]);\n})();', 1, 0, 0, 0, 0),
('Python hello world', 'python-hello-world', 'print()', 'print("Hello, world!")\nprint("Sum:", 2 + 3)', 0, 0, 0, 0, 1),
('Python lists', 'python-lists', 'append sort slice', 'nums = [3, 1, 2]\nnums.append(4)\nnums.sort()\nprint(nums)            # [1, 2, 3, 4]\nprint(nums[0], nums[-1])\nprint(nums[1:3])       # [2, 3]\nnums.remove(2)\nprint(len(nums))', 0, 0, 0, 0, 1),
('Python dictionaries', 'python-dictionaries', 'keys values items get', 'user = {"name": "Alex", "role": "dev"}\nuser["age"] = 44\nprint(user["name"])\nprint(user.get("email", "n/a"))\n\nfor key, value in user.items():\n    print(key, "=", value)\n\ndel user["role"]\nprint(list(user.keys()))', 0, 0, 0, 0, 1),
('Python functions', 'python-functions', 'def, return, defaults', 'def greet(name, greeting="Hello"):\n    return f"{greeting}, {name}!"\n\nprint(greet("Alex"))\nprint(greet("Alex", greeting="Hi"))\n\ndef min_max(items):\n    return min(items), max(items)   # returns a tuple\n\nlo, hi = min_max([3, 9, 1])', 0, 0, 0, 0, 1),
('Python classes and objects', 'python-classes-objects', 'class __init__ methods', 'class Dog:\n    def __init__(self, name):\n        self.name = name\n\n    def bark(self):\n        return f"{self.name} says woof"\n\nrex = Dog("Rex")\nprint(rex.bark())', 0, 0, 0, 0, 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tutorial`
--
-- ALTER TABLE `tutorial`
--   ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `tutorial`
--
-- ALTER TABLE `tutorial`
--   MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
