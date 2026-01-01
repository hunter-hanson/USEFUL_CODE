CREATE DATABASE useful_code;	# Creates the database called useful_code which will be used to store all my useful code snippets
USE useful_code;	# Uses the useful_code database for this session

# Creates the language Table to store different programming languages like python, java, c++, and MySQL
CREATE TABLE language(
	language_id SERIAL,
    name VARCHAR(50),
    
    PRIMARY KEY(language_id)
);

# Creates the snippet_tags bridge table for the many to many relationsip between tags and snippets
CREATE TABLE snippet_tags(
	snippet_id BIGINT UNSIGNED,
    tag_id BIGINT UNSIGNED,
    
    PRIMARY KEY(snippet_id, tag_id),
    FOREIGN KEY(snippet_id) REFERENCES snippet(snippet_id),
    FOREIGN KEY(tag_id) REFERENCES tag(tag_id)
);

# Creates the snippet table to store all the codes snippets I want saved in my database
CREATE TABLE snippet(
	snippet_id SERIAL,
	title VARCHAR(100),
	description TEXT,
	code TEXT,
	language_id BIGINT UNSIGNED,
	created_at DATETIME,
	updated_at DATETIME,
    
    PRIMARY KEY(snippet_id),
    FOREIGN KEY snippet(language_id) REFERENCES language(language_id)
);

# Creates the tags table so I can easily find code snippets based on what they are taged with
CREATE TABLE tags(
	tag_id SERIAL,
    tag_name VARCHAR(50),
    
    PRIMARY KEY(tag_id)
);

