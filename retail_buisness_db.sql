CREATE DATABASE  RETAIL_BUSINESS_DB;
USE RETAIL_BUSINESS_DB;


CREATE TABLE Customers (
    Customer_ID INT PRIMARY KEY,
    Customer_Name VARCHAR(100) NOT NULL,
    Gender VARCHAR(10),
    Age INT,
    Phone VARCHAR(15) UNIQUE,
    Email VARCHAR(120) NOT NULL UNIQUE,
    City VARCHAR(60),
    State VARCHAR(60),
    Registration_Date DATE,
    Customer_Type VARCHAR(20)
);

CREATE TABLE Products (
    Product_ID INT PRIMARY KEY,
    Product_Name VARCHAR(120) NOT NULL,
    Category VARCHAR(50) NOT NULL,
    Brand VARCHAR(50),
    Supplier VARCHAR(100),
    Purchase_Price DECIMAL(10,2) NOT NULL,
    Selling_Price DECIMAL(10,2) NOT NULL,
    Stock_Quantity INT NOT NULL,
    Reorder_Level INT NOT NULL,
    Product_Status VARCHAR(20)
);

CREATE TABLE Orders (
    Order_ID INT PRIMARY KEY,
    Customer_ID INT NOT NULL,
    Product_ID INT NOT NULL,
    Order_Date DATE NOT NULL,
    Quantity INT NOT NULL,
    Unit_Price DECIMAL(10,2) NOT NULL,
    Discount DECIMAL(10,2) DEFAULT 0,
    Total_Amount DECIMAL(12,2) NOT NULL,
    Payment_Mode VARCHAR(30),
    Order_Status VARCHAR(20),
    CONSTRAINT fk_orders_customer FOREIGN KEY (Customer_ID) REFERENCES Customers(Customer_ID),
    CONSTRAINT fk_orders_product FOREIGN KEY (Product_ID) REFERENCES Products(Product_ID)
);

