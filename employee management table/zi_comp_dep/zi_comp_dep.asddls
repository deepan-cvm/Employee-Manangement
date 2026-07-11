@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'cds view for the department'
@Metadata.ignorePropagatedAnnotations: true
define root view entity zi_comp_dep as select from zdbcomp_dept
 composition [0..*] of zi_comp_emp as _Employee
{
    key dept_id as DeptId,
    dept_name as DeptName,
    location as Location,
    _Employee
    
}   
