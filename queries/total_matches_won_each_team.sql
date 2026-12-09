select winner,count(winner) as total_wins from matches
where winner is not null 
group by winner order by total_wins;