-- -------------------- CUSTOMERS: 250 ROWS --------------------
INSERT INTO Customers (Customer_ID, Customer_Name, Gender, Age, Phone, Email, City, State, Registration_Date, Customer_Type) VALUES
(1, 'Manoj Sharma', 'Other', 35, '9332181960', 'customer001@example.com', 'Chennai', 'Tamil Nadu', '2023-03-03', 'Regular'),
(2, 'Divya Singh', 'Male', 53, '9386379402', 'customer002@example.com', 'Kochi', 'Kerala', '2025-05-15', 'Regular'),
(3, 'Dhinesh Iyer', 'Female', 24, '9161559407', 'customer003@example.com', 'Mumbai', 'Maharashtra', '2023-09-13', 'Wholesale'),
(4, 'Karthik Sharma', 'Female', 58, '9959310341', 'customer004@example.com', 'Hyderabad', 'Telangana', '2024-04-21', 'Premium'),
(5, 'Karthik Reddy', 'Other', 41, '9255341928', 'customer005@example.com', 'Mysuru', 'Karnataka', '2024-05-16', 'Regular'),
(6, 'Karthik Reddy', 'Other', 62, '9835030564', 'customer006@example.com', 'New Delhi', 'Delhi', '2023-05-16', 'Regular'),
(7, 'Hari Menon', 'Female', 31, '9767242388', 'customer007@example.com', 'Pune', 'Maharashtra', '2024-06-22', 'Premium'),
(8, 'Nithya Menon', 'Female', 41, '9328710122', 'customer008@example.com', 'Kochi', 'Kerala', '2025-05-14', 'Regular'),
(9, 'Karthik Das', 'Female', 51, '9480184514', 'customer009@example.com', 'Kochi', 'Kerala', '2025-06-09', 'Regular'),
(10, 'Aarav Krishnan', 'Other', 34, '9828148932', 'customer010@example.com', 'New Delhi', 'Delhi', '2025-02-04', 'Premium'),
(11, 'Lakshmi Bala', 'Other', 18, '9957015430', 'customer011@example.com', 'New Delhi', 'Delhi', '2024-05-08', 'Premium'),
(12, 'Arjun Sharma', 'Female', 70, '9182278248', 'customer012@example.com', 'Pune', 'Maharashtra', '2025-05-16', 'Wholesale'),
(13, 'Lakshmi Bala', 'Other', 30, '9465787133', 'customer013@example.com', 'Pune', 'Maharashtra', '2023-05-12', 'Regular'),
(14, 'Hari Singh', 'Other', 32, '9010310518', 'customer014@example.com', 'Tiruchirappalli', 'Tamil Nadu', '2024-05-02', 'Regular'),
(15, 'Keerthana Iyer', 'Male', 64, '9997376311', 'customer015@example.com', 'Hyderabad', 'Telangana', '2025-06-01', 'Regular'),
(16, 'Nithya Pillai', 'Other', 21, '9106513338', 'customer016@example.com', 'Vijayawada', 'Andhra Pradesh', '2025-07-07', 'Regular'),
(17, 'Kavin Reddy', 'Male', 22, '9781080132', 'customer017@example.com', 'Mysuru', 'Karnataka', '2025-04-12', 'Regular'),
(18, 'Priya Prakash', 'Male', 28, '9606474687', 'customer018@example.com', 'Bengaluru', 'Karnataka', '2023-11-14', 'Regular'),
(19, 'Priya Kumar', 'Other', 52, '9050097882', 'customer019@example.com', 'Kochi', 'Kerala', '2023-04-27', 'Wholesale'),
(20, 'Arjun Prakash', 'Male', 56, '9136193990', 'customer020@example.com', 'Madurai', 'Tamil Nadu', '2023-06-17', 'Regular'),
(21, 'Hari Patel', 'Female', 34, '9353462475', 'customer021@example.com', 'Hyderabad', 'Telangana', '2023-05-29', 'Regular'),
(22, 'Pooja Patel', 'Male', 52, '9384251354', 'customer022@example.com', 'Coimbatore', 'Tamil Nadu', '2023-11-20', 'Regular'),
(23, 'Lakshmi Krishnan', 'Other', 69, '9808412411', 'customer023@example.com', 'Salem', 'Tamil Nadu', '2023-11-15', 'Regular'),
(24, 'Pooja Iyer', 'Female', 31, '9487401640', 'customer024@example.com', 'Pune', 'Maharashtra', '2023-01-08', 'Regular'),
(25, 'Dhinesh Mohan', 'Male', 65, '9786801128', 'customer025@example.com', 'Salem', 'Tamil Nadu', '2023-03-15', 'Premium'),
(26, 'Hari Singh', 'Female', 26, '9045053315', 'customer026@example.com', 'Madurai', 'Tamil Nadu', '2025-04-12', 'Wholesale'),
(27, 'Janani Rajan', 'Male', 28, '9260256342', 'customer027@example.com', 'New Delhi', 'Delhi', '2023-08-10', 'Regular'),
(28, 'Aadhya Prakash', 'Male', 30, '9754330365', 'customer028@example.com', 'Mysuru', 'Karnataka', '2024-07-24', 'Premium'),
(29, 'Surya Reddy', 'Other', 50, '9685014294', 'customer029@example.com', 'Tirunelveli', 'Tamil Nadu', '2023-03-20', 'Regular'),
(30, 'Nithya Nair', 'Female', 45, '9981693406', 'customer030@example.com', 'Pune', 'Maharashtra', '2023-01-04', 'Regular'),
(31, 'Lakshmi Mohan', 'Other', 65, '9356159514', 'customer031@example.com', 'Pune', 'Maharashtra', '2025-11-04', 'Regular'),
(32, 'Nithya Nair', 'Other', 36, '9823662994', 'customer032@example.com', 'Bengaluru', 'Karnataka', '2025-04-11', 'Regular'),
(33, 'Aarav Reddy', 'Male', 45, '9995777387', 'customer033@example.com', 'Salem', 'Tamil Nadu', '2023-12-14', 'Premium'),
(34, 'Sneha Singh', 'Other', 57, '9513433200', 'customer034@example.com', 'Thiruvananthapuram', 'Kerala', '2024-05-16', 'Wholesale'),
(35, 'Pooja Prakash', 'Male', 47, '9693676320', 'customer035@example.com', 'Mumbai', 'Maharashtra', '2023-08-07', 'Premium'),
(36, 'Divya Rajan', 'Other', 51, '9708317278', 'customer036@example.com', 'Mumbai', 'Maharashtra', '2024-10-11', 'Wholesale'),
(37, 'Sanjay Patel', 'Other', 50, '9687277434', 'customer037@example.com', 'Vijayawada', 'Andhra Pradesh', '2025-12-03', 'Regular'),
(38, 'Divya Reddy', 'Male', 63, '9434558122', 'customer038@example.com', 'Mysuru', 'Karnataka', '2024-04-18', 'Regular'),
(39, 'Dhinesh Krishnan', 'Male', 44, '9658760366', 'customer039@example.com', 'Tiruchirappalli', 'Tamil Nadu', '2023-02-10', 'Premium'),
(40, 'Surya Patel', 'Female', 18, '9546688937', 'customer040@example.com', 'Bengaluru', 'Karnataka', '2024-03-25', 'Regular'),
(41, 'Keerthana Kumar', 'Female', 60, '9627298069', 'customer041@example.com', 'Bengaluru', 'Karnataka', '2023-02-25', 'Regular'),
(42, 'Nithya Rajan', 'Female', 29, '9046537556', 'customer042@example.com', 'Vijayawada', 'Andhra Pradesh', '2024-07-23', 'Premium'),
(43, 'Nithya Reddy', 'Male', 48, '9080531003', 'customer043@example.com', 'Vijayawada', 'Andhra Pradesh', '2024-02-13', 'Premium'),
(44, 'Pooja Rajan', 'Male', 48, '9193745299', 'customer044@example.com', 'Tiruchirappalli', 'Tamil Nadu', '2023-08-23', 'Premium'),
(45, 'Kavin Reddy', 'Other', 19, '9496631931', 'customer045@example.com', 'Coimbatore', 'Tamil Nadu', '2024-09-09', 'Premium'),
(46, 'Pooja Bala', 'Other', 68, '9058651850', 'customer046@example.com', 'Coimbatore', 'Tamil Nadu', '2025-05-10', 'Premium'),
(47, 'Ananya Das', 'Other', 47, '9262849877', 'customer047@example.com', 'Tirunelveli', 'Tamil Nadu', '2025-06-11', 'Premium'),
(48, 'Hari Reddy', 'Male', 23, '9473799650', 'customer048@example.com', 'Tirunelveli', 'Tamil Nadu', '2025-10-09', 'Premium'),
(49, 'Kavin Pillai', 'Female', 69, '9454948083', 'customer049@example.com', 'Tiruchirappalli', 'Tamil Nadu', '2023-06-25', 'Regular'),
(50, 'Nithya Pillai', 'Male', 62, '9777014363', 'customer050@example.com', 'Hyderabad', 'Telangana', '2024-09-19', 'Premium'),
(51, 'Meena Pillai', 'Other', 40, '9685574443', 'customer051@example.com', 'Hyderabad', 'Telangana', '2023-09-05', 'Premium'),
(52, 'Vijay Sharma', 'Other', 66, '9233749894', 'customer052@example.com', 'Pune', 'Maharashtra', '2023-07-25', 'Premium'),
(53, 'Sneha Iyer', 'Male', 37, '9082400842', 'customer053@example.com', 'Tirunelveli', 'Tamil Nadu', '2025-10-02', 'Regular'),
(54, 'Aarav Patel', 'Female', 48, '9752047116', 'customer054@example.com', 'Salem', 'Tamil Nadu', '2025-10-04', 'Regular'),
(55, 'Manoj Mohan', 'Male', 27, '9941318699', 'customer055@example.com', 'Chennai', 'Tamil Nadu', '2024-04-07', 'Premium'),
(56, 'Karthik Pillai', 'Female', 37, '9964990913', 'customer056@example.com', 'New Delhi', 'Delhi', '2024-03-08', 'Regular'),
(57, 'Arjun Rajan', 'Male', 53, '9120679740', 'customer057@example.com', 'Tiruchirappalli', 'Tamil Nadu', '2024-04-19', 'Regular'),
(58, 'Sneha Krishnan', 'Female', 22, '9349361832', 'customer058@example.com', 'Vijayawada', 'Andhra Pradesh', '2024-06-28', 'Premium'),
(59, 'Arjun Kumar', 'Female', 56, '9947174648', 'customer059@example.com', 'Madurai', 'Tamil Nadu', '2025-10-08', 'Regular'),
(60, 'Pooja Kumar', 'Female', 65, '9594013990', 'customer060@example.com', 'New Delhi', 'Delhi', '2024-07-05', 'Regular'),
(61, 'Surya Bala', 'Female', 51, '9742967175', 'customer061@example.com', 'Madurai', 'Tamil Nadu', '2025-04-16', 'Regular'),
(62, 'Swetha Sharma', 'Male', 39, '9674680715', 'customer062@example.com', 'Vijayawada', 'Andhra Pradesh', '2024-05-31', 'Regular'),
(63, 'Surya Das', 'Other', 70, '9087603859', 'customer063@example.com', 'Vijayawada', 'Andhra Pradesh', '2025-10-17', 'Regular'),
(64, 'Surya Kumar', 'Female', 53, '9247710932', 'customer064@example.com', 'Tiruchirappalli', 'Tamil Nadu', '2024-09-28', 'Regular'),
(65, 'Lakshmi Das', 'Male', 25, '9712748467', 'customer065@example.com', 'Coimbatore', 'Tamil Nadu', '2025-08-25', 'Regular'),
(66, 'Lakshmi Rajan', 'Male', 56, '9821465840', 'customer066@example.com', 'Bengaluru', 'Karnataka', '2024-08-02', 'Premium'),
(67, 'Hari Patel', 'Female', 27, '9787558867', 'customer067@example.com', 'Thiruvananthapuram', 'Kerala', '2024-10-21', 'Premium'),
(68, 'Ajay Iyer', 'Female', 32, '9605766270', 'customer068@example.com', 'Kochi', 'Kerala', '2023-09-16', 'Regular'),
(69, 'Hari Nair', 'Male', 46, '9187026217', 'customer069@example.com', 'Vijayawada', 'Andhra Pradesh', '2024-06-26', 'Regular'),
(70, 'Ajay Das', 'Male', 39, '9865780913', 'customer070@example.com', 'Thiruvananthapuram', 'Kerala', '2024-08-11', 'Wholesale'),
(71, 'Janani Sharma', 'Male', 66, '9172400504', 'customer071@example.com', 'Bengaluru', 'Karnataka', '2025-01-04', 'Regular'),
(72, 'Dhinesh Iyer', 'Female', 54, '9222196937', 'customer072@example.com', 'Hyderabad', 'Telangana', '2023-10-21', 'Regular'),
(73, 'Manoj Reddy', 'Female', 60, '9074821759', 'customer073@example.com', 'Mysuru', 'Karnataka', '2024-09-04', 'Regular'),
(74, 'Nithya Krishnan', 'Female', 37, '9367136959', 'customer074@example.com', 'Salem', 'Tamil Nadu', '2024-08-28', 'Wholesale'),
(75, 'Sneha Kumar', 'Other', 43, '9409097439', 'customer075@example.com', 'Vijayawada', 'Andhra Pradesh', '2024-12-22', 'Regular'),
(76, 'Priya Patel', 'Other', 66, '9210470952', 'customer076@example.com', 'Salem', 'Tamil Nadu', '2023-07-04', 'Wholesale'),
(77, 'Vijay Krishnan', 'Male', 30, '9285884247', 'customer077@example.com', 'Bengaluru', 'Karnataka', '2024-08-27', 'Premium'),
(78, 'Vijay Bala', 'Female', 22, '9236851604', 'customer078@example.com', 'Coimbatore', 'Tamil Nadu', '2023-09-11', 'Regular'),
(79, 'Swetha Krishnan', 'Female', 55, '9651370985', 'customer079@example.com', 'Thiruvananthapuram', 'Kerala', '2024-03-29', 'Regular'),
(80, 'Manoj Prakash', 'Other', 37, '9612004711', 'customer080@example.com', 'Mysuru', 'Karnataka', '2024-04-25', 'Premium'),
(81, 'Dhinesh Das', 'Female', 60, '9869261796', 'customer081@example.com', 'Mysuru', 'Karnataka', '2024-07-26', 'Regular'),
(82, 'Meena Iyer', 'Female', 33, '9515850643', 'customer082@example.com', 'Mysuru', 'Karnataka', '2023-09-08', 'Wholesale'),
(83, 'Sanjay Sharma', 'Male', 59, '9900532931', 'customer083@example.com', 'Thiruvananthapuram', 'Kerala', '2024-02-29', 'Regular'),
(84, 'Divya Nair', 'Male', 68, '9904228421', 'customer084@example.com', 'Mumbai', 'Maharashtra', '2023-02-22', 'Regular'),
(85, 'Meena Bala', 'Male', 55, '9502402681', 'customer085@example.com', 'Mumbai', 'Maharashtra', '2023-05-11', 'Regular'),
(86, 'Surya Nair', 'Other', 24, '9783908470', 'customer086@example.com', 'Hyderabad', 'Telangana', '2023-05-05', 'Wholesale'),
(87, 'Karthik Das', 'Male', 49, '9711592124', 'customer087@example.com', 'Thiruvananthapuram', 'Kerala', '2024-10-27', 'Regular'),
(88, 'Pooja Singh', 'Female', 50, '9961183673', 'customer088@example.com', 'Salem', 'Tamil Nadu', '2025-04-27', 'Regular'),
(89, 'Sanjay Das', 'Other', 24, '9565452711', 'customer089@example.com', 'Bengaluru', 'Karnataka', '2023-06-24', 'Regular'),
(90, 'Ananya Krishnan', 'Female', 69, '9280988516', 'customer090@example.com', 'Pune', 'Maharashtra', '2024-12-25', 'Premium'),
(91, 'Surya Das', 'Other', 21, '9494519832', 'customer091@example.com', 'Vijayawada', 'Andhra Pradesh', '2025-09-14', 'Regular'),
(92, 'Ananya Nair', 'Other', 41, '9149368998', 'customer092@example.com', 'Vijayawada', 'Andhra Pradesh', '2023-02-23', 'Regular'),
(93, 'Swetha Prakash', 'Female', 19, '9244550229', 'customer093@example.com', 'Pune', 'Maharashtra', '2025-03-31', 'Regular'),
(94, 'Janani Mohan', 'Male', 65, '9836675254', 'customer094@example.com', 'Chennai', 'Tamil Nadu', '2024-10-26', 'Premium'),
(95, 'Hari Patel', 'Male', 27, '9290147679', 'customer095@example.com', 'Coimbatore', 'Tamil Nadu', '2025-06-24', 'Regular'),
(96, 'Priya Bala', 'Male', 40, '9614978403', 'customer096@example.com', 'Hyderabad', 'Telangana', '2025-03-20', 'Wholesale'),
(97, 'Aadhya Kumar', 'Female', 31, '9244510762', 'customer097@example.com', 'Tiruchirappalli', 'Tamil Nadu', '2023-09-22', 'Regular'),
(98, 'Ajay Iyer', 'Other', 60, '9516060715', 'customer098@example.com', 'Hyderabad', 'Telangana', '2025-05-29', 'Regular'),
(99, 'Ajay Mohan', 'Female', 25, '9605297516', 'customer099@example.com', 'Bengaluru', 'Karnataka', '2023-08-05', 'Regular'),
(100, 'Hari Das', 'Male', 43, '9453521818', 'customer100@example.com', 'Hyderabad', 'Telangana', '2025-11-10', 'Regular'),
(101, 'Surya Nair', 'Other', 70, '9231243292', 'customer101@example.com', 'Tirunelveli', 'Tamil Nadu', '2023-06-04', 'Regular'),
(102, 'Surya Mohan', 'Female', 66, '9997995527', 'customer102@example.com', 'Mysuru', 'Karnataka', '2023-05-20', 'Regular'),
(103, 'Manoj Reddy', 'Female', 55, '9058147700', 'customer103@example.com', 'Mumbai', 'Maharashtra', '2025-01-25', 'Premium'),
(104, 'Arjun Mohan', 'Male', 57, '9986798079', 'customer104@example.com', 'Vijayawada', 'Andhra Pradesh', '2024-01-21', 'Regular'),
(105, 'Keerthana Singh', 'Male', 46, '9151820377', 'customer105@example.com', 'Madurai', 'Tamil Nadu', '2025-12-09', 'Regular'),
(106, 'Kavin Nair', 'Female', 42, '9659051518', 'customer106@example.com', 'Tirunelveli', 'Tamil Nadu', '2025-03-02', 'Regular'),
(107, 'Janani Prakash', 'Other', 27, '9519254629', 'customer107@example.com', 'Thiruvananthapuram', 'Kerala', '2023-06-23', 'Regular'),
(108, 'Karthik Mohan', 'Female', 70, '9281685054', 'customer108@example.com', 'Mumbai', 'Maharashtra', '2024-01-05', 'Wholesale'),
(109, 'Vijay Bala', 'Male', 32, '9221418880', 'customer109@example.com', 'Mysuru', 'Karnataka', '2024-11-20', 'Premium'),
(110, 'Pooja Rajan', 'Female', 27, '9229270653', 'customer110@example.com', 'Kochi', 'Kerala', '2025-06-28', 'Regular'),
(111, 'Surya Krishnan', 'Female', 32, '9834735977', 'customer111@example.com', 'Mumbai', 'Maharashtra', '2024-07-31', 'Premium'),
(112, 'Ravi Singh', 'Male', 70, '9392407581', 'customer112@example.com', 'Bengaluru', 'Karnataka', '2025-11-22', 'Premium'),
(113, 'Sneha Sharma', 'Male', 35, '9782613750', 'customer113@example.com', 'Mumbai', 'Maharashtra', '2025-04-29', 'Regular'),
(114, 'Ravi Nair', 'Female', 23, '9530515220', 'customer114@example.com', 'Tiruchirappalli', 'Tamil Nadu', '2024-08-10', 'Wholesale'),
(115, 'Keerthana Krishnan', 'Male', 66, '9779010432', 'customer115@example.com', 'Vijayawada', 'Andhra Pradesh', '2025-12-16', 'Regular'),
(116, 'Surya Reddy', 'Female', 25, '9036971179', 'customer116@example.com', 'Tiruchirappalli', 'Tamil Nadu', '2023-02-03', 'Regular'),
(117, 'Hari Iyer', 'Male', 36, '9609539621', 'customer117@example.com', 'Pune', 'Maharashtra', '2025-12-08', 'Wholesale'),
(118, 'Arjun Singh', 'Other', 68, '9880670654', 'customer118@example.com', 'Hyderabad', 'Telangana', '2023-02-03', 'Regular'),
(119, 'Arjun Nair', 'Other', 60, '9195205852', 'customer119@example.com', 'Tiruchirappalli', 'Tamil Nadu', '2025-08-09', 'Wholesale'),
(120, 'Keerthana Mohan', 'Male', 22, '9704303054', 'customer120@example.com', 'Madurai', 'Tamil Nadu', '2025-11-21', 'Regular'),
(121, 'Lakshmi Pillai', 'Male', 66, '9345054156', 'customer121@example.com', 'Salem', 'Tamil Nadu', '2025-03-30', 'Premium'),
(122, 'Karthik Nair', 'Female', 62, '9758416169', 'customer122@example.com', 'Madurai', 'Tamil Nadu', '2024-01-05', 'Regular'),
(123, 'Vijay Sharma', 'Female', 60, '9447962757', 'customer123@example.com', 'Coimbatore', 'Tamil Nadu', '2023-03-28', 'Premium'),
(124, 'Meena Patel', 'Female', 58, '9016582029', 'customer124@example.com', 'Bengaluru', 'Karnataka', '2025-06-16', 'Regular'),
(125, 'Arjun Iyer', 'Other', 41, '9569092755', 'customer125@example.com', 'Mumbai', 'Maharashtra', '2025-06-28', 'Premium'),
(126, 'Hari Rajan', 'Female', 43, '9543102786', 'customer126@example.com', 'Hyderabad', 'Telangana', '2023-08-30', 'Regular'),
(127, 'Rahul Krishnan', 'Male', 57, '9473121727', 'customer127@example.com', 'Mysuru', 'Karnataka', '2023-06-29', 'Premium'),
(128, 'Vijay Mohan', 'Other', 22, '9884422583', 'customer128@example.com', 'Tirunelveli', 'Tamil Nadu', '2023-09-06', 'Wholesale'),
(129, 'Dhinesh Iyer', 'Female', 19, '9589578291', 'customer129@example.com', 'Mumbai', 'Maharashtra', '2023-05-15', 'Regular'),
(130, 'Ajay Krishnan', 'Other', 44, '9691251778', 'customer130@example.com', 'Mysuru', 'Karnataka', '2024-12-06', 'Regular'),
(131, 'Surya Singh', 'Other', 29, '9268018242', 'customer131@example.com', 'Thiruvananthapuram', 'Kerala', '2023-11-28', 'Regular'),
(132, 'Ajay Iyer', 'Other', 36, '9143842498', 'customer132@example.com', 'Tirunelveli', 'Tamil Nadu', '2023-07-11', 'Regular'),
(133, 'Kavin Patel', 'Male', 28, '9995900109', 'customer133@example.com', 'Kochi', 'Kerala', '2024-06-26', 'Premium'),
(134, 'Surya Patel', 'Other', 58, '9078447364', 'customer134@example.com', 'Bengaluru', 'Karnataka', '2025-07-17', 'Regular'),
(135, 'Aadhya Rajan', 'Female', 48, '9735925556', 'customer135@example.com', 'Mysuru', 'Karnataka', '2023-09-25', 'Premium'),
(136, 'Ravi Singh', 'Female', 33, '9714732104', 'customer136@example.com', 'Coimbatore', 'Tamil Nadu', '2025-02-25', 'Premium'),
(137, 'Nithya Iyer', 'Male', 70, '9595327877', 'customer137@example.com', 'Vijayawada', 'Andhra Pradesh', '2024-09-23', 'Regular'),
(138, 'Arjun Das', 'Female', 33, '9395004797', 'customer138@example.com', 'Hyderabad', 'Telangana', '2024-08-08', 'Regular'),
(139, 'Ananya Das', 'Female', 64, '9565060983', 'customer139@example.com', 'Madurai', 'Tamil Nadu', '2025-01-12', 'Regular'),
(140, 'Arjun Das', 'Female', 66, '9849912165', 'customer140@example.com', 'Hyderabad', 'Telangana', '2024-11-25', 'Regular'),
(141, 'Meena Bala', 'Male', 56, '9868000257', 'customer141@example.com', 'Madurai', 'Tamil Nadu', '2025-11-29', 'Regular'),
(142, 'Pooja Menon', 'Male', 38, '9952694958', 'customer142@example.com', 'Hyderabad', 'Telangana', '2025-11-09', 'Regular'),
(143, 'Ajay Patel', 'Female', 70, '9055169409', 'customer143@example.com', 'Salem', 'Tamil Nadu', '2025-08-29', 'Regular'),
(144, 'Manoj Bala', 'Other', 54, '9309728962', 'customer144@example.com', 'Mumbai', 'Maharashtra', '2024-05-11', 'Regular'),
(145, 'Ajay Sharma', 'Male', 46, '9562636897', 'customer145@example.com', 'Tiruchirappalli', 'Tamil Nadu', '2023-05-08', 'Premium'),
(146, 'Ravi Iyer', 'Female', 60, '9786527858', 'customer146@example.com', 'Hyderabad', 'Telangana', '2024-12-26', 'Premium'),
(147, 'Janani Mohan', 'Other', 34, '9973348434', 'customer147@example.com', 'Thiruvananthapuram', 'Kerala', '2024-08-14', 'Premium'),
(148, 'Ajay Krishnan', 'Female', 48, '9584419866', 'customer148@example.com', 'Mysuru', 'Karnataka', '2024-12-07', 'Wholesale'),
(149, 'Dhinesh Reddy', 'Female', 63, '9157473384', 'customer149@example.com', 'Chennai', 'Tamil Nadu', '2024-07-10', 'Regular'),
(150, 'Pooja Krishnan', 'Male', 33, '9083301657', 'customer150@example.com', 'Kochi', 'Kerala', '2023-07-25', 'Premium'),
(151, 'Dhinesh Kumar', 'Male', 44, '9773454019', 'customer151@example.com', 'Hyderabad', 'Telangana', '2024-04-20', 'Regular'),
(152, 'Janani Prakash', 'Male', 29, '9620672400', 'customer152@example.com', 'New Delhi', 'Delhi', '2024-09-03', 'Regular'),
(153, 'Ananya Menon', 'Female', 47, '9887287431', 'customer153@example.com', 'Tirunelveli', 'Tamil Nadu', '2024-11-08', 'Regular'),
(154, 'Sanjay Mohan', 'Other', 29, '9054932966', 'customer154@example.com', 'Salem', 'Tamil Nadu', '2025-11-21', 'Regular'),
(155, 'Karthik Mohan', 'Male', 26, '9753046374', 'customer155@example.com', 'Coimbatore', 'Tamil Nadu', '2024-11-06', 'Regular'),
(156, 'Janani Patel', 'Female', 59, '9530174268', 'customer156@example.com', 'Chennai', 'Tamil Nadu', '2024-09-28', 'Premium'),
(157, 'Manoj Menon', 'Female', 57, '9332727956', 'customer157@example.com', 'Salem', 'Tamil Nadu', '2025-08-22', 'Premium'),
(158, 'Swetha Prakash', 'Male', 61, '9918785191', 'customer158@example.com', 'Tiruchirappalli', 'Tamil Nadu', '2023-05-07', 'Premium'),
(159, 'Ravi Iyer', 'Other', 27, '9258713971', 'customer159@example.com', 'Kochi', 'Kerala', '2025-11-11', 'Regular'),
(160, 'Aadhya Pillai', 'Other', 44, '9790874064', 'customer160@example.com', 'Madurai', 'Tamil Nadu', '2023-01-07', 'Premium'),
(161, 'Hari Sharma', 'Female', 40, '9180170462', 'customer161@example.com', 'Chennai', 'Tamil Nadu', '2023-10-05', 'Premium'),
(162, 'Janani Mohan', 'Female', 42, '9766182512', 'customer162@example.com', 'Bengaluru', 'Karnataka', '2025-03-15', 'Regular'),
(163, 'Janani Iyer', 'Male', 66, '9047868633', 'customer163@example.com', 'Vijayawada', 'Andhra Pradesh', '2025-08-01', 'Regular'),
(164, 'Rahul Iyer', 'Other', 66, '9106903311', 'customer164@example.com', 'New Delhi', 'Delhi', '2023-03-10', 'Regular'),
(165, 'Swetha Krishnan', 'Male', 33, '9067383028', 'customer165@example.com', 'Vijayawada', 'Andhra Pradesh', '2024-08-15', 'Regular'),
(166, 'Janani Patel', 'Other', 56, '9534283644', 'customer166@example.com', 'Tirunelveli', 'Tamil Nadu', '2023-05-05', 'Regular'),
(167, 'Hari Menon', 'Male', 58, '9687056856', 'customer167@example.com', 'Pune', 'Maharashtra', '2025-04-16', 'Regular'),
(168, 'Karthik Rajan', 'Other', 48, '9334270866', 'customer168@example.com', 'Mumbai', 'Maharashtra', '2025-12-21', 'Regular'),
(169, 'Divya Reddy', 'Female', 59, '9175183046', 'customer169@example.com', 'Tiruchirappalli', 'Tamil Nadu', '2023-03-22', 'Premium'),
(170, 'Priya Bala', 'Other', 64, '9837354033', 'customer170@example.com', 'Mumbai', 'Maharashtra', '2023-08-29', 'Premium'),
(171, 'Surya Pillai', 'Male', 62, '9936385467', 'customer171@example.com', 'New Delhi', 'Delhi', '2025-12-28', 'Regular'),
(172, 'Sneha Reddy', 'Other', 49, '9717535560', 'customer172@example.com', 'Tirunelveli', 'Tamil Nadu', '2024-03-29', 'Premium'),
(173, 'Aarav Reddy', 'Other', 55, '9642353693', 'customer173@example.com', 'Hyderabad', 'Telangana', '2025-10-19', 'Regular'),
(174, 'Swetha Nair', 'Female', 64, '9772522872', 'customer174@example.com', 'Salem', 'Tamil Nadu', '2023-05-01', 'Regular'),
(175, 'Arjun Prakash', 'Male', 66, '9062312038', 'customer175@example.com', 'Thiruvananthapuram', 'Kerala', '2025-07-22', 'Regular'),
(176, 'Pooja Mohan', 'Other', 48, '9700886008', 'customer176@example.com', 'Thiruvananthapuram', 'Kerala', '2024-07-16', 'Regular'),
(177, 'Sneha Kumar', 'Other', 61, '9621182339', 'customer177@example.com', 'Hyderabad', 'Telangana', '2025-12-14', 'Regular'),
(178, 'Meena Reddy', 'Female', 23, '9567933410', 'customer178@example.com', 'Mumbai', 'Maharashtra', '2023-07-11', 'Regular'),
(179, 'Karthik Singh', 'Male', 58, '9021765918', 'customer179@example.com', 'Mysuru', 'Karnataka', '2023-03-29', 'Regular'),
(180, 'Ajay Menon', 'Female', 35, '9014890250', 'customer180@example.com', 'Kochi', 'Kerala', '2024-02-29', 'Regular'),
(181, 'Surya Prakash', 'Female', 22, '9429396856', 'customer181@example.com', 'Pune', 'Maharashtra', '2023-10-14', 'Premium'),
(182, 'Ajay Krishnan', 'Other', 65, '9501631599', 'customer182@example.com', 'Coimbatore', 'Tamil Nadu', '2025-03-23', 'Wholesale'),
(183, 'Vijay Kumar', 'Female', 68, '9773586629', 'customer183@example.com', 'Thiruvananthapuram', 'Kerala', '2025-02-17', 'Regular'),
(184, 'Pooja Reddy', 'Male', 63, '9114262655', 'customer184@example.com', 'Mumbai', 'Maharashtra', '2023-08-07', 'Regular'),
(185, 'Sneha Pillai', 'Female', 24, '9212678886', 'customer185@example.com', 'Tirunelveli', 'Tamil Nadu', '2023-07-31', 'Regular'),
(186, 'Meena Singh', 'Other', 56, '9560466183', 'customer186@example.com', 'Coimbatore', 'Tamil Nadu', '2025-12-03', 'Regular'),
(187, 'Karthik Rajan', 'Female', 37, '9472126464', 'customer187@example.com', 'Madurai', 'Tamil Nadu', '2025-09-18', 'Premium'),
(188, 'Meena Reddy', 'Other', 58, '9799371240', 'customer188@example.com', 'Tiruchirappalli', 'Tamil Nadu', '2025-03-21', 'Regular'),
(189, 'Pooja Das', 'Female', 46, '9569245937', 'customer189@example.com', 'Mumbai', 'Maharashtra', '2024-10-05', 'Regular'),
(190, 'Karthik Nair', 'Other', 62, '9793564651', 'customer190@example.com', 'Salem', 'Tamil Nadu', '2024-02-14', 'Regular'),
(191, 'Lakshmi Rajan', 'Other', 19, '9737416724', 'customer191@example.com', 'Thiruvananthapuram', 'Kerala', '2024-05-10', 'Regular'),
(192, 'Dhinesh Krishnan', 'Female', 22, '9797968868', 'customer192@example.com', 'Bengaluru', 'Karnataka', '2023-03-17', 'Premium'),
(193, 'Meena Krishnan', 'Other', 56, '9113529096', 'customer193@example.com', 'New Delhi', 'Delhi', '2024-11-10', 'Wholesale'),
(194, 'Nithya Sharma', 'Male', 34, '9388899375', 'customer194@example.com', 'Chennai', 'Tamil Nadu', '2025-03-12', 'Regular'),
(195, 'Swetha Patel', 'Other', 27, '9507146112', 'customer195@example.com', 'Pune', 'Maharashtra', '2024-12-14', 'Regular'),
(196, 'Sanjay Bala', 'Other', 48, '9571775140', 'customer196@example.com', 'Tiruchirappalli', 'Tamil Nadu', '2023-08-24', 'Regular'),
(197, 'Vijay Mohan', 'Other', 69, '9238282586', 'customer197@example.com', 'Coimbatore', 'Tamil Nadu', '2025-08-04', 'Regular'),
(198, 'Karthik Mohan', 'Male', 58, '9660937966', 'customer198@example.com', 'Madurai', 'Tamil Nadu', '2023-01-10', 'Premium'),
(199, 'Priya Reddy', 'Other', 69, '9191825537', 'customer199@example.com', 'Mumbai', 'Maharashtra', '2023-08-22', 'Regular'),
(200, 'Keerthana Singh', 'Female', 56, '9696915579', 'customer200@example.com', 'Thiruvananthapuram', 'Kerala', '2023-12-20', 'Premium'),
(201, 'Ajay Bala', 'Other', 55, '9125134125', 'customer201@example.com', 'Salem', 'Tamil Nadu', '2023-10-17', 'Regular'),
(202, 'Nithya Patel', 'Other', 42, '9627828274', 'customer202@example.com', 'Madurai', 'Tamil Nadu', '2023-10-15', 'Regular'),
(203, 'Sanjay Patel', 'Female', 18, '9723688767', 'customer203@example.com', 'Chennai', 'Tamil Nadu', '2025-05-01', 'Premium'),
(204, 'Sanjay Pillai', 'Male', 54, '9034043842', 'customer204@example.com', 'Madurai', 'Tamil Nadu', '2025-07-25', 'Regular'),
(205, 'Surya Bala', 'Other', 50, '9191485807', 'customer205@example.com', 'Mysuru', 'Karnataka', '2024-03-23', 'Wholesale'),
(206, 'Ananya Krishnan', 'Other', 66, '9340745171', 'customer206@example.com', 'Vijayawada', 'Andhra Pradesh', '2024-04-30', 'Regular'),
(207, 'Janani Patel', 'Female', 63, '9962923309', 'customer207@example.com', 'Pune', 'Maharashtra', '2024-12-19', 'Regular'),
(208, 'Pooja Singh', 'Female', 63, '9449481260', 'customer208@example.com', 'Madurai', 'Tamil Nadu', '2024-07-21', 'Premium'),
(209, 'Dhinesh Krishnan', 'Male', 33, '9253672946', 'customer209@example.com', 'Vijayawada', 'Andhra Pradesh', '2025-02-07', 'Regular'),
(210, 'Manoj Bala', 'Male', 43, '9845775901', 'customer210@example.com', 'New Delhi', 'Delhi', '2025-07-27', 'Regular'),
(211, 'Ajay Nair', 'Male', 68, '9863637454', 'customer211@example.com', 'Vijayawada', 'Andhra Pradesh', '2024-11-22', 'Regular'),
(212, 'Dhinesh Patel', 'Female', 68, '9500170127', 'customer212@example.com', 'Vijayawada', 'Andhra Pradesh', '2025-07-23', 'Regular'),
(213, 'Nithya Iyer', 'Male', 59, '9424154152', 'customer213@example.com', 'Pune', 'Maharashtra', '2023-04-17', 'Regular'),
(214, 'Sneha Krishnan', 'Male', 45, '9110371293', 'customer214@example.com', 'Pune', 'Maharashtra', '2025-11-29', 'Premium'),
(215, 'Aarav Kumar', 'Female', 70, '9162713611', 'customer215@example.com', 'Pune', 'Maharashtra', '2023-07-31', 'Regular'),
(216, 'Sneha Rajan', 'Male', 59, '9218909275', 'customer216@example.com', 'Bengaluru', 'Karnataka', '2024-03-12', 'Regular'),
(217, 'Dhinesh Menon', 'Other', 61, '9731121965', 'customer217@example.com', 'Bengaluru', 'Karnataka', '2025-05-29', 'Regular'),
(218, 'Dhinesh Iyer', 'Other', 23, '9389994043', 'customer218@example.com', 'Salem', 'Tamil Nadu', '2025-11-26', 'Regular'),
(219, 'Priya Krishnan', 'Female', 59, '9037613791', 'customer219@example.com', 'Bengaluru', 'Karnataka', '2025-12-17', 'Premium'),
(220, 'Aarav Nair', 'Female', 26, '9696582710', 'customer220@example.com', 'New Delhi', 'Delhi', '2023-05-19', 'Regular'),
(221, 'Priya Kumar', 'Male', 68, '9684866618', 'customer221@example.com', 'New Delhi', 'Delhi', '2023-11-09', 'Regular'),
(222, 'Sneha Sharma', 'Male', 69, '9285691463', 'customer222@example.com', 'Hyderabad', 'Telangana', '2023-04-29', 'Regular'),
(223, 'Nithya Sharma', 'Other', 56, '9042102027', 'customer223@example.com', 'Mysuru', 'Karnataka', '2024-12-11', 'Regular'),
(224, 'Janani Reddy', 'Female', 26, '9410564814', 'customer224@example.com', 'Madurai', 'Tamil Nadu', '2023-06-07', 'Regular'),
(225, 'Ravi Nair', 'Female', 54, '9252419138', 'customer225@example.com', 'Chennai', 'Tamil Nadu', '2023-01-06', 'Regular'),
(226, 'Aarav Iyer', 'Female', 41, '9622086353', 'customer226@example.com', 'Chennai', 'Tamil Nadu', '2025-05-02', 'Wholesale'),
(227, 'Vijay Reddy', 'Male', 54, '9518023806', 'customer227@example.com', 'Vijayawada', 'Andhra Pradesh', '2023-05-22', 'Premium'),
(228, 'Sneha Bala', 'Female', 38, '9187053494', 'customer228@example.com', 'Vijayawada', 'Andhra Pradesh', '2024-05-11', 'Regular'),
(229, 'Hari Pillai', 'Male', 64, '9832060385', 'customer229@example.com', 'Mumbai', 'Maharashtra', '2023-01-20', 'Wholesale'),
(230, 'Aarav Bala', 'Female', 65, '9413836702', 'customer230@example.com', 'Thiruvananthapuram', 'Kerala', '2024-07-27', 'Regular'),
(231, 'Divya Menon', 'Other', 44, '9571918261', 'customer231@example.com', 'Vijayawada', 'Andhra Pradesh', '2023-05-08', 'Regular'),
(232, 'Dhinesh Iyer', 'Female', 38, '9655743132', 'customer232@example.com', 'Salem', 'Tamil Nadu', '2023-08-12', 'Regular'),
(233, 'Kavin Pillai', 'Female', 44, '9185374741', 'customer233@example.com', 'Mysuru', 'Karnataka', '2023-07-05', 'Regular'),
(234, 'Swetha Reddy', 'Other', 62, '9903521356', 'customer234@example.com', 'Vijayawada', 'Andhra Pradesh', '2025-11-17', 'Regular'),
(235, 'Sneha Reddy', 'Male', 19, '9678831712', 'customer235@example.com', 'Vijayawada', 'Andhra Pradesh', '2023-09-06', 'Regular'),
(236, 'Surya Iyer', 'Male', 70, '9651994101', 'customer236@example.com', 'Madurai', 'Tamil Nadu', '2024-02-09', 'Wholesale'),
(237, 'Sanjay Bala', 'Male', 69, '9510702966', 'customer237@example.com', 'Madurai', 'Tamil Nadu', '2025-10-13', 'Regular'),
(238, 'Swetha Das', 'Female', 31, '9244720999', 'customer238@example.com', 'Madurai', 'Tamil Nadu', '2024-05-18', 'Regular'),
(239, 'Keerthana Das', 'Other', 48, '9014626383', 'customer239@example.com', 'New Delhi', 'Delhi', '2023-02-09', 'Wholesale'),
(240, 'Ajay Nair', 'Other', 68, '9759856420', 'customer240@example.com', 'Mysuru', 'Karnataka', '2024-10-15', 'Regular'),
(241, 'Aarav Menon', 'Female', 21, '9785932133', 'customer241@example.com', 'Mumbai', 'Maharashtra', '2024-06-29', 'Regular'),
(242, 'Janani Kumar', 'Male', 54, '9652239559', 'customer242@example.com', 'Mumbai', 'Maharashtra', '2023-02-27', 'Premium'),
(243, 'Meena Patel', 'Male', 54, '9378427010', 'customer243@example.com', 'Kochi', 'Kerala', '2024-04-21', 'Regular'),
(244, 'Aarav Singh', 'Male', 39, '9932525002', 'customer244@example.com', 'Mysuru', 'Karnataka', '2023-10-18', 'Premium'),
(245, 'Ravi Prakash', 'Male', 41, '9691545226', 'customer245@example.com', 'Tirunelveli', 'Tamil Nadu', '2025-09-24', 'Regular'),
(246, 'Kavin Krishnan', 'Other', 57, '9539264422', 'customer246@example.com', 'Hyderabad', 'Telangana', '2023-01-04', 'Wholesale'),
(247, 'Hari Das', 'Other', 20, '9295939172', 'customer247@example.com', 'Vijayawada', 'Andhra Pradesh', '2024-11-09', 'Premium'),
(248, 'Divya Nair', 'Male', 58, '9157043315', 'customer248@example.com', 'Tirunelveli', 'Tamil Nadu', '2024-06-09', 'Premium'),
(249, 'Janani Kumar', 'Female', 46, '9626765861', 'customer249@example.com', 'Chennai', 'Tamil Nadu', '2025-09-08', 'Premium'),
(250, 'Hari Mohan', 'Other', 32, '9271040541', 'customer250@example.com', 'Mumbai', 'Maharashtra', '2023-06-01', 'Regular');

