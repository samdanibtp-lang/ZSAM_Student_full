@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Acamadic Results'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
@ObjectModel.usageType:{
serviceQuality: #X,
sizeCategory: #S,
dataClass: #MIXED
}
define view entity ZSAM_C_ACADAMIC_RESULT
  as projection on  ZSAM_I_ACADAMIC_RESULT
{
      @EndUserText.label: 'Student Id'
  key Id,
      @EndUserText.label: 'Course'
  key Course,
      @EndUserText.label: 'Semester'
  key Sem,
      @EndUserText.label: 'Semester Result'
  key Semresult,
      @EndUserText.label: 'Semester Description'
      Sem_Description,
      @EndUserText.label: 'Course Description'
      Course_Description,
      @EndUserText.label: 'Semester Description'
      SemRes_Description,
      _Student : redirected to parent ZSAM_C_STUDENTS

}
