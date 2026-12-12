
------------------------------------ Using database ---------------------------------------------

USE projects

--------------------------------------------* Queries-1 *--------------------------------------------------
 -------------------------------------------               --------------------------------------------

-- Identify the **top 5 highest-income users** and display their occupation and city.

  select top 5 Full_Name,monthly_income,occupation,city
  from growth.Users
  order by Monthly_Income desc

--------------------------------------------* Queries-2 *--------------------------------------------------------
 -------------------------------------------               --------------------------------------------

--Calculate the **average monthly income** for each city and rank the cities from highest to lowest average income.

 select city,avg(monthly_income) as avg_income,
 rank() over(order by avg(monthly_income) desc) as cityrank
  from growth.Users
  group by city
  
--------------------------------------------* Queries-3 *--------------------------------------------------------
 -------------------------------------------               --------------------------------------------

-- Identify the **highest spending categories** based on the total transaction amount.

 select c.category_name,sum(T.amount) as total_spending
  from growth.Transactions t
   inner join growth.Categories c
    on t.Category_id = c.category_id
     group by Category_name
     order by total_spending desc
 
--------------------------------------------* Queries-4 *--------------------------------------------------------
 -------------------------------------------               --------------------------------------------

-- Analyze the **distribution of transaction types** (Income, Expense, Investment, Transfer) and calculate 
--    the total amount for each type.

  select Transaction_type,count(*) as total_transaction
  ,sum(amount) as total_amount
   from growth.Transactions
   group by transaction_type
   order by total_amount desc

--------------------------------------------* Queries-5 *--------------------------------------------------------
 -------------------------------------------               --------------------------------------------

-- Determine the **most frequently used payment method** and the total transaction amount processed through it.

 select payment_method,count(*) as total_trans ,sum(amount) as total_amount
  from growth.Transactions
  group by Payment_method
  order by total_trans desc

--------------------------------------------* Queries-6 *--------------------------------------------------------
 -------------------------------------------               --------------------------------------------

-- Identify users whose **monthly income is above the overall average income**.

 select u.full_name,monthly_income
  from growth.Users u
  where Monthly_Income > 
  (select avg(Monthly_Income)
   from growth.Users)

--------------------------------------------* Queries-7 *--------------------------------------------------------
 -------------------------------------------               --------------------------------------------

--Calculate the **total transaction amount for each user** and identify the top 5 spenders.

 select top 5
 u.full_name,sum(t.amount) as total_spendors
  from growth.Transactions t
  inner join growth.Users u
  on t.User_id = u.User_id
  group by Full_Name
  order by total_spendors desc

--------------------------------------------* Queries-8 *--------------------------------------------------------
 -------------------------------------------               --------------------------------------------

-- Analyze the **investment portfolio** by calculating the total amount invested in each investment type.

 select investment_type,sum(i.Amount_Invested) as total_amount
  from growth.Investments i
  group by Investment_type
  order by total_amount 

--------------------------------------------* Queries-9 *--------------------------------------------------------
 -------------------------------------------               --------------------------------------------

-- Determine the **distribution of investments based on risk level** (Low, Medium, High).

 select risk_level,count(*) as total_investment,sum(amount_invested) as total_amount
  from growth.Investments
  group by Risk_Level
  order by total_amount desc

--------------------------------------------* Queries-10 *--------------------------------------------------------
 -------------------------------------------               --------------------------------------------
--Identify users who have invested **more than the average investment amount**.

 select u.full_name,i.amount_invested
 from growth.Investments i
 inner join growth.users u
 on i.user_id = u.user_id
  where Amount_Invested >
  (select avg(amount_invested)
  from growth.Investments)

--------------------------------------------* Queries-11 *--------------------------------------------------------
 -------------------------------------------               --------------------------------------------

-- Calculate the **average loan amount and EMI** for each loan type.

 select loan_type,avg(Loan_amount) as avg_Loan,
  avg(Monthly_EMI) as avg_EMI
  from growth.Loans
  group by Loan_type

--------------------------------------------* Queries-12 *--------------------------------------------------------
 -------------------------------------------               --------------------------------------------

--Identify users with **active loans exceeding ₹500,000**.
   
 select u.full_name,loan_status,Loan_amount
 from growth.Loans l
 inner join growth.Users u
 on l.User_id = u.User_id
 where Loan_amount > 500000

--------------------------------------------* Queries-13 *--------------------------------------------------------
 -------------------------------------------               --------------------------------------------

--Measure the **progress of each saving goal** by calculating the percentage of the target amount already saved.

 select goal_name,target_amount,Saved_Amount,
 (saved_amount * 100)/ Target_Amount as progress_percent
 from growth.Saving_Goals 

