@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'cds view for employee'
@Metadata.ignorePropagatedAnnotations: true
define view entity zi_comp_emp as select from zdbcomp_emp
  association to parent zi_comp_dep as _Department
    on $projection.DeptId = _Department.DeptId

{
    key emp_id as EmpId,
    first_name as FirstName,
    last_name as LastName,
    dept_id as DeptId,
    _Department
}
