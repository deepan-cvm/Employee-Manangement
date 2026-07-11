@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'projection view for the emp'

define view entity zc_comp_emp as projection on zi_comp_emp
{

    @UI.lineItem: [{ position: 10 }]  
    key EmpId,
     @UI.lineItem: [{ position: 10 }]  
    FirstName,
     @UI.lineItem: [{ position: 10 }]  
    LastName,
     @UI.lineItem: [{ position: 10 }]  
    DeptId,
    /* Associations */
    _Department : redirected to parent zc_comp_dept
}
