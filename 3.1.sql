--Dan

--Q1
alter table orders
add foreign key (userid) references userbase(userid);

alter table orders
add foreign key (productcode) references productlist(productcode);

alter table reviews
add foreign key (userid) references userbase(userid);

alter table reviews
add foreign key (productcode) references productlist(productcode);

alter table userlibrary
add foreign key (userid) references userbase(userid);

alter table userlibrary
add foreign key (productcode) references productlist(productcode);

--Q2
select (firstname || ' ' || lastname) as full_name,
        username
from userbase
where birthday < '1/1/2008';

--Q3
select data_length as character_limit,
    round(avg(length(username))) as average_username_length
from userbase,
    user_tab_columns
where table_name = 'USERBASE' and column_name = 'USERNAME'
group by data_length;

--Q4
select question
from securityquestion
where question like 'What is%' or question like 'What was%';

--Q5
select productcode,
        min(rating) as lowest_rating,
        count(review) as amount_of_reviews
from reviews
group by productcode
order by productcode desc;

--Q6
select productcode,
        count(userid)
from wishlist
where position = 1
group by productcode;

--Q7
select userid,
        sum(price)
from orders
group by userid;

--Q8
select purchasedate,
        sum(price)
from orders
group by purchasedate
order by sum(price) desc;

--Q9
select productcode,
        sum(hoursplayed)
from userlibrary
group by productcode
order by sum(hoursplayed) desc
fetch first 5 rows only;

--Q10
create or replace view view_user_infraction_count as
select userid,
        count(infractionid) as infraction_count
from infractions
group by userid
order by count(infractionid) desc;

--Q11
select userid,
    rulenum,
    count(rulenum) as times_broken
from infractions
group by userid, rulenum
order by userid asc;

--Q12
select rulenum,
        penalty,
        count(penalty) as times_assigned
from infractions
group by rulenum, penalty
order by rulenum asc;

--Q13
select min(dateupdated - datesubmitted) as min_turn_around,
        max(dateupdated - datesubmitted) as max_turn_around,
        avg(dateupdated - datesubmitted) as avg_turn_around
from usersupport
where status = 'CLOSED';

--Q14
select email,
        issue,
        count(issue) as times_submitted
from usersupport
where status = 'NEW'
group by datesubmitted, email, issue
order by count(issue);

--Q15
select firstname,
        lastname,
        password
from userbase
where password like '%' || firstname || '%' or password like '%' || lastname || '%';

--Q16
select publisher,
        avg(price)
from productlist
group by publisher
order by publisher asc;

--Q17
create or replace view view_discounted_products as
select productname,
        (price - (price * .2)) as discounted_price,
        releasedate
from productlist
where releasedate < '1/1/2021'; 

--Q18
select genre,
        min(price),
        max(price)
from productlist
group by genre;

--Q19
create or replace view view_chat_2_10_26_and_2_17_26 as
select *
from chatlog
where datesent between sysdate and (sysdate - 7);

--Q20
select userid,
        dateassigned,
        penalty
from infractions
where penalty is not null and dateassigned > '1/17/2026';