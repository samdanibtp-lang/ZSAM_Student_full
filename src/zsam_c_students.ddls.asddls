@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection view for Students'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
@ObjectModel.usageType:{
serviceQuality: #X,
sizeCategory: #S,
dataClass: #MIXED
}
define root view entity ZSAM_C_STUDENTS
  provider contract transactional_query
  as projection on ZSAM_I_STUDENTS as Student
{
          @EndUserText.label: 'Student Id'
  key     Id,
          @EndUserText.label: 'First Name'
          Firstname,
          @EndUserText.label: 'Last Name'
          Lastname,
          @EndUserText.label: 'Age'
          Age,
          @EndUserText.label: 'Course'
          Course,
          @EndUserText.label: 'Course Description'
          Courseduration,
          @EndUserText.label: 'Status'
          Status,
          @EndUserText.label: 'Gender'
          Gender,
          @EndUserText.label: 'Gender Description'
          Genderdesc,
          @EndUserText.label: 'Date of Burth'
          Dob,
          @EndUserText.label: 'Total Fee'
          @Semantics.amount.currencyCode: 'CurrencyCode'
          Fee,    
          @EndUserText.label: 'Currency'
          CurrencyCode,
          @EndUserText.label: 'Last Change at'
          Lastchangedat,
          @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZCL_SAM_CALCULATE'
          @EndUserText.label: 'Paid Amount'
          virtual PaidAmt : abap.int4,
          @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZCL_SAM_CALCULATE'
          @EndUserText.label: 'Pending Amount'
          virtual PendingAmt : abap.int4,
         @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZCL_SAM_CALCULATE'
         @EndUserText.label: 'Criticality'
          virtual Criticality : abap.int1,
          _AcadamicResult : redirected to composition child ZSAM_C_ACADAMIC_RESULT
}
