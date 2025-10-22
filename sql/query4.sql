declare @y int = 2026;
with calendar as(
select cast(concat(@y,'-01-01') as date) as calendardate
union all 
select dateadd(day,1,calendardate) from calendar where calendardate < eomonth(concat(@y,'-12-01')) 
)
select 
	calendardate as date,
	datepart(dayofyear,calendardate) as DayOfYear,
	datepart(week,calendardate) as WeekOfYear,
	datepart(weekday,calendardate) as WeekDay,
	datepart(month,calendardate) as Month,
	datepart(day,calendardate) dateOfTheMonth
	from calendar
option(maxrecursion 366);

select eomonth(getdate())