--------------------------------------------* Queries-14 *--------------------------------------------------------
 -------------------------------------------               --------------------------------------------

-- ensure investment records are linked to valid users with referential integrity
 
 alter table growth.investments
 add constraint fk_investments_user
  foreign key (user_id)
  references growth.users(user_id)
  

--------------------------------------------* Queries-15 *--------------------------------------------------------
 -------------------------------------------               --------------------------------------------

--Analyze the **monthly transaction trend** to identify months with the highest financial activity.

 select MONTH(transaction_date) as monthly_transaction,
 count(*) as total_transactions,
 sum(t.amount) as total_amount
  from growth.Transactions t
  group by MONTH(transaction_date)
  order by total_amount desc
  
   
--------------------------------------------* Queries-16 *--------------------------------------------------------
 -------------------------------------------               --------------------------------------------

-- Generate a report showing each user's **transaction history along with the corresponding transaction category**.

 select u.full_name,category_name,transaction_date,transaction_type,amount,payment_method
  from growth.Transactions t
  inner join growth.Users u
  on t.User_id = u.user_id
  inner join growth.Categories c
  on t.Category_id = c.Category_id

--------------------------------------------* Queries-17 *--------------------------------------------------------
 -------------------------------------------               --------------------------------------------

-- Compare each user's **total investment amount** with their **total loan amount**.

select u.full_name,sum(i.amount_invested) as total_investment,
sum(l.loan_amount) as total_loan
 from growth.Investments i
 inner join growth.Users u
 on i.User_id = u.User_id
 inner join growth.Loans l
 on u.User_id = l.User_id
 group by Full_Name

--------------------------------------------* Queries-18 *--------------------------------------------------------
 -------------------------------------------               --------------------------------------------

-- Generate a **financial summary** for each user including total transactions, investments, savings goals, and loans.

 select u.full_name,t.total_transactions,i.total_invest,s.total_saving,
 l.total_loan
 from growth.Users u
 left join
 (select USER_ID,sum(amount) as total_transactions
  from growth.Transactions t
  group by user_id) t
  on t.User_id = u.User_id
left join
(select user_id,sum(amount_invested) as total_invest
 from growth.Investments
 group by User_id)i
 on i.User_id = u.User_id
left join
(select user_id,sum(Saved_Amount) as total_saving
 from growth.Saving_Goals
 group by user_id) s
 on s.User_id = u.User_id
left join
(select user_id,sum(loan_amount) as total_loan
 from growth.Loans 
 group by user_id) l
 on l.User_id = u.User_id

------------------------------------------* Queries-19 *--------------------------------------------------------
 -------------------------------------------               --------------------------------------------

-- Rank users based on their **monthly income** using a ranking function.

 select full_name,monthly_income,
 rank() over( order by monthly_income desc) as incomerank
 from growth.Users

--------------------------------------------* Queries-20 *--------------------------------------------------------
 -------------------------------------------               --------------------------------------------

-- Categorize users into **Low**, **Medium**, and **High Income** groups using a CASE expression.

 select full_name,monthly_income,
 case
  when monthly_income < 50000 then 'low_income'
  when monthly_income between 50000 and 100000 then 'medium_income'
  else 'high_income'
end as income_category
 from growth.Users
 
--------------------------------------------* Queries-21 *--------------------------------------------------------
 -------------------------------------------               --------------------------------------------

-- Find users who have **both investments and active loans**, indicating diversified financial commitments.

 select u.full_name,i.amount_invested,l.loan_status
  from growth.Users u
  inner join growth.Investments i
  on i.User_id = u.user_id
  inner join growth.Loans l
  on l.User_id = u.User_id
   where l.Loan_status ='active'
--------------------------------------------* Queries-22 *--------------------------------------------------------
 -------------------------------------------               --------------------------------------------

-- Analyze the relationship between **city-wise average income** and **average investment amount**.

 select city,avg(u.monthly_income) as avg_income,
  avg(i.total_amount) as avg_invest
   from growth.users u
left join 
(select user_id,
 sum(amount_invested) as total_amount
  from growth.Investments
  group by User_id) i
on i.User_id = u.User_id
 group by City

 
--------------------------------------------* Queries-23 *--------------------------------------------------------
 -------------------------------------------               --------------------------------------------

-- Identify users who have achieved **more than 30%** of their savings target.

 select u.full_name,goal_name,target_amount,saved_amount,
 (saved_amount * 100/ target_amount) as progress
 from growth.Saving_Goals s
 inner join growth.Users u
 on s.User_id = u.user_id
 where
 (saved_amount * 100/ target_amount) > 30

