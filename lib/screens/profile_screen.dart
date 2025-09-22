import 'package:axnol_digital_solutons/bloc/profile/profile_bloc.dart';
import 'package:axnol_digital_solutons/models/user_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isEditing = false;

  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _genderController = TextEditingController();
  final _dateOfBirthController = TextEditingController();
  final _nationalityController = TextEditingController();
  final _passportNumberController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<ProfileBloc>().add(GetProfileEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        backgroundColor: const Color(0xFF6A1B9A),
        actions: [
          IconButton(
            icon: Icon(_isEditing ? Icons.save : Icons.edit),
            onPressed: _toggleEdit,
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF81C784), Color(0xFF6A1B9A)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: BlocListener<ProfileBloc, ProfileState>(
          listener: (context, state) {
            if (state is ProfileUpdated) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
              setState(() {
                _isEditing = false;
              });
            } else if (state is ProfileError) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.error)),
              );
            }
          },
          child: BlocBuilder<ProfileBloc, ProfileState>(
            builder: (context, state) {
              if (state is ProfileLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is ProfileLoaded) {
                if (!_isEditing) {
                  _populateControllers(state.user);
                }
                return _buildProfileView(state.user);
              } else if (state is ProfileError) {
                return Center(
                  child: Text(
                    state.error,
                    style: const TextStyle(color: Colors.white),
                  ),
                );
              }
              return const Center(
                child: Text(
                  'No profile data',
                  style: TextStyle(color: Colors.white),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildProfileView(User user) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 50,
            backgroundColor: Colors.white,
            child: Icon(Icons.person, size: 50, color: Color(0xFF6A1B9A)),
          ),
          const SizedBox(height: 20),
          _buildProfileField('First Name', user.firstName ?? '', _firstNameController),
          _buildProfileField('Last Name', user.lastName ?? '', _lastNameController),
          _buildProfileField('Phone', user.phoneNumber ?? '', _phoneController),
          _buildProfileField('Email', user.email ?? '', _emailController),
          _buildProfileField('Gender', user.gender ?? '', _genderController),
          _buildProfileField('Date of Birth', user.dateOfBirth ?? '', _dateOfBirthController),
          _buildProfileField('Nationality', user.nationality ?? '', _nationalityController),
          _buildProfileField('Passport Number', user.passportNumber ?? '', _passportNumberController),
        ],
      ),
    );
  }

  Widget _buildProfileField(String label, String value, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField(
        controller: controller,
        enabled: _isEditing,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white),
          filled: true,
          fillColor: Colors.white.withOpacity(0.2),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: const BorderSide(color: Colors.white),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25),
            borderSide: BorderSide.none,
          ),
        ),
        style: const TextStyle(color: Colors.white),
      ),
    );
  }

  void _populateControllers(User user) {
    _firstNameController.text = user.firstName ?? '';
    _lastNameController.text = user.lastName ?? '';
    _phoneController.text = user.phoneNumber ?? '';
    _emailController.text = user.email ?? '';
    _genderController.text = user.gender ?? '';
    _dateOfBirthController.text = user.dateOfBirth ?? '';
    _nationalityController.text = user.nationality ?? '';
    _passportNumberController.text = user.passportNumber ?? '';
  }

  void _toggleEdit() {
    if (_isEditing) {
      _updateProfile();
    } else {
      setState(() {
        _isEditing = true;
      });
    }
  }

  void _updateProfile() {
    final profileData = {
      'first_name': _firstNameController.text,
      'last_name': _lastNameController.text,
      'phone': _phoneController.text,
      'email': _emailController.text,
      'gender': _genderController.text,
      'date_of_birth': _dateOfBirthController.text,
      'nationality': _nationalityController.text,
      'passport_number': _passportNumberController.text,
    };
    context.read<ProfileBloc>().add(UpdateProfileEvent(profileData));
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _genderController.dispose();
    _dateOfBirthController.dispose();
    _nationalityController.dispose();
    _passportNumberController.dispose();
    super.dispose();
  }
}