-- -------------------- PRODUCTS: 250 ROWS --------------------
INSERT INTO Products (Product_ID, Product_Name, Category, Brand, Supplier, Purchase_Price, Selling_Price, Stock_Quantity, Reorder_Level, Product_Status) VALUES
(1, 'Formal Shirt 001', 'Fashion', 'UrbanLeaf', 'Metro Wholesale', 687.76, 1061.67, 247, 55, 'Active'),
(2, 'Green Tea 002', 'Groceries', 'BrightHome', 'Sri Lakshmi Distributors', 143.98, 173.98, 97, 36, 'Active'),
(3, 'Hair Oil 003', 'Personal Care', 'Apex', 'A1 Enterprises', 181.09, 206.69, 292, 45, 'Active'),
(4, 'Basmati Rice 004', 'Groceries', 'FreshKart', 'Sri Lakshmi Distributors', 527.44, 657.54, 245, 22, 'Active'),
(5, 'Toor Dal 005', 'Groceries', 'Apex', 'Metro Wholesale', 581.45, 680.1, 203, 40, 'Active'),
(6, 'Pressure Cooker 006', 'Home & Kitchen', 'TechPro', 'Prime Retail Supply', 712.29, 1068.98, 189, 21, 'Active'),
(7, 'LED Bulb 007', 'Home & Kitchen', 'PureLife', 'A1 Enterprises', 853.75, 1054.79, 31, 19, 'Active'),
(8, 'Bluetooth Speaker 008', 'Electronics', 'FreshKart', 'Prime Retail Supply', 8743.67, 12010.15, 283, 13, 'Active'),
(9, 'Soap Pack 009', 'Personal Care', 'TechPro', 'Sunrise Agencies', 387.22, 472.92, 153, 15, 'Active'),
(10, 'USB Cable 010', 'Electronics', 'UrbanLeaf', 'Sunrise Agencies', 1762.69, 2720.32, 108, 22, 'Active'),
(11, 'Denim Jeans 011', 'Fashion', 'StyleHub', 'Greenline Supplies', 1795.41, 2495.09, 132, 30, 'Active'),
(12, 'Bluetooth Speaker 012', 'Electronics', 'StyleHub', 'Prime Retail Supply', 5080.47, 7561.51, 266, 39, 'Active'),
(13, 'Webcam 013', 'Electronics', 'UrbanLeaf', 'Prime Retail Supply', 1559.37, 2126.41, 298, 58, 'Discontinued'),
(14, 'Bluetooth Speaker 014', 'Electronics', 'HomeNest', 'Metro Wholesale', 7125.27, 10638.13, 176, 36, 'Active'),
(15, 'Socks 015', 'Fashion', 'Nova', 'Southern Traders', 582.7, 688.67, 205, 12, 'Active'),
(16, 'Mixer Grinder 016', 'Home & Kitchen', 'Nova', 'Sunrise Agencies', 3229.26, 4862.37, 10, 31, 'Active'),
(17, 'Dinner Set 017', 'Home & Kitchen', 'Apex', 'Sunrise Agencies', 3015.16, 4264.9, 116, 18, 'Active'),
(18, 'Kurti 018', 'Fashion', 'Apex', 'Prime Retail Supply', 1136.36, 1316.35, 226, 23, 'Active'),
(19, 'Socks 019', 'Fashion', 'TechPro', 'Citywide Distributors', 1499.31, 2011.42, 81, 14, 'Active'),
(20, 'Soap Pack 020', 'Personal Care', 'BrightHome', 'Sri Lakshmi Distributors', 141.85, 212.25, 102, 13, 'Active'),
(21, 'Cotton T-Shirt 021', 'Fashion', 'FreshKart', 'Greenline Supplies', 580.28, 855.4, 258, 35, 'Active'),
(22, 'Wireless Mouse 022', 'Electronics', 'DailyChoice', 'Citywide Distributors', 4526.88, 5938.47, 242, 47, 'Active'),
(23, 'Storage Box 023', 'Home & Kitchen', 'Apex', 'Metro Wholesale', 1054.94, 1356.89, 83, 46, 'Active'),
(24, 'Coffee Powder 024', 'Groceries', 'DailyChoice', 'Greenline Supplies', 341.17, 442.19, 10, 59, 'Discontinued'),
(25, 'Smart Watch 025', 'Electronics', 'BrightHome', 'Southern Traders', 5509.99, 6191.24, 129, 48, 'Active'),
(26, 'Dinner Set 026', 'Home & Kitchen', 'StyleHub', 'Prime Retail Supply', 2992.42, 3942.12, 111, 39, 'Active'),
(27, 'Soap Pack 027', 'Personal Care', 'HomeNest', 'Metro Wholesale', 39.52, 61.25, 191, 45, 'Active'),
(28, 'Hair Oil 028', 'Personal Care', 'Apex', 'Metro Wholesale', 331.27, 418.92, 141, 50, 'Active'),
(29, 'Dinner Set 029', 'Home & Kitchen', 'Apex', 'Greenline Supplies', 592.76, 859.0, 29, 48, 'Active'),
(30, 'Storage Box 030', 'Home & Kitchen', 'Nova', 'Sunrise Agencies', 3491.34, 4299.77, 214, 35, 'Active'),
(31, 'Power Bank 031', 'Electronics', 'FreshKart', 'Greenline Supplies', 6255.28, 8722.83, 243, 52, 'Active'),
(32, 'Storage Box 032', 'Home & Kitchen', 'TechPro', 'Southern Traders', 1084.74, 1434.5, 132, 56, 'Active'),
(33, 'Sugar 033', 'Groceries', 'UrbanLeaf', 'Greenline Supplies', 442.46, 637.15, 157, 36, 'Active'),
(34, 'Frying Pan 034', 'Home & Kitchen', 'Apex', 'A1 Enterprises', 1666.06, 1950.37, 27, 50, 'Active'),
(35, 'Face Wash 035', 'Personal Care', 'PureLife', 'Greenline Supplies', 342.79, 511.79, 195, 43, 'Active'),
(36, 'USB Cable 036', 'Electronics', 'BrightHome', 'Greenline Supplies', 3248.36, 5017.07, 234, 19, 'Active'),
(37, 'Sunflower Oil 037', 'Groceries', 'PureLife', 'Citywide Distributors', 766.46, 916.71, 29, 10, 'Active'),
(38, 'Toor Dal 038', 'Groceries', 'HomeNest', 'Southern Traders', 600.25, 869.36, 45, 18, 'Active'),
(39, 'Jacket 039', 'Fashion', 'StyleHub', 'Sunrise Agencies', 763.97, 868.04, 102, 56, 'Active'),
(40, 'Headphones 040', 'Electronics', 'TechPro', 'Greenline Supplies', 406.77, 456.3, 127, 24, 'Active'),
(41, 'Dinner Set 041', 'Home & Kitchen', 'BrightHome', 'Metro Wholesale', 1391.74, 1911.04, 85, 14, 'Active'),
(42, 'Dinner Set 042', 'Home & Kitchen', 'PureLife', 'Citywide Distributors', 1563.14, 2212.34, 68, 31, 'Discontinued'),
(43, 'Kurti 043', 'Fashion', 'DailyChoice', 'Southern Traders', 1712.78, 2594.57, 206, 11, 'Active'),
(44, 'Coffee Powder 044', 'Groceries', 'Nova', 'Southern Traders', 169.72, 241.98, 19, 34, 'Active'),
(45, 'Water Bottle 045', 'Home & Kitchen', 'HomeNest', 'Sri Lakshmi Distributors', 2343.94, 3283.94, 10, 13, 'Active'),
(46, 'Socks 046', 'Fashion', 'StyleHub', 'Metro Wholesale', 1039.43, 1376.2, 78, 23, 'Active'),
(47, 'Keyboard 047', 'Electronics', 'StyleHub', 'Metro Wholesale', 6046.73, 7474.3, 70, 36, 'Active'),
(48, 'Bluetooth Speaker 048', 'Electronics', 'Apex', 'Metro Wholesale', 7116.65, 9493.81, 102, 59, 'Active'),
(49, 'Toothpaste 049', 'Personal Care', 'FreshKart', 'Prime Retail Supply', 216.64, 246.31, 254, 23, 'Active'),
(50, 'Kurti 050', 'Fashion', 'DailyChoice', 'Sri Lakshmi Distributors', 141.42, 163.8, 56, 46, 'Active'),
(51, 'Sunflower Oil 051', 'Groceries', 'TechPro', 'Metro Wholesale', 875.19, 1018.33, 131, 51, 'Active'),
(52, 'Dinner Set 052', 'Home & Kitchen', 'PureLife', 'Sri Lakshmi Distributors', 421.35, 503.56, 20, 28, 'Active'),
(53, 'Bedsheet 053', 'Home & Kitchen', 'UrbanLeaf', 'Metro Wholesale', 2991.26, 4495.34, 4, 18, 'Active'),
(54, 'Sugar 054', 'Groceries', 'FreshKart', 'Sunrise Agencies', 1147.23, 1417.26, 47, 33, 'Active'),
(55, 'Sunflower Oil 055', 'Groceries', 'StyleHub', 'Prime Retail Supply', 1155.71, 1429.48, 197, 54, 'Active'),
(56, 'Formal Shirt 056', 'Fashion', 'UrbanLeaf', 'Southern Traders', 1289.57, 1476.84, 81, 16, 'Active'),
(57, 'Deodorant 057', 'Personal Care', 'HomeNest', 'Sunrise Agencies', 146.48, 187.98, 183, 49, 'Active'),
(58, 'Spice Mix 058', 'Groceries', 'PureLife', 'Metro Wholesale', 1067.92, 1398.44, 32, 26, 'Active'),
(59, 'Power Bank 059', 'Electronics', 'FreshKart', 'Metro Wholesale', 4037.42, 5783.44, 246, 32, 'Active'),
(60, 'Formal Shirt 060', 'Fashion', 'TechPro', 'Sri Lakshmi Distributors', 139.56, 212.38, 258, 40, 'Active'),
(61, 'Sunflower Oil 061', 'Groceries', 'PureLife', 'Citywide Distributors', 308.05, 473.52, 25, 42, 'Active'),
(62, 'Jacket 062', 'Fashion', 'DailyChoice', 'Metro Wholesale', 891.28, 1305.32, 229, 15, 'Active'),
(63, 'Kurti 063', 'Fashion', 'UrbanLeaf', 'Sunrise Agencies', 1372.0, 1547.12, 206, 36, 'Active'),
(64, 'Shampoo 064', 'Personal Care', 'UrbanLeaf', 'A1 Enterprises', 582.42, 793.14, 233, 31, 'Active'),
(65, 'Power Bank 065', 'Electronics', 'PureLife', 'Citywide Distributors', 5151.32, 7142.28, 242, 55, 'Active'),
(66, 'Denim Jeans 066', 'Fashion', 'UrbanLeaf', 'Greenline Supplies', 123.69, 157.42, 149, 45, 'Active'),
(67, 'Wireless Mouse 067', 'Electronics', 'BrightHome', 'Sunrise Agencies', 1478.93, 2112.28, 209, 16, 'Active'),
(68, 'Coffee Powder 068', 'Groceries', 'UrbanLeaf', 'Prime Retail Supply', 278.32, 410.4, 97, 55, 'Active'),
(69, 'Cotton T-Shirt 069', 'Fashion', 'HomeNest', 'Metro Wholesale', 1417.2, 1861.8, 258, 18, 'Discontinued'),
(70, 'Wireless Mouse 070', 'Electronics', 'TechPro', 'Prime Retail Supply', 7589.64, 10076.47, 260, 59, 'Active'),
(71, 'Toor Dal 071', 'Groceries', 'BrightHome', 'Metro Wholesale', 480.2, 661.83, 164, 42, 'Active'),
(72, 'Sports Shoes 072', 'Fashion', 'Apex', 'Prime Retail Supply', 1738.84, 2673.14, 231, 18, 'Active'),
(73, 'Hair Oil 073', 'Personal Care', 'TechPro', 'Citywide Distributors', 472.8, 719.73, 111, 22, 'Active'),
(74, 'Frying Pan 074', 'Home & Kitchen', 'BrightHome', 'Southern Traders', 1803.32, 2558.11, 165, 55, 'Active'),
(75, 'LED Bulb 075', 'Home & Kitchen', 'HomeNest', 'Prime Retail Supply', 2385.91, 3589.27, 273, 28, 'Active'),
(76, 'Cotton T-Shirt 076', 'Fashion', 'TechPro', 'Metro Wholesale', 162.46, 192.11, 28, 22, 'Active'),
(77, 'Wheat Flour 077', 'Groceries', 'Apex', 'Southern Traders', 1011.27, 1432.92, 151, 23, 'Active'),
(78, 'Headphones 078', 'Electronics', 'PureLife', 'Metro Wholesale', 5640.95, 7956.43, 287, 24, 'Active'),
(79, 'Soap Pack 079', 'Personal Care', 'DailyChoice', 'A1 Enterprises', 461.16, 525.82, 195, 34, 'Active'),
(80, 'Water Bottle 080', 'Home & Kitchen', 'Nova', 'A1 Enterprises', 774.56, 1156.89, 226, 24, 'Active'),
(81, 'Mixer Grinder 081', 'Home & Kitchen', 'DailyChoice', 'A1 Enterprises', 1614.95, 2491.68, 38, 21, 'Discontinued'),
(82, 'Face Wash 082', 'Personal Care', 'StyleHub', 'Sri Lakshmi Distributors', 298.53, 405.8, 66, 20, 'Active'),
(83, 'Water Bottle 083', 'Home & Kitchen', 'FreshKart', 'Sunrise Agencies', 2507.14, 2974.89, 78, 30, 'Active'),
(84, 'Hair Oil 084', 'Personal Care', 'PureLife', 'Citywide Distributors', 79.82, 113.69, 269, 24, 'Discontinued'),
(85, 'Face Wash 085', 'Personal Care', 'TechPro', 'Southern Traders', 290.8, 392.85, 47, 32, 'Active'),
(86, 'Sugar 086', 'Groceries', 'FreshKart', 'Citywide Distributors', 369.95, 565.52, 271, 40, 'Discontinued'),
(87, 'Bluetooth Speaker 087', 'Electronics', 'FreshKart', 'Sunrise Agencies', 2353.04, 3285.25, 124, 12, 'Active'),
(88, 'Bedsheet 088', 'Home & Kitchen', 'UrbanLeaf', 'Prime Retail Supply', 957.54, 1370.54, 12, 43, 'Active'),
(89, 'LED Bulb 089', 'Home & Kitchen', 'PureLife', 'Sri Lakshmi Distributors', 1093.8, 1531.49, 164, 42, 'Active'),
(90, 'USB Cable 090', 'Electronics', 'TechPro', 'Sri Lakshmi Distributors', 5735.66, 6943.8, 109, 53, 'Active'),
(91, 'Power Bank 091', 'Electronics', 'TechPro', 'Prime Retail Supply', 5907.41, 9003.44, 78, 11, 'Active'),
(92, 'Water Bottle 092', 'Home & Kitchen', 'UrbanLeaf', 'Metro Wholesale', 265.6, 388.18, 285, 14, 'Active'),
(93, 'Wheat Flour 093', 'Groceries', 'StyleHub', 'Prime Retail Supply', 555.07, 718.21, 161, 11, 'Active'),
(94, 'Wireless Mouse 094', 'Electronics', 'HomeNest', 'Metro Wholesale', 6864.66, 9417.02, 37, 32, 'Active'),
(95, 'Keyboard 095', 'Electronics', 'Apex', 'Metro Wholesale', 2713.28, 4120.05, 195, 35, 'Active'),
(96, 'Smart Watch 096', 'Electronics', 'BrightHome', 'Greenline Supplies', 1443.34, 1859.2, 279, 28, 'Discontinued'),
(97, 'Wheat Flour 097', 'Groceries', 'FreshKart', 'Sri Lakshmi Distributors', 675.39, 917.64, 63, 12, 'Active'),
(98, 'Soap Pack 098', 'Personal Care', 'TechPro', 'Metro Wholesale', 222.39, 320.63, 176, 23, 'Active'),
(99, 'Body Lotion 099', 'Personal Care', 'BrightHome', 'Southern Traders', 170.78, 252.57, 99, 17, 'Active'),
(100, 'Shampoo 100', 'Personal Care', 'TechPro', 'Sunrise Agencies', 431.47, 496.82, 34, 26, 'Active'),
(101, 'Deodorant 101', 'Personal Care', 'FreshKart', 'Citywide Distributors', 113.85, 159.6, 51, 28, 'Active'),
(102, 'Sugar 102', 'Groceries', 'PureLife', 'Sunrise Agencies', 410.81, 576.59, 299, 19, 'Active'),
(103, 'Frying Pan 103', 'Home & Kitchen', 'StyleHub', 'Southern Traders', 96.53, 118.33, 113, 55, 'Active'),
(104, 'Handbag 104', 'Fashion', 'FreshKart', 'Southern Traders', 1261.69, 1592.97, 245, 39, 'Active'),
(105, 'LED Bulb 105', 'Home & Kitchen', 'TechPro', 'Metro Wholesale', 681.13, 940.54, 143, 18, 'Active'),
(106, 'Wheat Flour 106', 'Groceries', 'UrbanLeaf', 'Metro Wholesale', 1073.22, 1594.08, 15, 47, 'Active'),
(107, 'Toothpaste 107', 'Personal Care', 'Nova', 'A1 Enterprises', 369.23, 572.1, 241, 51, 'Active'),
(108, 'Bedsheet 108', 'Home & Kitchen', 'DailyChoice', 'A1 Enterprises', 537.87, 718.32, 46, 35, 'Active'),
(109, 'Power Bank 109', 'Electronics', 'HomeNest', 'Southern Traders', 6875.55, 8115.62, 81, 21, 'Active'),
(110, 'Body Lotion 110', 'Personal Care', 'PureLife', 'Citywide Distributors', 59.86, 86.64, 118, 14, 'Active'),
(111, 'Basmati Rice 111', 'Groceries', 'DailyChoice', 'Citywide Distributors', 481.01, 728.58, 23, 12, 'Discontinued'),
(112, 'Pressure Cooker 112', 'Home & Kitchen', 'TechPro', 'A1 Enterprises', 2935.26, 3619.84, 278, 46, 'Active'),
(113, 'Kurti 113', 'Fashion', 'HomeNest', 'Metro Wholesale', 987.99, 1266.43, 114, 43, 'Active'),
(114, 'LED Bulb 114', 'Home & Kitchen', 'PureLife', 'Sri Lakshmi Distributors', 1796.28, 2119.17, 84, 24, 'Active'),
(115, 'Mixer Grinder 115', 'Home & Kitchen', 'BrightHome', 'Southern Traders', 618.16, 852.36, 60, 52, 'Active'),
(116, 'Pressure Cooker 116', 'Home & Kitchen', 'PureLife', 'Sunrise Agencies', 1718.25, 2360.94, 210, 11, 'Active'),
(117, 'Toor Dal 117', 'Groceries', 'BrightHome', 'Sri Lakshmi Distributors', 1071.69, 1267.97, 85, 26, 'Active'),
(118, 'Soap Pack 118', 'Personal Care', 'HomeNest', 'Sri Lakshmi Distributors', 575.28, 824.39, 145, 15, 'Active'),
(119, 'Deodorant 119', 'Personal Care', 'PureLife', 'Southern Traders', 169.91, 220.31, 73, 60, 'Active'),
(120, 'Wheat Flour 120', 'Groceries', 'BrightHome', 'Citywide Distributors', 1108.76, 1526.22, 35, 24, 'Active'),
(121, 'Sunflower Oil 121', 'Groceries', 'Nova', 'Greenline Supplies', 639.19, 965.83, 214, 19, 'Active'),
(122, 'Spice Mix 122', 'Groceries', 'HomeNest', 'Sri Lakshmi Distributors', 1056.36, 1424.52, 60, 15, 'Active'),
(123, 'Basmati Rice 123', 'Groceries', 'StyleHub', 'Prime Retail Supply', 460.19, 524.01, 271, 37, 'Active'),
(124, 'Jacket 124', 'Fashion', 'FreshKart', 'Metro Wholesale', 834.82, 1026.36, 119, 15, 'Active'),
(125, 'Soap Pack 125', 'Personal Care', 'Apex', 'Greenline Supplies', 38.36, 55.23, 3, 46, 'Active'),
(126, 'Shampoo 126', 'Personal Care', 'StyleHub', 'Greenline Supplies', 457.98, 575.15, 185, 16, 'Active'),
(127, 'Hair Oil 127', 'Personal Care', 'Apex', 'Prime Retail Supply', 382.27, 528.72, 203, 58, 'Active'),
(128, 'Deodorant 128', 'Personal Care', 'BrightHome', 'Citywide Distributors', 378.84, 503.11, 157, 46, 'Active'),
(129, 'Formal Shirt 129', 'Fashion', 'UrbanLeaf', 'Greenline Supplies', 870.28, 1236.41, 82, 16, 'Active'),
(130, 'Kurti 130', 'Fashion', 'TechPro', 'Sri Lakshmi Distributors', 390.04, 598.62, 2, 15, 'Active'),
(131, 'Jacket 131', 'Fashion', 'UrbanLeaf', 'Metro Wholesale', 561.99, 719.04, 19, 56, 'Active'),
(132, 'Handbag 132', 'Fashion', 'HomeNest', 'Sri Lakshmi Distributors', 1708.8, 2516.55, 253, 38, 'Active'),
(133, 'Hair Oil 133', 'Personal Care', 'DailyChoice', 'Sri Lakshmi Distributors', 517.14, 692.73, 118, 49, 'Active'),
(134, 'Headphones 134', 'Electronics', 'DailyChoice', 'Sri Lakshmi Distributors', 8786.9, 10169.45, 141, 59, 'Active'),
(135, 'Jacket 135', 'Fashion', 'HomeNest', 'Greenline Supplies', 989.81, 1422.24, 35, 15, 'Active'),
(136, 'Sunscreen 136', 'Personal Care', 'FreshKart', 'A1 Enterprises', 174.17, 267.2, 232, 35, 'Active'),
(137, 'Storage Box 137', 'Home & Kitchen', 'StyleHub', 'Metro Wholesale', 1990.52, 2660.06, 174, 17, 'Active'),
(138, 'Dinner Set 138', 'Home & Kitchen', 'PureLife', 'Prime Retail Supply', 2006.04, 2910.94, 173, 59, 'Active'),
(139, 'Cotton T-Shirt 139', 'Fashion', 'PureLife', 'Metro Wholesale', 553.14, 710.54, 112, 53, 'Active'),
(140, 'Bedsheet 140', 'Home & Kitchen', 'FreshKart', 'Sri Lakshmi Distributors', 2476.8, 3054.49, 147, 15, 'Active'),
(141, 'Pressure Cooker 141', 'Home & Kitchen', 'TechPro', 'Southern Traders', 1709.82, 2174.93, 293, 27, 'Active'),
(142, 'Spice Mix 142', 'Groceries', 'DailyChoice', 'Greenline Supplies', 889.13, 1329.5, 105, 24, 'Active'),
(143, 'Sugar 143', 'Groceries', 'BrightHome', 'Metro Wholesale', 165.86, 191.36, 252, 49, 'Active'),
(144, 'Shampoo 144', 'Personal Care', 'PureLife', 'Citywide Distributors', 416.71, 554.94, 294, 27, 'Active'),
(145, 'Hair Oil 145', 'Personal Care', 'StyleHub', 'Greenline Supplies', 496.35, 583.28, 269, 37, 'Active'),
(146, 'Shampoo 146', 'Personal Care', 'TechPro', 'Citywide Distributors', 277.14, 392.19, 89, 39, 'Discontinued'),
(147, 'Deodorant 147', 'Personal Care', 'FreshKart', 'Sri Lakshmi Distributors', 42.27, 51.17, 297, 16, 'Active'),
(148, 'Hair Oil 148', 'Personal Care', 'BrightHome', 'A1 Enterprises', 180.84, 239.19, 175, 33, 'Active'),
(149, 'Sports Shoes 149', 'Fashion', 'StyleHub', 'Citywide Distributors', 733.33, 947.65, 230, 21, 'Active'),
(150, 'Toothpaste 150', 'Personal Care', 'UrbanLeaf', 'A1 Enterprises', 529.51, 719.5, 195, 22, 'Active'),
(151, 'Spice Mix 151', 'Groceries', 'Nova', 'Southern Traders', 520.29, 612.81, 264, 44, 'Active'),
(152, 'Handbag 152', 'Fashion', 'Apex', 'Sri Lakshmi Distributors', 789.32, 1118.41, 30, 23, 'Active'),
(153, 'Denim Jeans 153', 'Fashion', 'PureLife', 'Citywide Distributors', 556.41, 709.38, 285, 26, 'Active'),
(154, 'Denim Jeans 154', 'Fashion', 'FreshKart', 'Greenline Supplies', 1089.11, 1524.15, 275, 21, 'Discontinued'),
(155, 'Frying Pan 155', 'Home & Kitchen', 'FreshKart', 'Sunrise Agencies', 2729.63, 3581.77, 40, 34, 'Active'),
(156, 'Formal Shirt 156', 'Fashion', 'BrightHome', 'Citywide Distributors', 828.65, 1146.27, 207, 14, 'Active'),
(157, 'Mixer Grinder 157', 'Home & Kitchen', 'FreshKart', 'Citywide Distributors', 2313.3, 3297.58, 202, 27, 'Active'),
(158, 'LED Bulb 158', 'Home & Kitchen', 'StyleHub', 'Southern Traders', 708.89, 801.0, 120, 52, 'Active'),
(159, 'Power Bank 159', 'Electronics', 'BrightHome', 'Prime Retail Supply', 1151.33, 1321.07, 242, 45, 'Active'),
(160, 'Denim Jeans 160', 'Fashion', 'UrbanLeaf', 'A1 Enterprises', 1158.41, 1339.42, 199, 29, 'Active'),
(161, 'LED Bulb 161', 'Home & Kitchen', 'BrightHome', 'Southern Traders', 1881.46, 2245.26, 17, 52, 'Active'),
(162, 'LED Bulb 162', 'Home & Kitchen', 'PureLife', 'A1 Enterprises', 1956.02, 2304.39, 276, 21, 'Active'),
(163, 'Jacket 163', 'Fashion', 'TechPro', 'A1 Enterprises', 1646.99, 2185.74, 116, 15, 'Active'),
(164, 'Bedsheet 164', 'Home & Kitchen', 'Apex', 'Southern Traders', 1118.22, 1252.45, 69, 32, 'Active'),
(165, 'Shampoo 165', 'Personal Care', 'PureLife', 'Sunrise Agencies', 219.26, 317.78, 149, 48, 'Active'),
(166, 'Headphones 166', 'Electronics', 'DailyChoice', 'Prime Retail Supply', 7968.92, 10422.99, 127, 20, 'Active'),
(167, 'Jacket 167', 'Fashion', 'DailyChoice', 'A1 Enterprises', 253.07, 351.49, 264, 58, 'Active'),
(168, 'Hair Oil 168', 'Personal Care', 'Apex', 'A1 Enterprises', 288.94, 429.65, 93, 18, 'Active'),
(169, 'Socks 169', 'Fashion', 'Apex', 'Sunrise Agencies', 435.49, 491.38, 25, 44, 'Active'),
(170, 'Keyboard 170', 'Electronics', 'Apex', 'Southern Traders', 6507.96, 9323.67, 119, 15, 'Active'),
(171, 'Sports Shoes 171', 'Fashion', 'FreshKart', 'Prime Retail Supply', 643.45, 941.86, 190, 39, 'Active'),
(172, 'Headphones 172', 'Electronics', 'UrbanLeaf', 'Southern Traders', 740.34, 1076.11, 36, 44, 'Active'),
(173, 'Wheat Flour 173', 'Groceries', 'StyleHub', 'Sri Lakshmi Distributors', 168.3, 244.09, 127, 34, 'Active'),
(174, 'Sports Shoes 174', 'Fashion', 'Nova', 'Greenline Supplies', 894.2, 1297.96, 266, 52, 'Discontinued'),
(175, 'Jacket 175', 'Fashion', 'Apex', 'Citywide Distributors', 386.47, 553.87, 281, 43, 'Active'),
(176, 'Handbag 176', 'Fashion', 'DailyChoice', 'Citywide Distributors', 1611.03, 2402.65, 111, 17, 'Active'),
(177, 'Kurti 177', 'Fashion', 'Nova', 'Southern Traders', 1454.58, 1994.84, 202, 60, 'Active'),
(178, 'Smart Watch 178', 'Electronics', 'HomeNest', 'Southern Traders', 3499.74, 4054.37, 80, 41, 'Active'),
(179, 'Sunscreen 179', 'Personal Care', 'Nova', 'Sri Lakshmi Distributors', 253.64, 300.86, 274, 60, 'Active'),
(180, 'Sports Shoes 180', 'Fashion', 'FreshKart', 'Citywide Distributors', 1473.28, 1928.01, 98, 11, 'Active'),
(181, 'Storage Box 181', 'Home & Kitchen', 'Apex', 'Sri Lakshmi Distributors', 1739.73, 2275.78, 150, 44, 'Active'),
(182, 'Toor Dal 182', 'Groceries', 'TechPro', 'Citywide Distributors', 405.33, 535.61, 283, 20, 'Active'),
(183, 'Spice Mix 183', 'Groceries', 'Apex', 'A1 Enterprises', 661.39, 869.9, 259, 34, 'Active'),
(184, 'Headphones 184', 'Electronics', 'HomeNest', 'Greenline Supplies', 3056.07, 3506.04, 275, 34, 'Active'),
(185, 'Formal Shirt 185', 'Fashion', 'HomeNest', 'A1 Enterprises', 661.97, 923.84, 56, 16, 'Active'),
(186, 'Wireless Mouse 186', 'Electronics', 'BrightHome', 'Southern Traders', 7893.06, 9526.09, 248, 22, 'Active'),
(187, 'Soap Pack 187', 'Personal Care', 'PureLife', 'A1 Enterprises', 65.19, 79.2, 36, 10, 'Active'),
(188, 'Spice Mix 188', 'Groceries', 'UrbanLeaf', 'Sunrise Agencies', 966.2, 1107.36, 285, 57, 'Active'),
(189, 'Kurti 189', 'Fashion', 'Nova', 'A1 Enterprises', 1008.75, 1448.31, 155, 14, 'Discontinued'),
(190, 'Face Wash 190', 'Personal Care', 'UrbanLeaf', 'Greenline Supplies', 361.97, 434.9, 269, 52, 'Active'),
(191, 'Green Tea 191', 'Groceries', 'UrbanLeaf', 'Citywide Distributors', 817.53, 1162.61, 218, 16, 'Active'),
(192, 'Green Tea 192', 'Groceries', 'TechPro', 'Citywide Distributors', 797.6, 1076.42, 226, 32, 'Active'),
(193, 'Sunscreen 193', 'Personal Care', 'FreshKart', 'Prime Retail Supply', 504.97, 659.06, 165, 48, 'Active'),
(194, 'Toothpaste 194', 'Personal Care', 'StyleHub', 'A1 Enterprises', 256.41, 337.06, 203, 10, 'Active'),
(195, 'Water Bottle 195', 'Home & Kitchen', 'TechPro', 'Southern Traders', 3477.47, 4346.11, 153, 24, 'Active'),
(196, 'Water Bottle 196', 'Home & Kitchen', 'Apex', 'Southern Traders', 402.46, 530.43, 79, 18, 'Active'),
(197, 'Toothpaste 197', 'Personal Care', 'DailyChoice', 'A1 Enterprises', 533.81, 618.96, 204, 46, 'Active'),
(198, 'Headphones 198', 'Electronics', 'PureLife', 'Southern Traders', 4522.42, 6813.39, 295, 16, 'Active'),
(199, 'Water Bottle 199', 'Home & Kitchen', 'HomeNest', 'Prime Retail Supply', 348.39, 398.57, 171, 32, 'Active'),
(200, 'Jacket 200', 'Fashion', 'UrbanLeaf', 'Greenline Supplies', 1376.1, 2043.89, 5, 50, 'Active'),
(201, 'Cotton T-Shirt 201', 'Fashion', 'Apex', 'Sri Lakshmi Distributors', 656.45, 894.68, 167, 42, 'Active'),
(202, 'Basmati Rice 202', 'Groceries', 'StyleHub', 'Sunrise Agencies', 909.59, 1243.74, 46, 24, 'Active'),
(203, 'Formal Shirt 203', 'Fashion', 'BrightHome', 'Citywide Distributors', 258.68, 353.28, 25, 45, 'Active'),
(204, 'Webcam 204', 'Electronics', 'TechPro', 'Prime Retail Supply', 7020.97, 8257.09, 69, 40, 'Active'),
(205, 'Jacket 205', 'Fashion', 'HomeNest', 'Greenline Supplies', 1062.76, 1645.94, 268, 25, 'Active'),
(206, 'Bedsheet 206', 'Home & Kitchen', 'FreshKart', 'Metro Wholesale', 464.85, 603.3, 187, 32, 'Active'),
(207, 'Water Bottle 207', 'Home & Kitchen', 'Apex', 'Southern Traders', 3457.77, 4788.93, 226, 49, 'Active'),
(208, 'Power Bank 208', 'Electronics', 'DailyChoice', 'Citywide Distributors', 1614.92, 2314.58, 43, 17, 'Active'),
(209, 'Toor Dal 209', 'Groceries', 'Apex', 'Sri Lakshmi Distributors', 428.34, 627.88, 156, 38, 'Active'),
(210, 'Mixer Grinder 210', 'Home & Kitchen', 'TechPro', 'Greenline Supplies', 777.0, 1045.07, 132, 45, 'Active'),
(211, 'Basmati Rice 211', 'Groceries', 'StyleHub', 'Sri Lakshmi Distributors', 325.16, 372.58, 102, 60, 'Active'),
(212, 'Water Bottle 212', 'Home & Kitchen', 'PureLife', 'Sri Lakshmi Distributors', 307.76, 432.08, 184, 16, 'Active'),
(213, 'Sports Shoes 213', 'Fashion', 'StyleHub', 'Metro Wholesale', 1638.51, 2176.6, 272, 15, 'Active'),
(214, 'Deodorant 214', 'Personal Care', 'TechPro', 'Sri Lakshmi Distributors', 59.45, 90.16, 156, 31, 'Active'),
(215, 'Basmati Rice 215', 'Groceries', 'FreshKart', 'Citywide Distributors', 442.57, 553.21, 256, 27, 'Active'),
(216, 'Bedsheet 216', 'Home & Kitchen', 'Nova', 'A1 Enterprises', 851.49, 1078.81, 201, 52, 'Active'),
(217, 'Sports Shoes 217', 'Fashion', 'StyleHub', 'Greenline Supplies', 1082.47, 1410.87, 159, 48, 'Active'),
(218, 'Body Lotion 218', 'Personal Care', 'DailyChoice', 'Southern Traders', 392.33, 554.81, 103, 18, 'Active'),
(219, 'Body Lotion 219', 'Personal Care', 'StyleHub', 'Southern Traders', 438.58, 597.73, 80, 30, 'Active'),
(220, 'Face Wash 220', 'Personal Care', 'BrightHome', 'Citywide Distributors', 551.31, 651.97, 15, 58, 'Active'),
(221, 'Jacket 221', 'Fashion', 'Apex', 'Sunrise Agencies', 1372.62, 2022.32, 140, 19, 'Active'),
(222, 'USB Cable 222', 'Electronics', 'BrightHome', 'Sri Lakshmi Distributors', 6921.42, 9573.38, 136, 48, 'Active'),
(223, 'Coffee Powder 223', 'Groceries', 'DailyChoice', 'Sri Lakshmi Distributors', 447.13, 633.09, 244, 18, 'Active'),
(224, 'Deodorant 224', 'Personal Care', 'FreshKart', 'Southern Traders', 559.06, 744.29, 70, 20, 'Active'),
(225, 'Webcam 225', 'Electronics', 'Nova', 'A1 Enterprises', 8564.23, 10411.52, 103, 58, 'Active'),
(226, 'Spice Mix 226', 'Groceries', 'HomeNest', 'Sunrise Agencies', 833.24, 1243.79, 126, 37, 'Active'),
(227, 'Webcam 227', 'Electronics', 'FreshKart', 'Prime Retail Supply', 5600.67, 8060.83, 274, 43, 'Active'),
(228, 'Bluetooth Speaker 228', 'Electronics', 'PureLife', 'Sunrise Agencies', 7486.34, 8521.24, 125, 43, 'Active'),
(229, 'Webcam 229', 'Electronics', 'TechPro', 'Sri Lakshmi Distributors', 1911.19, 2501.76, 155, 59, 'Active'),
(230, 'Formal Shirt 230', 'Fashion', 'StyleHub', 'A1 Enterprises', 1150.07, 1315.05, 264, 19, 'Active'),
(231, 'Denim Jeans 231', 'Fashion', 'TechPro', 'Metro Wholesale', 422.02, 578.9, 279, 18, 'Active'),
(232, 'LED Bulb 232', 'Home & Kitchen', 'Nova', 'Southern Traders', 1631.59, 2456.43, 103, 39, 'Active'),
(233, 'Storage Box 233', 'Home & Kitchen', 'UrbanLeaf', 'Metro Wholesale', 470.44, 617.8, 185, 15, 'Active'),
(234, 'Formal Shirt 234', 'Fashion', 'StyleHub', 'Prime Retail Supply', 193.76, 231.25, 171, 46, 'Active'),
(235, 'Toor Dal 235', 'Groceries', 'BrightHome', 'Southern Traders', 928.76, 1060.7, 157, 29, 'Active'),
(236, 'Handbag 236', 'Fashion', 'BrightHome', 'Metro Wholesale', 1629.55, 2498.08, 1, 49, 'Active'),
(237, 'Smart Watch 237', 'Electronics', 'PureLife', 'Sunrise Agencies', 5005.64, 5618.69, 252, 25, 'Active'),
(238, 'Socks 238', 'Fashion', 'StyleHub', 'Sunrise Agencies', 253.4, 349.2, 125, 45, 'Active'),
(239, 'Toothpaste 239', 'Personal Care', 'Nova', 'Southern Traders', 126.18, 176.77, 18, 19, 'Active'),
(240, 'Hair Oil 240', 'Personal Care', 'FreshKart', 'Metro Wholesale', 65.15, 84.65, 91, 20, 'Active'),
(241, 'Body Lotion 241', 'Personal Care', 'PureLife', 'Citywide Distributors', 607.86, 705.14, 153, 30, 'Active'),
(242, 'Denim Jeans 242', 'Fashion', 'StyleHub', 'Metro Wholesale', 611.96, 720.8, 140, 31, 'Active'),
(243, 'Toothpaste 243', 'Personal Care', 'DailyChoice', 'Sri Lakshmi Distributors', 102.22, 146.56, 270, 15, 'Active'),
(244, 'Hair Oil 244', 'Personal Care', 'StyleHub', 'Citywide Distributors', 194.69, 266.2, 181, 18, 'Active'),
(245, 'Socks 245', 'Fashion', 'PureLife', 'Southern Traders', 1604.55, 1957.66, 148, 22, 'Active'),
(246, 'Smart Watch 246', 'Electronics', 'UrbanLeaf', 'Greenline Supplies', 7246.19, 11228.44, 211, 12, 'Active'),
(247, 'Toothpaste 247', 'Personal Care', 'Nova', 'Greenline Supplies', 459.36, 564.74, 34, 29, 'Active'),
(248, 'Sunscreen 248', 'Personal Care', 'Nova', 'Metro Wholesale', 456.79, 578.65, 291, 49, 'Discontinued'),
(249, 'Coffee Powder 249', 'Groceries', 'FreshKart', 'Citywide Distributors', 1108.68, 1470.13, 242, 12, 'Active'),
(250, 'Formal Shirt 250', 'Fashion', 'PureLife', 'Citywide Distributors', 896.95, 1318.6, 28, 43, 'Active');

