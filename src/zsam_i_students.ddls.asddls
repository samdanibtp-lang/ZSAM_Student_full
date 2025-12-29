@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Student Interface Root view'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
@ObjectModel.usageType:{
serviceQuality: #X,
sizeCategory: #S,
dataClass: #MIXED
}
define root view entity ZSAM_I_STUDENTS
  as select from zsam_t_student
  association[0..1] to ZSAM_I_GENDER_STU  as _gender on $projection.Gender = _gender.Value
  association[0..1] to I_Currency   as _Currency on $projection.CurrencyCode  = _Currency.Currency
  composition[0..*] of ZSAM_I_ACADAMIC_RESULT as _AcadamicResult
{
  key id             as Id,
      firstname      as Firstname,
      lastname       as Lastname,
      age            as Age,
      course         as Course,
      courseduration as Courseduration,
      status         as Status,
      gender         as Gender,
      genderdesc     as Genderdesc,
      dob            as Dob,
      @Semantics.amount.currencyCode: 'CurrencyCode'
      total_fee      as Fee,
      currency_code  as CurrencyCode,
      lastchangedat  as Lastchangedat,
      _gender,
      _AcadamicResult,
      _Currency

}
