@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Acamadic Results'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZSAM_I_ACADAMIC_RESULT
  as select from zsam_t_academics
  association to parent ZSAM_I_STUDENTS as _Student on $projection.Id = _Student.Id
  association to ZSAM_I_COURSE_1001     as _Course  on $projection.Course = _Course.Value
  association to ZSAM_I_COURSE_1001     as _Sem     on $projection.Sem = _Sem.Value
  association to ZSAM_I_COURSE_1001     as _SemRes  on $projection.Semresult = _SemRes.Value
{
  key id             as Id,
  key course         as Course,
  key sem            as Sem,
  key semresult      as Semresult,
      course_desc    as Course_Description,
      sem_desc       as Sem_Description,
      semresult_desc as SemRes_Description,
      _Student
}