-- -------------------- ORDERS: 250 ROWS --------------------
INSERT INTO Orders (Order_ID, Customer_ID, Product_ID, Order_Date, Quantity, Unit_Price, Discount, Total_Amount, Payment_Mode, Order_Status) VALUES
(1, 186, 174, '2025-11-20', 1, 1297.96, 0.0, 1297.96, 'Net Banking', 'Cancelled'),
(2, 85, 205, '2025-12-29', 2, 1645.94, 0.0, 3291.88, 'Debit Card', 'Returned'),
(3, 8, 87, '2026-01-20', 3, 3285.25, 788.46, 9067.29, 'Net Banking', 'Completed'),
(4, 48, 153, '2025-04-30', 5, 709.38, 354.69, 3192.21, 'Debit Card', 'Cancelled'),
(5, 9, 70, '2026-02-28', 2, 10076.47, 1007.65, 19145.29, 'Credit Card', 'Completed'),
(6, 116, 213, '2025-11-06', 4, 2176.6, 696.51, 8009.89, 'Debit Card', 'Completed'),
(7, 29, 96, '2025-02-08', 4, 1859.2, 0.0, 7436.8, 'Cash', 'Pending'),
(8, 7, 205, '2026-05-10', 3, 1645.94, 0.0, 4937.82, 'Debit Card', 'Completed'),
(9, 188, 224, '2026-06-21', 5, 744.29, 558.22, 3163.23, 'Debit Card', 'Completed'),
(10, 197, 224, '2025-04-11', 3, 744.29, 0.0, 2232.87, 'Wallet', 'Completed'),
(11, 118, 100, '2026-06-19', 2, 496.82, 0.0, 993.64, 'Debit Card', 'Completed'),
(12, 176, 218, '2026-09-01', 2, 554.81, 33.29, 1076.33, 'Cash', 'Completed'),
(13, 27, 134, '2026-11-06', 5, 10169.45, 0.0, 50847.25, 'Net Banking', 'Returned'),
(14, 80, 164, '2025-08-03', 6, 1252.45, 0.0, 7514.7, 'Credit Card', 'Completed'),
(15, 71, 137, '2025-11-23', 8, 2660.06, 2128.05, 19152.43, 'UPI', 'Completed'),
(16, 39, 41, '2025-10-08', 2, 1911.04, 0.0, 3822.08, 'Net Banking', 'Pending'),
(17, 132, 27, '2025-07-31', 6, 61.25, 29.4, 338.1, 'Debit Card', 'Completed'),
(18, 37, 242, '2025-10-18', 4, 720.8, 0.0, 2883.2, 'UPI', 'Completed'),
(19, 157, 229, '2025-12-13', 8, 2501.76, 0.0, 20014.08, 'Credit Card', 'Completed'),
(20, 121, 232, '2026-11-23', 1, 2456.43, 0.0, 2456.43, 'Cash', 'Completed'),
(21, 23, 110, '2026-02-06', 3, 86.64, 25.99, 233.93, 'Net Banking', 'Pending'),
(22, 162, 215, '2026-04-02', 6, 553.21, 99.58, 3219.68, 'Debit Card', 'Returned'),
(23, 51, 183, '2026-11-18', 2, 869.9, 260.97, 1478.83, 'Cash', 'Pending'),
(24, 34, 24, '2026-04-25', 2, 442.19, 44.22, 840.16, 'Debit Card', 'Cancelled'),
(25, 165, 182, '2026-04-22', 8, 535.61, 0.0, 4284.88, 'Credit Card', 'Completed'),
(26, 221, 230, '2026-09-24', 5, 1315.05, 197.26, 6377.99, 'Cash', 'Completed'),
(27, 180, 235, '2026-11-13', 6, 1060.7, 954.63, 5409.57, 'Debit Card', 'Completed'),
(28, 125, 8, '2025-03-08', 8, 12010.15, 0.0, 96081.2, 'Debit Card', 'Completed'),
(29, 119, 217, '2025-06-24', 5, 1410.87, 1058.15, 5996.2, 'Debit Card', 'Pending'),
(30, 148, 33, '2026-06-05', 2, 637.15, 63.72, 1210.58, 'Wallet', 'Returned'),
(31, 28, 84, '2026-07-24', 2, 113.69, 34.11, 193.27, 'Debit Card', 'Pending'),
(32, 119, 103, '2026-08-28', 7, 118.33, 0.0, 828.31, 'Net Banking', 'Completed'),
(33, 141, 41, '2026-05-09', 7, 1911.04, 0.0, 13377.28, 'Debit Card', 'Completed'),
(34, 209, 178, '2026-08-29', 7, 4054.37, 4257.09, 24123.5, 'Cash', 'Pending'),
(35, 202, 88, '2026-07-12', 4, 1370.54, 0.0, 5482.16, 'Wallet', 'Cancelled'),
(36, 20, 190, '2026-08-11', 8, 434.9, 0.0, 3479.2, 'Net Banking', 'Pending'),
(37, 119, 84, '2026-07-23', 2, 113.69, 34.11, 193.27, 'Cash', 'Completed'),
(38, 79, 245, '2026-02-20', 2, 1957.66, 313.23, 3602.09, 'UPI', 'Cancelled'),
(39, 209, 153, '2026-01-24', 6, 709.38, 212.81, 4043.47, 'Wallet', 'Cancelled'),
(40, 16, 24, '2025-08-11', 3, 442.19, 106.13, 1220.44, 'Wallet', 'Returned'),
(41, 1, 194, '2025-05-31', 3, 337.06, 50.56, 960.62, 'Net Banking', 'Completed'),
(42, 100, 158, '2026-08-15', 8, 801.0, 0.0, 6408.0, 'Credit Card', 'Cancelled'),
(43, 225, 82, '2025-11-03', 5, 405.8, 101.45, 1927.55, 'Wallet', 'Completed'),
(44, 23, 150, '2025-01-09', 7, 719.5, 755.48, 4281.02, 'Credit Card', 'Returned'),
(45, 76, 16, '2026-01-14', 1, 4862.37, 0.0, 4862.37, 'Wallet', 'Pending'),
(46, 211, 92, '2025-04-23', 5, 388.18, 291.13, 1649.77, 'UPI', 'Completed'),
(47, 111, 180, '2026-08-28', 7, 1928.01, 1349.61, 12146.46, 'Debit Card', 'Cancelled'),
(48, 98, 104, '2026-01-26', 7, 1592.97, 892.06, 10258.73, 'Credit Card', 'Cancelled'),
(49, 45, 122, '2025-05-23', 4, 1424.52, 455.85, 5242.23, 'Cash', 'Returned'),
(50, 237, 93, '2026-03-04', 3, 718.21, 64.64, 2089.99, 'Wallet', 'Completed'),
(51, 35, 3, '2025-03-15', 1, 206.69, 0.0, 206.69, 'Wallet', 'Completed'),
(52, 169, 112, '2025-05-20', 2, 3619.84, 0.0, 7239.68, 'Wallet', 'Returned'),
(53, 107, 221, '2026-04-12', 7, 2022.32, 1132.5, 13023.74, 'Credit Card', 'Completed'),
(54, 131, 109, '2026-07-20', 8, 8115.62, 3246.25, 61678.71, 'Debit Card', 'Completed'),
(55, 48, 109, '2026-09-12', 1, 8115.62, 649.25, 7466.37, 'Cash', 'Returned'),
(56, 188, 61, '2026-05-29', 5, 473.52, 118.38, 2249.22, 'Net Banking', 'Pending'),
(57, 94, 9, '2025-02-08', 8, 472.92, 378.34, 3405.02, 'Debit Card', 'Completed'),
(58, 149, 124, '2025-03-23', 3, 1026.36, 307.91, 2771.17, 'Wallet', 'Pending'),
(59, 220, 193, '2025-10-14', 8, 659.06, 421.8, 4850.68, 'UPI', 'Pending'),
(60, 228, 157, '2025-04-01', 4, 3297.58, 659.52, 12530.8, 'Wallet', 'Cancelled'),
(61, 170, 246, '2026-11-16', 2, 11228.44, 2245.69, 20211.19, 'Wallet', 'Pending'),
(62, 205, 149, '2025-11-16', 1, 947.65, 28.43, 919.22, 'Net Banking', 'Returned'),
(63, 3, 121, '2026-04-10', 8, 965.83, 618.13, 7108.51, 'Wallet', 'Completed'),
(64, 108, 91, '2025-10-29', 5, 9003.44, 0.0, 45017.2, 'UPI', 'Cancelled'),
(65, 237, 153, '2025-11-08', 5, 709.38, 0.0, 3546.9, 'Wallet', 'Completed'),
(66, 149, 44, '2026-08-10', 1, 241.98, 24.2, 217.78, 'Debit Card', 'Returned'),
(67, 189, 160, '2025-01-28', 5, 1339.42, 334.86, 6362.24, 'UPI', 'Completed'),
(68, 130, 20, '2025-10-12', 5, 212.25, 0.0, 1061.25, 'Net Banking', 'Completed'),
(69, 71, 220, '2025-09-21', 1, 651.97, 65.2, 586.77, 'UPI', 'Pending'),
(70, 45, 233, '2026-08-29', 3, 617.8, 185.34, 1668.06, 'Cash', 'Completed'),
(71, 207, 45, '2025-09-25', 4, 3283.94, 656.79, 12478.97, 'Credit Card', 'Returned'),
(72, 136, 221, '2025-02-03', 6, 2022.32, 0.0, 12133.92, 'Credit Card', 'Pending'),
(73, 240, 211, '2025-06-07', 8, 372.58, 447.1, 2533.54, 'Cash', 'Returned'),
(74, 99, 61, '2026-11-08', 8, 473.52, 378.82, 3409.34, 'Wallet', 'Completed'),
(75, 54, 148, '2025-12-20', 1, 239.19, 23.92, 215.27, 'Debit Card', 'Returned'),
(76, 210, 30, '2025-02-23', 3, 4299.77, 644.97, 12254.34, 'Cash', 'Completed'),
(77, 78, 122, '2026-06-30', 4, 1424.52, 284.9, 5413.18, 'Wallet', 'Cancelled'),
(78, 100, 122, '2025-09-26', 3, 1424.52, 341.88, 3931.68, 'Cash', 'Completed'),
(79, 74, 238, '2026-04-05', 7, 349.2, 244.44, 2199.96, 'Debit Card', 'Pending'),
(80, 175, 245, '2025-02-12', 2, 1957.66, 313.23, 3602.09, 'Wallet', 'Completed'),
(81, 245, 217, '2026-03-19', 5, 1410.87, 211.63, 6842.72, 'Debit Card', 'Completed'),
(82, 206, 26, '2025-09-19', 7, 3942.12, 1379.74, 26215.1, 'Wallet', 'Cancelled'),
(83, 62, 188, '2026-11-20', 4, 1107.36, 354.36, 4075.08, 'Debit Card', 'Cancelled'),
(84, 177, 47, '2025-11-17', 1, 7474.3, 747.43, 6726.87, 'UPI', 'Returned'),
(85, 18, 4, '2026-02-26', 2, 657.54, 105.21, 1209.87, 'UPI', 'Cancelled'),
(86, 115, 90, '2025-08-13', 5, 6943.8, 1041.57, 33677.43, 'Credit Card', 'Completed'),
(87, 7, 159, '2025-04-05', 1, 1321.07, 105.69, 1215.38, 'Wallet', 'Returned'),
(88, 56, 244, '2026-09-06', 2, 266.2, 53.24, 479.16, 'UPI', 'Completed'),
(89, 220, 155, '2025-05-14', 7, 3581.77, 2507.24, 22565.15, 'Wallet', 'Pending'),
(90, 206, 248, '2025-07-09', 2, 578.65, 115.73, 1041.57, 'Credit Card', 'Completed'),
(91, 76, 120, '2026-11-08', 2, 1526.22, 305.24, 2747.2, 'Cash', 'Completed'),
(92, 197, 110, '2026-11-15', 6, 86.64, 15.6, 504.24, 'Credit Card', 'Returned'),
(93, 19, 71, '2025-03-05', 7, 661.83, 231.64, 4401.17, 'Debit Card', 'Completed'),
(94, 67, 245, '2025-09-29', 3, 1957.66, 293.65, 5579.33, 'UPI', 'Completed'),
(95, 238, 52, '2026-09-17', 7, 503.56, 0.0, 3524.92, 'Wallet', 'Completed'),
(96, 28, 37, '2026-07-08', 7, 916.71, 0.0, 6416.97, 'Net Banking', 'Cancelled'),
(97, 28, 234, '2026-03-29', 5, 231.25, 0.0, 1156.25, 'UPI', 'Completed'),
(98, 19, 147, '2025-09-14', 8, 51.17, 0.0, 409.36, 'Cash', 'Completed'),
(99, 168, 164, '2025-01-01', 1, 1252.45, 125.25, 1127.2, 'Cash', 'Completed'),
(100, 39, 180, '2025-12-04', 7, 1928.01, 1079.69, 12416.38, 'UPI', 'Pending'),
(101, 182, 241, '2026-05-18', 8, 705.14, 282.06, 5359.06, 'Cash', 'Returned'),
(102, 187, 200, '2025-03-13', 4, 2043.89, 0.0, 8175.56, 'Cash', 'Cancelled'),
(103, 210, 200, '2026-05-09', 2, 2043.89, 327.02, 3760.76, 'Net Banking', 'Completed'),
(104, 86, 175, '2025-11-07', 7, 553.87, 0.0, 3877.09, 'Wallet', 'Cancelled'),
(105, 24, 94, '2026-07-02', 6, 9417.02, 0.0, 56502.12, 'Cash', 'Returned'),
(106, 197, 75, '2026-10-26', 4, 3589.27, 0.0, 14357.08, 'Net Banking', 'Completed'),
(107, 248, 99, '2026-11-08', 4, 252.57, 30.31, 979.97, 'Wallet', 'Completed'),
(108, 230, 28, '2026-10-08', 6, 418.92, 125.68, 2387.84, 'UPI', 'Cancelled'),
(109, 113, 189, '2025-07-14', 3, 1448.31, 0.0, 4344.93, 'Credit Card', 'Completed'),
(110, 185, 152, '2025-09-02', 8, 1118.41, 447.36, 8499.92, 'UPI', 'Returned'),
(111, 139, 165, '2025-11-12', 8, 317.78, 203.38, 2338.86, 'Cash', 'Completed'),
(112, 10, 87, '2025-02-27', 6, 3285.25, 2956.72, 16754.78, 'Wallet', 'Completed'),
(113, 104, 31, '2025-08-05', 8, 8722.83, 6978.26, 62804.38, 'Net Banking', 'Completed'),
(114, 190, 149, '2025-08-27', 2, 947.65, 0.0, 1895.3, 'Wallet', 'Completed'),
(115, 126, 168, '2025-01-20', 8, 429.65, 274.98, 3162.22, 'UPI', 'Completed'),
(116, 180, 167, '2025-05-14', 1, 351.49, 0.0, 351.49, 'Wallet', 'Completed'),
(117, 232, 79, '2025-04-10', 8, 525.82, 336.52, 3870.04, 'Credit Card', 'Returned'),
(118, 152, 17, '2025-04-19', 2, 4264.9, 426.49, 8103.31, 'Net Banking', 'Returned'),
(119, 158, 57, '2025-03-06', 4, 187.98, 37.6, 714.32, 'Debit Card', 'Returned'),
(120, 214, 189, '2026-11-26', 7, 1448.31, 304.15, 9834.02, 'UPI', 'Cancelled'),
(121, 148, 140, '2025-05-21', 6, 3054.49, 2749.04, 15577.9, 'Credit Card', 'Returned'),
(122, 12, 152, '2025-06-27', 6, 1118.41, 0.0, 6710.46, 'UPI', 'Completed'),
(123, 37, 194, '2026-03-02', 3, 337.06, 101.12, 910.06, 'Debit Card', 'Pending'),
(124, 43, 113, '2025-09-07', 1, 1266.43, 0.0, 1266.43, 'UPI', 'Returned'),
(125, 217, 162, '2026-09-20', 7, 2304.39, 2419.61, 13711.12, 'Credit Card', 'Completed'),
(126, 226, 125, '2025-03-24', 1, 55.23, 0.0, 55.23, 'Credit Card', 'Completed'),
(127, 181, 167, '2026-08-31', 5, 351.49, 87.87, 1669.58, 'Wallet', 'Returned'),
(128, 203, 198, '2026-05-03', 3, 6813.39, 0.0, 20440.17, 'Credit Card', 'Cancelled'),
(129, 70, 134, '2026-04-07', 7, 10169.45, 0.0, 71186.15, 'Credit Card', 'Pending'),
(130, 178, 10, '2026-09-03', 3, 2720.32, 816.1, 7344.86, 'Cash', 'Pending'),
(131, 244, 23, '2026-10-05', 5, 1356.89, 203.53, 6580.92, 'Cash', 'Completed'),
(132, 143, 61, '2025-07-16', 2, 473.52, 75.76, 871.28, 'UPI', 'Pending'),
(133, 93, 221, '2026-07-07', 4, 2022.32, 404.46, 7684.82, 'Wallet', 'Cancelled'),
(134, 54, 71, '2025-02-24', 4, 661.83, 0.0, 2647.32, 'Credit Card', 'Cancelled'),
(135, 217, 248, '2026-05-01', 8, 578.65, 0.0, 4629.2, 'Credit Card', 'Cancelled'),
(136, 237, 12, '2025-02-25', 6, 7561.51, 1361.07, 44007.99, 'Credit Card', 'Completed'),
(137, 65, 86, '2026-09-24', 8, 565.52, 0.0, 4524.16, 'UPI', 'Cancelled'),
(138, 14, 237, '2026-07-05', 3, 5618.69, 0.0, 16856.07, 'UPI', 'Completed'),
(139, 132, 30, '2025-03-14', 4, 4299.77, 1719.91, 15479.17, 'Cash', 'Pending'),
(140, 149, 84, '2026-03-06', 4, 113.69, 45.48, 409.28, 'Wallet', 'Completed'),
(141, 59, 200, '2025-04-23', 6, 2043.89, 0.0, 12263.34, 'UPI', 'Completed'),
(142, 189, 106, '2025-07-24', 7, 1594.08, 0.0, 11158.56, 'UPI', 'Completed'),
(143, 150, 125, '2025-02-25', 7, 55.23, 0.0, 386.61, 'Credit Card', 'Pending'),
(144, 117, 46, '2026-02-01', 6, 1376.2, 0.0, 8257.2, 'Cash', 'Cancelled'),
(145, 50, 162, '2026-01-03', 5, 2304.39, 0.0, 11521.95, 'Debit Card', 'Completed'),
(146, 9, 178, '2026-08-06', 1, 4054.37, 121.63, 3932.74, 'Credit Card', 'Completed'),
(147, 219, 120, '2026-04-15', 7, 1526.22, 0.0, 10683.54, 'Debit Card', 'Completed'),
(148, 227, 76, '2026-09-11', 3, 192.11, 86.45, 489.88, 'Wallet', 'Pending'),
(149, 232, 44, '2026-08-15', 4, 241.98, 0.0, 967.92, 'Cash', 'Returned'),
(150, 134, 126, '2025-08-10', 8, 575.15, 690.18, 3911.02, 'Cash', 'Completed'),
(151, 4, 187, '2026-03-15', 4, 79.2, 0.0, 316.8, 'Debit Card', 'Completed'),
(152, 149, 57, '2026-08-29', 3, 187.98, 45.12, 518.82, 'UPI', 'Completed'),
(153, 12, 11, '2026-04-27', 1, 2495.09, 124.75, 2370.34, 'Net Banking', 'Completed'),
(154, 123, 208, '2025-04-11', 8, 2314.58, 925.83, 17590.81, 'Credit Card', 'Completed'),
(155, 143, 193, '2025-01-13', 7, 659.06, 0.0, 4613.42, 'Credit Card', 'Completed'),
(156, 76, 62, '2026-10-26', 2, 1305.32, 0.0, 2610.64, 'Cash', 'Cancelled'),
(157, 79, 42, '2026-04-16', 1, 2212.34, 110.62, 2101.72, 'Cash', 'Returned'),
(158, 36, 224, '2026-02-20', 3, 744.29, 334.93, 1897.94, 'Debit Card', 'Cancelled'),
(159, 119, 181, '2026-10-11', 1, 2275.78, 341.37, 1934.41, 'Wallet', 'Completed'),
(160, 99, 229, '2025-12-07', 1, 2501.76, 75.05, 2426.71, 'Cash', 'Returned'),
(161, 70, 179, '2026-09-20', 4, 300.86, 180.52, 1022.92, 'Wallet', 'Completed'),
(162, 159, 226, '2025-12-10', 1, 1243.79, 99.5, 1144.29, 'Wallet', 'Completed'),
(163, 228, 14, '2025-04-24', 7, 10638.13, 2234.01, 72232.9, 'Cash', 'Pending'),
(164, 11, 94, '2026-01-11', 3, 9417.02, 2825.11, 25425.95, 'Net Banking', 'Cancelled'),
(165, 18, 144, '2025-07-29', 3, 554.94, 49.94, 1614.88, 'Credit Card', 'Pending'),
(166, 30, 167, '2026-05-05', 4, 351.49, 210.89, 1195.07, 'Wallet', 'Returned'),
(167, 58, 83, '2025-12-28', 5, 2974.89, 1189.96, 13684.49, 'Wallet', 'Completed'),
(168, 71, 14, '2025-03-06', 6, 10638.13, 1914.86, 61913.92, 'Cash', 'Completed'),
(169, 129, 135, '2025-05-06', 8, 1422.24, 1137.79, 10240.13, 'Net Banking', 'Cancelled'),
(170, 212, 137, '2025-10-27', 8, 2660.06, 1702.44, 19578.04, 'Debit Card', 'Returned'),
(171, 173, 243, '2025-03-09', 4, 146.56, 29.31, 556.93, 'UPI', 'Completed'),
(172, 101, 230, '2025-07-03', 5, 1315.05, 0.0, 6575.25, 'UPI', 'Completed'),
(173, 71, 29, '2025-06-01', 8, 859.0, 0.0, 6872.0, 'Credit Card', 'Pending'),
(174, 244, 161, '2025-01-24', 5, 2245.26, 561.31, 10664.99, 'Wallet', 'Pending'),
(175, 239, 34, '2026-05-01', 6, 1950.37, 585.11, 11117.11, 'Cash', 'Cancelled'),
(176, 166, 6, '2025-10-26', 4, 1068.98, 0.0, 4275.92, 'UPI', 'Returned'),
(177, 206, 60, '2026-06-17', 6, 212.38, 63.71, 1210.57, 'Net Banking', 'Completed'),
(178, 168, 166, '2025-12-01', 8, 10422.99, 6670.71, 76713.21, 'Wallet', 'Cancelled'),
(179, 136, 216, '2026-07-16', 8, 1078.81, 431.52, 8198.96, 'Debit Card', 'Pending'),
(180, 34, 230, '2025-11-10', 3, 1315.05, 591.77, 3353.38, 'Debit Card', 'Completed'),
(181, 124, 96, '2025-10-23', 1, 1859.2, 0.0, 1859.2, 'Debit Card', 'Completed'),
(182, 117, 245, '2025-06-20', 3, 1957.66, 587.3, 5285.68, 'Net Banking', 'Completed'),
(183, 47, 250, '2025-06-29', 3, 1318.6, 0.0, 3955.8, 'Credit Card', 'Completed'),
(184, 11, 82, '2026-08-12', 3, 405.8, 60.87, 1156.53, 'Debit Card', 'Completed'),
(185, 48, 53, '2026-07-30', 1, 4495.34, 449.53, 4045.81, 'Debit Card', 'Completed'),
(186, 38, 96, '2026-04-05', 3, 1859.2, 446.21, 5131.39, 'Debit Card', 'Completed'),
(187, 236, 7, '2026-02-19', 8, 1054.79, 1265.75, 7172.57, 'Credit Card', 'Completed'),
(188, 238, 82, '2025-06-09', 1, 405.8, 40.58, 365.22, 'Net Banking', 'Pending'),
(189, 85, 166, '2025-10-30', 8, 10422.99, 2501.52, 80882.4, 'Net Banking', 'Cancelled'),
(190, 38, 205, '2026-08-02', 8, 1645.94, 395.03, 12772.49, 'Wallet', 'Completed'),
(191, 188, 123, '2025-02-11', 3, 524.01, 157.2, 1414.83, 'Net Banking', 'Completed'),
(192, 79, 7, '2026-02-16', 4, 1054.79, 210.96, 4008.2, 'Debit Card', 'Completed'),
(193, 84, 15, '2026-09-15', 4, 688.67, 220.37, 2534.31, 'Net Banking', 'Completed'),
(194, 201, 240, '2025-10-12', 4, 84.65, 0.0, 338.6, 'UPI', 'Pending'),
(195, 218, 115, '2026-11-25', 2, 852.36, 136.38, 1568.34, 'Cash', 'Completed'),
(196, 126, 82, '2026-09-10', 1, 405.8, 40.58, 365.22, 'Debit Card', 'Completed'),
(197, 38, 184, '2026-03-14', 6, 3506.04, 1051.81, 19984.43, 'Debit Card', 'Completed'),
(198, 73, 89, '2025-12-26', 5, 1531.49, 382.87, 7274.58, 'Net Banking', 'Completed'),
(199, 56, 187, '2026-03-31', 7, 79.2, 83.16, 471.24, 'Cash', 'Completed'),
(200, 42, 207, '2026-03-11', 7, 4788.93, 0.0, 33522.51, 'Net Banking', 'Pending'),
(201, 23, 37, '2025-08-01', 5, 916.71, 229.18, 4354.37, 'Net Banking', 'Completed'),
(202, 17, 239, '2026-08-28', 7, 176.77, 0.0, 1237.39, 'UPI', 'Completed'),
(203, 164, 235, '2025-10-07', 7, 1060.7, 0.0, 7424.9, 'Net Banking', 'Completed'),
(204, 182, 146, '2025-05-21', 4, 392.19, 0.0, 1568.76, 'Cash', 'Completed'),
(205, 142, 126, '2025-02-13', 5, 575.15, 431.36, 2444.39, 'Net Banking', 'Completed'),
(206, 127, 144, '2026-04-20', 4, 554.94, 0.0, 2219.76, 'UPI', 'Completed'),
(207, 68, 77, '2026-10-18', 8, 1432.92, 0.0, 11463.36, 'Wallet', 'Cancelled'),
(208, 229, 74, '2026-03-04', 3, 2558.11, 383.72, 7290.61, 'Wallet', 'Cancelled'),
(209, 63, 8, '2025-05-03', 5, 12010.15, 3002.54, 57048.21, 'UPI', 'Pending'),
(210, 191, 93, '2026-08-19', 8, 718.21, 459.65, 5286.03, 'Cash', 'Returned'),
(211, 67, 161, '2026-05-03', 2, 2245.26, 134.72, 4355.8, 'Net Banking', 'Cancelled'),
(212, 148, 5, '2025-09-23', 3, 680.1, 163.22, 1877.08, 'UPI', 'Completed'),
(213, 82, 119, '2025-05-19', 6, 220.31, 0.0, 1321.86, 'UPI', 'Completed'),
(214, 93, 108, '2026-10-14', 6, 718.32, 0.0, 4309.92, 'Debit Card', 'Completed'),
(215, 136, 164, '2025-03-20', 4, 1252.45, 751.47, 4258.33, 'Wallet', 'Completed'),
(216, 196, 25, '2026-09-06', 3, 6191.24, 1485.9, 17087.82, 'Debit Card', 'Returned'),
(217, 81, 212, '2025-11-05', 5, 432.08, 216.04, 1944.36, 'Wallet', 'Cancelled'),
(218, 93, 25, '2026-07-02', 6, 6191.24, 5572.12, 31575.32, 'Credit Card', 'Completed'),
(219, 36, 133, '2025-10-16', 6, 692.73, 623.46, 3532.92, 'Cash', 'Completed'),
(220, 88, 236, '2025-06-16', 2, 2498.08, 0.0, 4996.16, 'Credit Card', 'Pending'),
(221, 57, 213, '2025-07-12', 2, 2176.6, 217.66, 4135.54, 'Cash', 'Completed'),
(222, 30, 210, '2025-05-15', 1, 1045.07, 52.25, 992.82, 'Debit Card', 'Completed'),
(223, 177, 93, '2025-05-23', 8, 718.21, 459.65, 5286.03, 'Net Banking', 'Returned'),
(224, 249, 88, '2025-06-26', 5, 1370.54, 0.0, 6852.7, 'Wallet', 'Returned'),
(225, 31, 57, '2025-05-12', 3, 187.98, 56.39, 507.55, 'Credit Card', 'Completed'),
(226, 33, 54, '2025-05-14', 2, 1417.26, 141.73, 2692.79, 'Wallet', 'Returned'),
(227, 201, 29, '2025-03-21', 1, 859.0, 128.85, 730.15, 'Cash', 'Returned'),
(228, 111, 11, '2025-07-21', 2, 2495.09, 0.0, 4990.18, 'Wallet', 'Pending'),
(229, 152, 16, '2026-04-26', 2, 4862.37, 291.74, 9433.0, 'UPI', 'Completed'),
(230, 78, 171, '2025-01-11', 2, 941.86, 282.56, 1601.16, 'UPI', 'Pending'),
(231, 53, 151, '2025-07-24', 3, 612.81, 183.84, 1654.59, 'Debit Card', 'Completed'),
(232, 24, 38, '2025-10-12', 6, 869.36, 156.48, 5059.68, 'Credit Card', 'Returned'),
(233, 129, 200, '2026-09-20', 4, 2043.89, 654.04, 7521.52, 'Net Banking', 'Completed'),
(234, 26, 210, '2026-08-16', 1, 1045.07, 83.61, 961.46, 'Credit Card', 'Cancelled'),
(235, 50, 247, '2025-10-16', 3, 564.74, 254.13, 1440.09, 'Net Banking', 'Completed'),
(236, 250, 186, '2025-04-12', 4, 9526.09, 3048.35, 35056.01, 'Wallet', 'Completed'),
(237, 94, 179, '2026-08-27', 3, 300.86, 45.13, 857.45, 'Wallet', 'Completed'),
(238, 47, 214, '2025-12-30', 7, 90.16, 31.56, 599.56, 'Credit Card', 'Pending'),
(239, 59, 105, '2025-04-26', 6, 940.54, 0.0, 5643.24, 'Cash', 'Completed'),
(240, 134, 35, '2026-05-23', 6, 511.79, 307.07, 2763.67, 'Debit Card', 'Pending'),
(241, 185, 11, '2025-03-26', 6, 2495.09, 748.53, 14222.01, 'UPI', 'Completed'),
(242, 73, 117, '2026-09-07', 5, 1267.97, 633.99, 5705.86, 'Cash', 'Completed'),
(243, 142, 105, '2025-10-25', 7, 940.54, 0.0, 6583.78, 'UPI', 'Returned'),
(244, 206, 122, '2026-11-27', 6, 1424.52, 0.0, 8547.12, 'UPI', 'Cancelled'),
(245, 126, 173, '2025-04-18', 7, 244.09, 85.43, 1623.2, 'Net Banking', 'Cancelled'),
(246, 174, 22, '2025-05-03', 3, 5938.47, 890.77, 16924.64, 'Cash', 'Cancelled'),
(247, 152, 27, '2025-06-22', 2, 61.25, 3.67, 118.83, 'Credit Card', 'Completed'),
(248, 52, 153, '2026-02-18', 2, 709.38, 0.0, 1418.76, 'Cash', 'Cancelled'),
(249, 128, 72, '2026-08-19', 5, 2673.14, 2004.86, 11360.84, 'Wallet', 'Completed'),
(250, 92, 122, '2026-11-14', 7, 1424.52, 498.58, 9473.06, 'Net Banking', 'Completed');

