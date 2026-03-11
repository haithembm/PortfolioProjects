--SELECT FirstName, LastName, Age,
    
--	case 
--		when Age= 26  Then 'Baby'
--		when Age > 30 Then 'Old'
--		else 'Young'
--	end as aging
	
--	FROM [SQLtutorial].[dbo].[EmployeeDemographics]
--	where Age is not null
--	order by Age





--SELECT  FirstName, LastName, JobTitle, Salary,

--		case
--			when Jobtitle = 'Salesman' then Salary + Salary * 0.1
--			when Jobtitle = 'Accoutant' then Salary + Salary * 0.05
--			when Jobtitle = 'HR' then Salary + Salary * 0.01
--			else Salary + Salary * 0.03
--		end as 'Salary After Raise'

    
--SELECT  *
	
--	FROM [SQLtutorial].[dbo].[EmployeeDemographics]
	
-- join    [SQLtutorial].[dbo].[EmployeeSalary]
--  on EmployeeDemographics.EmployeeID = EmployeeSalary.EmployeeID
--  group by JobTitle
--  having count(Jobtitle) > 1 

--where JobTitle = 'Salesman'


--with CTE_Employee as 
--(
--select FirstName,
--count (Gender) over (partition by Gender) as TotalGender,
--avg (Salary) over (partition by Gender) as AvgSalary
--	FROM [SQLtutorial].[dbo].[EmployeeDemographics] as demo
--	join [SQLtutorial].[dbo].[EmployeeSalary] as sal
--	on sal.EmployeeID= demo.EmployeeID
--	)

--	select FirstName from CTE_Employee



--drop table #temp_Employee2
--create table #temp_Employee2 (

--JobTitle varchar(50),
--AvgAge int,
--AvgSalary int
--)



--Insert into #temp_Employee2
--select JobTitle, count(JobTitle), Avg(Age)
--	FROM [SQLtutorial].[dbo].[EmployeeDemographics] as demo
--	join [SQLtutorial].[dbo].[EmployeeSalary] as sal
--	on sal.EmployeeID= demo.EmployeeID

--	group by JobTitle



--select * from #temp_Employee2

/*

Today's Topic: String Functions - TRIM, LTRIM, RTRIM, Replace, Substring, Upper, Lower

*/

--Drop Table EmployeeErrors;


CREATE TABLE EmployeeErrors (
EmployeeID varchar(50)
,FirstName varchar(50)
,LastName varchar(50)
)

Insert into EmployeeErrors Values 
('1005', 'HOlly', 'Flenderson - Fired')




Select *
FROM SQLtutorial..EmployeeDemographics

Select EmployeeID, LTRIM(employeeID) as IDLTRIM
FROM EmployeeErrors 

select  *
from SQLtutorial..EmployeeDemographics Dem
join EmployeeErrors Err
on Err.FirstName = Dem.FirstName


create procedure TEMP_EMPLOYEE
as
drop table if exists  #temp_Employee 
create table #temp_Employee  (
JobTitle varchar(50),
EmployeesPerJob int,
AvgAge int,
AvgSalary int
)



Insert into #temp_Employee
select JobTitle, count(JobTitle), Avg(Age), Avg(Salary)
	FROM [SQLtutorial].[dbo].[EmployeeDemographics] as demo
	join [SQLtutorial].[dbo].[EmployeeSalary] as sal
	on sal.EmployeeID= demo.EmployeeID

	group by JobTitle


	select * from #temp_Employee



	exec TEMP_EMPLOYEE


	alter procedure TEMP_EMPLOYEE


	select a.EmployeeID, avg_Salary
from (Select EmployeeID, Salary,  avg(Salary) over () as avg_Salary
FROM EmployeeSalary ) a


select * from EmployeeSalary
where EmployeeID in (

	select EmployeeID from EmployeeDemographics
	where Age > 30
	)


ALTER TABLE CovidVaccinations ADD new_date_column DATE;
ALTER TABLE CovidVaccinations drop column date ;
ALTER TABLE CovidDeaths ALTER COLUMN total_deaths float ;
ALTER TABLE CovidDeaths ALTER COLUMN total_cases float ;
ALTER TABLE CovidDeaths ALTER COLUMN population float ;
ALTER TABLE CovidDeaths ALTER COLUMN new_cases float ;


UPDATE CovidDeaths
set new_cases = NULL
WHERE new_cases= 0;


EXEC sp_rename 'CovidVaccinations.new_date_column', 'date', 'COLUMN';



	

SELECT DATA_TYPE, CHARACTER_MAXIMUM_LENGTH, NUMERIC_PRECISION, NUMERIC_SCALE
FROM INFORMATION_SCHEMA.COLUMNS

EXEC sp_help 'dbo.CovidDeaths'



	select top 100 *
	from CovidDeaths
	where continent is null
	group by location,population
	order by InfectionPercentage


	select  sum(new_cases) as total_cases, sum(new_deaths) as total_deaths , 
	sum(new_deaths) / sum(new_cases)*100 as DeathPercentage -- total_cases, total_deaths, (total_cases/total_deaths)*100 as DeathPercentage 
	from CovidDeaths
	where continent is not null
	--group by date --, total_cases, total_deaths 
	order by 1

UPDATE CovidVaccinations
set new_vaccinations = NULL
WHERE new_vaccinations= 0;

ALTER TABLE CovidVaccinations ALTER COLUMN new_vaccinations int;


	
	with PopvsVac (continent,location, date, new_vaccinations, RollingPeopleVaccinated) as 
	(
	select  
	dea.continent, dea.location, 
	dea.date, 
	dea.new_vaccinations, 
	sum(vac.new_vaccinations) over (partition by dea.location ORDER by dea.location, dea.date) as RollingPeopleVaccinated
	
	from CovidVaccinations dea
	join CovidVaccinations vac
	on dea.location = vac.location and dea.date = vac.date
	where dea.continent is not null and vac.location = 'Albania' and vac.new_vaccinations is not null
	)
	select * from PopvsVac



	--TEMP TABLE

	create table #PercentPopulationVaccinated 
	(
	continent nvarchar(255),
	location nvarchar(255),
	date datetime,
	new_vaccinations numeric,
	RollingPeopleVaccinated numeric
	)

	
	insert into #PercentPopulationVaccinated
	select  
	dea.continent, dea.location, 
	dea.date, 
	dea.new_vaccinations, 
	sum(vac.new_vaccinations) over (partition by dea.location ORDER by dea.location, dea.date) as RollingPeopleVaccinated
	
	from CovidVaccinations dea
	join CovidVaccinations vac
	on dea.location = vac.location and dea.date = vac.date
	where dea.continent is not null and vac.location = 'Albania' and vac.new_vaccinations is not null
	

	select *
	from #PercentPopulationVaccinated 

	-- CREATING VIEW 

	create view PercentPopulationVaccinated as
	select  
	dea.continent, dea.location, 
	dea.date, 
	dea.new_vaccinations, 
	sum(vac.new_vaccinations) over (partition by dea.location ORDER by dea.location, dea.date) as RollingPeopleVaccinated
	
	from CovidVaccinations dea
	join CovidVaccinations vac
	on dea.location = vac.location and dea.date = vac.date
	where dea.continent is not null and vac.location = 'Albania' and vac.new_vaccinations is not null
	

