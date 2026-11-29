
1.-

select Season, DoctorName as DOCTOR, cast (AVG(ViewerRating) as decimal (4,2)) as VIEWER_RATING,cast ( AVG(CriticRating) as decimal (4,2)) as CRITIC_RATING
from EPISODE, DOCTOR, RATING
where DOCTOR.DoctorId=EPISODE.DoctorId
and EPISODE.EpisodeId=RATING.EpisodeId
group by season, doctorname
having AVG(CriticRating) >= AVG(ViewerRating)

2.-

select DoctorName as DOCTOR, DATEDIFF(DAY, BirthDate, GETDATE())/365 as AGE, COUNT(EpisodeID) as NUM_EPISODES, DATEDIFF(YEAR, FirstEpisodeDate, LastEpisodeDate) as YEARS_WORKING
from DOCTOR, EPISODE
where EPISODE.DoctorId=DOCTOR.DoctorId
group by DoctorName, BirthDate, FirstEpisodeDate, LastEpisodeDate
having COUNT(EpisodeID) >= 30
and DATEDIFF(DAY, BirthDate, GETDATE())/365 >= 25

3.-

select WriterName as WRITER, Title as TITLE, NameAward as NAME_AWARD, Notes as NOTES
from WRITER, EPISODE, AWARD
where EPISODE.EpisodeId=AWARD.EpisodeId
and EPISODE.WriterId=WRITER.WriterId
and Notes is not null

4.-