SELECT * FROM retail_business_db.customers;
SELECT * FROM retail_business_db.orders;
SELECT * FROM retail_business_db.products;
use retail_business_db;

-- 1. Display all customer details.
SELECT * FROM Customers;

-- 2. Find customers from Chennai.
SELECT Customer_Name, City
FROM Customers
WHERE City = 'Chennai';

-- 3. Display all unique product categories.
SELECT DISTINCT Category
FROM Products;

-- 4. Find products with selling price greater than ₹1,000.
SELECT Product_Name, Selling_Price
FROM Products
WHERE Selling_Price > 1000;

-- 5. Display the 10 most expensive products.
SELECT Product_Name, Selling_Price
FROM Products
ORDER BY Selling_Price DESC
LIMIT 10;

-- 6. Find customers aged between 25 and 40.
SELECT Customer_Name, Age
FROM Customers
WHERE Age BETWEEN 25 AND 40;

-- 7. Find orders placed during 2026.
SELECT *
FROM Orders
WHERE YEAR(Order_Date) = 2026;


-- 8. Display orders paid using UPI.
SELECT *
FROM Orders
WHERE Payment_Mode = 'UPI';

-- 9. Find products that are out of stock.
SELECT *
FROM Products
WHERE Stock_Quantity = 0;

-- 10. Find pending or cancelled orders.
SELECT *
FROM Orders
WHERE Order_Status IN ('Pending', 'Cancelled');


