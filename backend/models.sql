-- CREATE TABLE IF NOT EXISTS students (
--     id INTEGER PRIMARY KEY AUTOINCREMENT,
--     name TEXT,
--     skills TEXT,
--     education TEXT,
--     interests TEXT,
--     created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
-- );

-- CREATE TABLE IF NOT EXISTS careers (
--     id INTEGER PRIMARY KEY AUTOINCREMENT,
--     title TEXT,
--     required_skills TEXT,
--     demand_score INT,
--     avg_salary INT
-- );

-- CREATE TABLE IF NOT EXISTS recommendations (
--     id INTEGER PRIMARY KEY AUTOINCREMENT,
--     student_id INT,
--     career_id INT,
--     match_score FLOAT,
--     suggested_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
--     FOREIGN KEY(student_id) REFERENCES students(id),
--     FOREIGN KEY(career_id) REFERENCES careers(id)
-- );

-- -- Insert static careers
 
-- INSERT INTO careers (title, required_skills, demand_score, avg_salary) VALUES
-- ('Software Engineer', 'Python,Java,C++,Git', 92, 90000),
-- ('Data Analyst', 'SQL,Excel,Tableau,Statistics', 88, 70000),
-- ('Machine Learning Engineer', 'Python,TensorFlow,Scikit-learn,Data Science', 94, 100000),
-- ('DevOps Engineer', 'AWS,Docker,Kubernetes,Linux', 90, 95000),
-- ('Frontend Developer', 'HTML,CSS,JavaScript,React', 85, 65000),
-- ('Backend Developer', 'Node.js,Python,SQL,REST APIs', 87, 80000),
-- ('Cloud Architect', 'AWS,Azure,Cloud Security,Infrastructure', 93, 110000),
-- ('Network Engineer', 'Cisco,Networking,TCP/IP,Firewall', 82, 75000),
-- ('Database Administrator', 'SQL,MySQL,Oracle,Database Management', 80, 72000),
-- ('Product Manager', 'Agile,Scrum,Stakeholder Management,UX', 89, 95000),
-- ('UI/UX Designer', 'Figma,Adobe XD,Prototyping,User Research', 84, 68000),
-- ('Full Stack Developer', 'JavaScript,Python,React,Node.js,SQL', 91, 85000),
-- ('Mobile App Developer', 'Swift,Kotlin,Flutter,React Native', 86, 78000),
-- ('Blockchain Developer', 'Solidity,Smart Contracts,Ethereum,Cryptocurrency', 88, 105000),
-- ('Game Developer', 'Unity,C#,Unreal Engine,3D Modeling', 83, 70000),
-- ('Embedded Systems Engineer', 'C,C++,Microcontrollers,RTOS', 81, 82000),
-- ('Site Reliability Engineer', 'Linux,Python,Monitoring,CI/CD', 90, 98000),
-- ('Data Engineer', 'Python,SQL,Hadoop,Spark', 92, 90000),
-- ('Business Intelligence Analyst', 'Power BI,Tableau,SQL,Data Visualization', 85, 74000),
-- ('Systems Analyst', 'Requirements Analysis,SQL,ERP Systems,Documentation', 80, 68000),
-- ('Technical Writer', 'Documentation,Markdown,Technical Communication', 75, 60000),
-- ('IT Project Manager', 'PMP,Agile,Project Management,Stakeholder Engagement', 87, 92000),
-- ('Cloud Security Engineer', 'AWS,Security,Cryptography,Compliance', 91, 100000),
-- ('Penetration Tester', 'Ethical Hacking,Kali Linux,Security Testing', 89, 85000),
-- ('AR/VR Developer', 'Unity,ARCore,ARKit,3D Modeling', 82, 78000),
-- ('IoT Developer', 'Python,C,Embedded Systems,MQTT', 84, 80000),
-- ('Robotics Engineer', 'ROS,Python,C++,Sensors', 88, 95000),
-- ('Big Data Engineer', 'Hadoop,Spark,Scala,Big Data', 90, 97000),
-- ('Solutions Architect', 'AWS,Azure,TOGAF,System Design', 93, 110000),
-- ('Quality Assurance Engineer', 'Selenium,Testing,Automation,Python', 80, 65000),
-- ('CRM Developer', 'Salesforce,Apex,CRM,Integration', 83, 82000),
-- ('ERP Consultant', 'SAP,Oracle ERP,Business Processes', 85, 90000),
-- ('Technical Support Engineer', 'Troubleshooting,Networking,Customer Support', 78, 60000),
-- ('Data Visualization Specialist', 'D3.js,Tableau,Power BI,Data Analysis', 84, 72000),
-- ('AI Research Scientist', 'Python,Deep Learning,Research,Mathematics', 95, 115000),
-- ('Network Security Engineer', 'Firewalls,IDS/IPS,Networking,Security', 87, 88000),
-- ('E-commerce Developer', 'Shopify,Magento,JavaScript,APIs', 81, 70000),
-- ('Geospatial Analyst', 'GIS,ArcGIS,Python,Remote Sensing', 80, 68000),
-- ('Bioinformatics Specialist', 'Python,R,Bioinformatics,Genomics', 86, 85000),
-- ('Digital Marketing Analyst', 'SEO,Google Analytics,Marketing,Data Analysis', 82, 65000),
-- ('Cloud Consultant', 'AWS,Azure,Cloud Migration,Consulting', 89, 95000),
-- ('SRE Manager', 'Leadership,Site Reliability,DevOps,Monitoring', 92, 105000),
-- ('API Developer', 'REST,GraphQL,Node.js,Python', 85, 78000),
-- ('Test Automation Engineer', 'Selenium,Python,Java,Test Automation', 83, 72000),
-- ('Computer Vision Engineer', 'OpenCV,Python,Deep Learning,TensorFlow', 94, 98000),
-- ('Natural Language Processing Engineer', 'NLP,Python,Transformers,TensorFlow', 93, 100000),
-- ('Technical Program Manager', 'Program Management,Agile,Technical Leadership', 90, 102000),
-- ('IT Auditor', 'CISA,Auditing,IT Governance,Compliance', 80, 75000),
-- ('Firmware Engineer', 'C,Embedded Systems,RTOS,Firmware', 82, 80000),
-- ('Quantitative Analyst', 'Python,R,Statistics,Financial Modeling', 88, 95000);



