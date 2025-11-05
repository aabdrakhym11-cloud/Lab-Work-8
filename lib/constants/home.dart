import 'package:almas_lab6/translations/locale_keys.g.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  bool _hidePass = true;

  final _nameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passController = TextEditingController();
  final _confirmPassController = TextEditingController();

  final List<String> _countries = [LocaleKeys.kazakhstan.tr(), LocaleKeys.germany.tr(), LocaleKeys.usa.tr(), LocaleKeys.france.tr()];
  String? _selectedCountry;

  final _nameFocus = FocusNode();
  final _phoneFocus = FocusNode();
  final _passFocus = FocusNode();

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _passController.dispose();
    _confirmPassController.dispose();
    super.dispose();
  }

  void _fieldFocusChange(
      BuildContext context, FocusNode currentFocus, FocusNode nextFocus) {
    currentFocus.unfocus();
    FocusScope.of(context).requestFocus(nextFocus);
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      print('Form is Valid');
      print('Name: ${_nameController.text}');
      print('Phone: ${_phoneController.text}');
      print('E-mail: ${_emailController.text}');
      print('Country: $_selectedCountry');
    } else {
      print('Form is not valid! Please review and correct');
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text(LocaleKeys.regForm.tr()),
          centerTitle: true,
        ),
        body: Form(
          key: _formKey,
          child: ListView(
            padding: EdgeInsets.all(16.0),
            children: [
              TextFormField(
                controller: _nameController,
                focusNode: _nameFocus,
                autofocus: true,
                onFieldSubmitted: (_) {
                  _fieldFocusChange(context, _nameFocus, _phoneFocus);
                },
                decoration: InputDecoration(
                  labelText: LocaleKeys.fullName.tr(),
                  hintText: LocaleKeys.whatDoPeopleCallYou.tr(),
                  prefixIcon: Icon(Icons.person),
                  suffixIcon: Icon(Icons.delete_outline, color: Colors.red),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(20.0)),
                    borderSide: BorderSide(color: Colors.black, width: 2.0),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(20.0)),
                    borderSide: BorderSide(color: Colors.blue, width: 2.0),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return LocaleKeys.nameIsRequired.tr();
                  }
                  return null;
                },
              ),
              SizedBox(height: 10.0),
              TextFormField(
                controller: _phoneController,
                focusNode: _phoneFocus,
                decoration: InputDecoration(
                  labelText: LocaleKeys.phoneNumber.tr(),
                  hintText: LocaleKeys.whereWeCanreachYou.tr(),
                  helperText: LocaleKeys.phoeFormat.tr(),
                  prefixIcon: Icon(Icons.call),
                  suffixIcon: Icon(Icons.delete_outline, color: Colors.red),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(20.0)),
                    borderSide: BorderSide(color: Colors.black, width: 2.0),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(20.0)),
                    borderSide: BorderSide(color: Colors.blue),
                  ),
                ),
                keyboardType: TextInputType.phone,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                ],
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return LocaleKeys.phoneIsReq.tr();
                  }
                  if (value.length < 10) {
                    return LocaleKeys.enterValidPhoneNumber.tr();
                  }
                  return null;
                },
              ),
              SizedBox(height: 20.0),
              TextFormField(
                controller: _emailController,
                decoration: InputDecoration(
                  labelText: LocaleKeys.emailAddress.tr(),
                  hintText: LocaleKeys.enterYourMail.tr(),
                  icon: Icon(Icons.mail),
                  suffixIcon: Icon(Icons.pending),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return LocaleKeys.emailIsReq.tr();
                  }
                  if (!value.contains('@')) {
                    return LocaleKeys.enterValidMail.tr();
                  }
                  return null;
                },
              ),
              SizedBox(height: 20.0),
              DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  labelText: LocaleKeys.selectCountry.tr(),
                  prefixIcon: Icon(Icons.flag),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                items: _countries.map((country) {
                  return DropdownMenuItem(
                    value: country,
                    child: Text(country),
                  );
                }).toList(),
                value: _selectedCountry,
                onChanged: (value) {
                  setState(() {
                    _selectedCountry = value;
                  });
                },
                validator: (value) =>
                    value == null ? LocaleKeys.pleaseSelectACountry.tr() : null,
              ),
              SizedBox(height: 25.0),
              TextFormField(
                controller: _passController,
                focusNode: _passFocus,
                obscureText: _hidePass,
                maxLength: 8,
                decoration: InputDecoration(
                  labelText: LocaleKeys.password.tr(),
                  hintText: LocaleKeys.enterThePassword.tr(),
                  suffixIcon: IconButton(
                    icon: Icon(
                        _hidePass ? Icons.visibility : Icons.visibility_off),
                    onPressed: () {
                      setState(() {
                        _hidePass = !_hidePass;
                      });
                    },
                  ),
                  icon: Icon(Icons.security),
                ),
                validator: (value) {
                  if (value == null || value.length < 6) {
                    return LocaleKeys.passwordmustbe6symb.tr();
                  }
                  return null;
                },
              ),
              SizedBox(height: 10.0),
              TextFormField(
                controller: _confirmPassController,
                obscureText: _hidePass,
                maxLength: 8,
                decoration: InputDecoration(
                  labelText: LocaleKeys.confirmPassword.tr(),
                  hintText: LocaleKeys.confirmThePassword.tr(),
                  suffixIcon: IconButton(
                    icon: Icon(
                        _hidePass ? Icons.visibility : Icons.visibility_off),
                    onPressed: () {
                      setState(() {
                        _hidePass = !_hidePass;
                      });
                    },
                  ),
                  icon: Icon(Icons.pending),
                ),
                validator: (value) {
                  if (value != _passController.text) {
                    return LocaleKeys.passworddonotmatch.tr();
                  }
                  return null;
                },
              ),
              SizedBox(height: 20.0),
              ElevatedButton(
                onPressed: _submitForm,
                child: Text(LocaleKeys.submitForm.tr()),
              ),
              SizedBox( height: 20.0),

              Column(
                children: [
                     ElevatedButton(
                onPressed: () async{
                  await context.setLocale(Locale('kk'));
                },
                child: Text('kk'),
              ),   
              SizedBox( height: 20.0),
              ElevatedButton(
                onPressed:  () async{
                  await context.setLocale(Locale('ru'));
                },
                child: Text('ru'),

              ),

                
                SizedBox( height: 20.0),
              ElevatedButton(
                onPressed:  () async{
                  await context.setLocale(Locale('en'));
                },
                child: Text('en'),)],
              )
            ],
          ),
        ),
      ),
    );
  }
}