-- 11. Count customers in each state.

SELECT State, COUNT(*) AS Customer_Count
FROM Customers
GROUP BY State;

-- 12. Calculate total completed-order revenue.
SELECT SUM(Total_Amount) AS Total_Revenue
FROM Orders
WHERE Order_Status = 'Completed';

-- 13. Find total quantity sold for each product.
SELECT Product_ID, SUM(Quantity) AS Total_Quantity
FROM Orders
WHERE Order_Status = 'Completed'
GROUP BY Product_ID;

-- 14. Calculate average selling price for each category.
SELECT Category, AVG(Selling_Price) AS Average_Price
FROM Products
GROUP BY Category;

-- 15. Find payment modes used in more than 30 orders.
SELECT Payment_Mode, COUNT(*) AS Total_Orders
FROM Orders
GROUP BY Payment_Mode
HAVING COUNT(*) > 30
ORDER BY Total_Orders ASC;

-- 16. Find customer types with more than 50 customers.
SELECT Customer_Type, COUNT(*) AS Total_Customers
FROM Customers
GROUP BY Customer_Type
HAVING COUNT(*) > 50;

-- 17. Calculate monthly completed sales revenue.

SELECT
    DATE_FORMAT(Order_Date, '%Y-%m') AS Sales_Month,
    SUM(Total_Amount) AS Monthly_Revenue