-- Create students table
CREATE TABLE IF NOT EXISTS students (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT,
    skills TEXT,
    education TEXT,
    interests TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Add experience column to students table
ALTER TABLE students ADD COLUMN experience INTEGER DEFAULT 0;

-- Create careers table
CREATE TABLE IF NOT EXISTS careers (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT,
    required_skills TEXT,
    demand_score INT,
    avg_salary INT
);

-- Create recommendations table
CREATE TABLE IF NOT EXISTS recommendations (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    student_id INT,
    career_id INT,
    match_score FLOAT,
    suggested_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY(student_id) REFERENCES students(id),
    FOREIGN KEY(career_id) REFERENCES careers(id)
);

-- Insert static careers
INSERT INTO careers (title, required_skills, demand_score, avg_salary) VALUES
('Software Engineer', 'Python,Java,C++,Git', 92, 90000),
('Data Analyst', 'SQL,Excel,Tableau,Statistics', 88, 70000),
('Machine Learning Engineer', 'Python,TensorFlow,Scikit-learn,Data Science', 94, 100000),
('DevOps Engineer', 'AWS,Docker,Kubernetes,Linux', 90, 95000),
('Frontend Developer', 'HTML,CSS,JavaScript,React', 85, 65000),
('Backend Developer', 'Node.js,Python,SQL,REST APIs', 87, 80000),
('Cloud Architect', 'AWS,Azure,Cloud Security,Infrastructure', 93, 110000),
('Network Engineer', 'Cisco,Networking,TCP/IP,Firewall', 82, 75000),
('Database Administrator', 'SQL,MySQL,Oracle,Database Management', 80, 72000),
('Product Manager', 'Agile,Scrum,Stakeholder Management,UX', 89, 95000),
('UI/UX Designer', 'Figma,Adobe XD,Prototyping,User Research', 84, 68000),
('Full Stack Developer', 'JavaScript,Python,React,Node.js,SQL', 91, 85000),
('Mobile App Developer', 'Swift,Kotlin,Flutter,React Native', 86, 78000),
('Blockchain Developer', 'Solidity,Smart Contracts,Ethereum,Cryptocurrency', 88, 105000),
('Game Developer', 'Unity,C#,Unreal Engine,3D Modeling', 83, 70000),
('Embedded Systems Engineer', 'C,C++,Microcontrollers,RTOS', 81, 82000),
('Site Reliability Engineer', 'Linux,Python,Monitoring,CI/CD', 90, 98000),
('Data Engineer', 'Python,SQL,Hadoop,Spark', 92, 90000),
('Business Intelligence Analyst', 'Power BI,Tableau,SQL,Data Visualization', 85, 74000),
('Systems Analyst', 'Requirements Analysis,SQL,ERP Systems,Documentation', 80, 68000),
('Technical Writer', 'Documentation,Markdown,Technical Communication', 75, 60000),
('IT Project Manager', 'PMP,Agile,Project Management,Stakeholder Engagement', 87, 92000),
('Cloud Security Engineer', 'AWS,Security,Cryptography,Compliance', 91, 100000),
('Penetration Tester', 'Ethical Hacking,Kali Linux,Security Testing', 89, 85000),
('AR/VR Developer', 'Unity,ARCore,ARKit,3D Modeling', 82, 78000),
('IoT Developer', 'Python,C,Embedded Systems,MQTT', 84, 80000),
('Robotics Engineer', 'ROS,Python,C++,Sensors', 88, 95000),
('Big Data Engineer', 'Hadoop,Spark,Scala,Big Data', 90, 97000),
('Solutions Architect', 'AWS,Azure,TOGAF,System Design', 93, 110000),
('Quality Assurance Engineer', 'Selenium,Testing,Automation,Python', 80, 65000),
('CRM Developer', 'Salesforce,Apex,CRM,Integration', 83, 82000),
('ERP Consultant', 'SAP,Oracle ERP,Business Processes', 85, 90000),
('Technical Support Engineer', 'Troubleshooting,Networking,Customer Support', 78, 60000),
('Data Visualization Specialist', 'D3.js,Tableau,Power BI,Data Analysis', 84, 72000),
('AI Research Scientist', 'Python,Deep Learning,Research,Mathematics', 95, 115000),
('Network Security Engineer', 'Firewalls,IDS/IPS,Networking,Security', 87, 88000),
('E-commerce Developer', 'Shopify,Magento,JavaScript,APIs', 81, 70000),
('Geospatial Analyst', 'GIS,ArcGIS,Python,Remote Sensing', 80, 68000),
('Bioinformatics Specialist', 'Python,R,Bioinformatics,Genomics', 86, 85000),
('Digital Marketing Analyst', 'SEO,Google Analytics,Marketing,Data Analysis', 82, 65000),
('Cloud Consultant', 'AWS,Azure,Cloud Migration,Consulting', 89, 95000),
('SRE Manager', 'Leadership,Site Reliability,DevOps,Monitoring', 92, 105000),
('API Developer', 'REST,GraphQL,Node.js,Python', 85, 78000),
('Test Automation Engineer', 'Selenium,Python,Java,Test Automation', 83, 72000),
('Computer Vision Engineer', 'OpenCV,Python,Deep Learning,TensorFlow', 94, 98000),
('Natural Language Processing Engineer', 'NLP,Python,Transformers,TensorFlow', 93, 100000),
('Technical Program Manager', 'Program Management,Agile,Technical Leadership', 90, 102000),
('IT Auditor', 'CISA,Auditing,IT Governance,Compliance', 80, 75000),
('Firmware Engineer', 'C,Embedded Systems,RTOS,Firmware', 82, 80000),
('Quantitative Analyst', 'Python,R,Statistics,Financial Modeling', 88, 95000);