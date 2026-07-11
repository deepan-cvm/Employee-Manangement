@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'projection view'
 
 @UI.headerInfo: {
  typeName: 'Department',
  typeNamePlural: 'Departments',
  title: { value: 'Deptname' }
 }

define root view entity zc_comp_dept as projection on zi_comp_dep
{  
   @UI.lineItem: [{ position: 10 }]  
    key DeptId,
    @UI.lineItem: [{ position: 20 }]
    DeptName,
    @UI.lineItem: [{ position: 30 }]
    Location,
    @UI.facet: [
  {
    id: 'Employees',
    label: 'Employees',
    type: #LINEITEM_REFERENCE,
    targetElement: '_Employee',
    position: 10
  }
]   
   
    _Employee : redirected to composition child  zc_comp_emp
}                                
















































































































































































