FROM Orders
WHERE Order_Status = 'Completed'
GROUP BY DATE_FORMAT(Order_Date, '%Y-%m')
ORDER BY Sales_Month;

-- 18. Find categories with average selling price above ₹500.
SELECT Category, AVG(Selling_Price) AS Average_Price
FROM Products
GROUP BY Category
HAVING AVG(Selling_Price) > 500;

-- 19. Calculate total discounts by payment mode.
SELECT Payment_Mode, SUM(Discount) AS Total_Discount
FROM Orders
GROUP BY Payment_Mode;

-- 20. Count orders by status.
SELECT Order_Status, COUNT(*) AS Order_Count
FROM Orders
GROUP BY Order_Status;

-- 21. Display orders with customer names and product names.
SELECT
    o.Order_ID,
    c.Customer_Name,
    p.Product_Name,
    o.Quantity,
    o.Total_Amount
FROM Orders o
INNER JOIN Customers c
    ON o.Customer_ID = c.Customer_ID
INNER JOIN Products p
    ON o.Product_ID = p.Product_ID;
    
   --  22. Find customers who never placed an order.
SELECT c.Customer_ID, c.Customer_Name
FROM Customers c
LEFT JOIN Orders o
    ON c.Customer_ID = o.Customer_ID
WHERE o.Order_ID IS NULL;

 -- 23. Find products that have never been ordered.
 SELECT p.Product_ID, p.Product_Name
