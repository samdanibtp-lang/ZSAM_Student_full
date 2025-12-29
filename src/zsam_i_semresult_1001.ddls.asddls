@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Semester Result Entity'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZSAM_I_SEMRESULT_1001
  as select from DDCDS_CUSTOMER_DOMAIN_VALUE_T( p_domain_name:'ZSAM_RAP_SEMRESULT_1001' )
{

  key domain_name,
  key value_position,
      @Semantics.language: true
  key language,
      value_low as Value,
      @Semantics.text: true
      text      as SemResultDesc

}
