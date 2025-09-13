


abstract class AppValidator
{
  static String? validatorEmail(String? value)
  {
    if(value  == null || value.isEmpty)
    {
      return 'please Enter your User Name';
    }
    var UserNameRegex = RegExp(r'^[\w\.-]+@[\w\.-]+\.[\w]+$');

    if(!UserNameRegex.hasMatch(value??''))
    {
      return 'please Enter your User Name';
    }

    return null ;
  }


  static String? validatorPassword(String? value)
  {
    if (value == null || value.isEmpty)
    {
      return'please Enter your Password';
    }
    else if (value.length < 6 )
    {
      return 'Password must be at least 6 Characters';
    }
    return null ;
  }


  static String? validatorPasswordConfirm(String? value , String password )
  {
    if (value == null || value.isEmpty)
    {
      return'please Enter your Password';
    }
    else if (value != password)
    {
      return 'Passwods do Not Match ';
    }
    else
    {
      return null;
    }
  }

  static String? PhoneValidator(String? value)
  {
    var regex = RegExp(r'^[+]*[(]{0,1}[0-9]{1,4}[)]{0,1}[-\s\./0-9]*$');
    if(!regex.hasMatch(value??""))
    {
      return 'Please enter valid phone number';
    }
    return null;
  }


  static String? requiredValidator(String? value)
  {
    if(value == null || value.isEmpty)
    {
      return 'Please enter value';
    }
    return null;
  }
}