FROM Products p
LEFT JOIN Orders o
    ON p.Product_ID = o.Product_ID
WHERE o.Order_ID IS NULL;

-- 24. Classify products based on stock quantity.
SELECT
    Product_Name,
    Stock_Quantity,
    CASE
        WHEN Stock_Quantity = 0 THEN 'Out of Stock'
        WHEN Stock_Quantity < Reorder_Level THEN 'Low Stock'
        WHEN Stock_Quantity <= Reorder_Level * 2 THEN 'Reorder Watch'
        ELSE 'Healthy'
    END AS Stock_Status
FROM Products;

-- 25. Find the top 5 customers by revenue.
SELECT
    c.Customer_ID,
    c.Customer_Name,
    SUM(o.Total_Amount) AS Revenue
FROM Customers c
INNER JOIN Orders o
    ON c.Customer_ID = o.Customer_ID
WHERE o.Order_Status = 'Completed'
GROUP BY c.Customer_ID, c.Customer_Name
ORDER BY Revenue DESC
LIMIT 5;

-- 26. Rank products based on revenue.
WITH Product_Revenue AS
(
    SELECT p.Product_ID, p.Product_Name,
           SUM(o.Total_Amount) AS Revenue
    FROM Products p
    JOIN Orders o ON p.Product_ID = o.Product_ID
    WHERE o.Order_Status = 'Completed'
    GROUP BY p.Product_ID, p.Product_Name
)
SELECT *,
       RANK() OVER (ORDER BY Revenue DESC) AS Revenue_Rank
FROM Product_Revenue;

-- 27. Find the second-highest revenue-generating customer.

WITH Customer_Revenue AS
(
    SELECT c.Customer_ID, c.Customer_Name,
           SUM(o.Total_Amount) AS Revenue
    FROM Customers c
    JOIN Orders o ON c.Customer_ID = o.Customer_ID
    WHERE o.Order_Status = 'Completed'
    GROUP BY c.Customer_ID, c.Customer_Name
),
Ranked AS
(
    SELECT *,
           DENSE_RANK() OVER (ORDER BY Revenue DESC) AS Ranking
    FROM Customer_Revenue
)
SELECT *
FROM Ranked
WHERE Ranking = 2;

-- 28. Generate a monthly business KPI report.

SELECT
    DATE_FORMAT(Order_Date, '%Y-%m') AS Sales_Month,
    COUNT(*) AS Total_Orders,
    SUM(Total_Amount) AS Revenue,
    ROUND(AVG(Total_Amount), 2) AS Average_Order_Value,
    SUM(Discount) AS Total_Discount
FROM Orders
WHERE Order_Status = 'Completed'
GROUP BY DATE_FORMAT(Order_Date, '%Y-%m')
ORDER BY Sales_Month;

-- 29. Find customers with at least 2 completed orders.
SELECT
    c.Customer_ID,
    c.Customer_Name,
    COUNT(o.Order_ID) AS Total_Orders,
    AVG(o.Total_Amount) AS Average_Order_Value
FROM Customers c
JOIN Orders o ON c.Customer_ID = o.Customer_ID
WHERE o.Order_Status = 'Completed'
GROUP BY c.Customer_ID, c.Customer_Name
HAVING COUNT(o.Order_ID) >= 2;

-- 30. Segment customers based on spending.

WITH Customer_Spend AS
(
    SELECT
        c.Customer_ID,
        c.Customer_Name,
        COALESCE(
            SUM(CASE
                WHEN o.Order_Status = 'Completed'
                THEN o.Total_Amount
            END), 0
        ) AS Total_Spend
    FROM Customers c
    LEFT JOIN Orders o
        ON c.Customer_ID = o.Customer_ID
    GROUP BY c.Customer_ID, c.Customer_Name
)
SELECT *,
       CASE
           WHEN Total_Spend >= 50000 THEN 'High Value'
           WHEN Total_Spend >= 15000 THEN 'Medium Value'
           WHEN Total_Spend > 0 THEN 'Low Value'
           ELSE 'No Completed Purchase'
       END AS Customer_Segment
FROM Customer_Spend;

