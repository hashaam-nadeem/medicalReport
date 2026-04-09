class API {
  static const String API_URL = "https://hospitalms.tk/";
  //"http://192.168.18.32"
  //"http://3.135.23.7";

  static const String Image_Path =
      "https://mzadalzubarah.com/uploads/document/normal/";
  /*------------------------------------------------------------
                 API:sendOtp
                 TYPE: post  -------------------------------------------------------------*/
  static const sendOtp = "api/user/register";

  /*------------------------------------------------------------
                 API:verifyOtp
                 TYPE: post  -------------------------------------------------------------*/
  static const verifyOtp = "api/user/email-verification";
  /*------------------------------------------------------------
                 API:login
                 TYPE: post  -------------------------------------------------------------*/
  static const login = "api/user/login";

  /*------------------------------------------------------------
                 API:userProfile
                 TYPE: post  -------------------------------------------------------------*/
  static const userProfile = "api/user/profile";

  /*------------------------------------------------------------
                 API:forgotPassword
                 TYPE: post  -------------------------------------------------------------*/
  static const forgotPassword = "api/user/forgot-password";

  /*------------------------------------------------------------
                 API:forgotVerify
                 TYPE: post  -------------------------------------------------------------*/
  static const forgotVerify = "api/user/password-verify-otp";

  /*------------------------------------------------------------
                 API:department
                 TYPE: post  -------------------------------------------------------------*/
  static const department = "api/departments";

  /*------------------------------------------------------------
                 API:doctors
                 TYPE: post  -------------------------------------------------------------*/
  static const doctors = "api/doctors";

  /*------------------------------------------------------------
                 API:doctorTimeSlot
                 TYPE: post  -------------------------------------------------------------*/
  static const doctorTimeSlot = "api/doctor-time-slots";
  /*------------------------------------------------------------
                 API:userAppointment
                 TYPE: post  -------------------------------------------------------------*/
  static const userAppointment = "api/user/appointment";

  /*------------------------------------------------------------
                 API:appointmentList
                 TYPE: post  -------------------------------------------------------------*/
  static const appointmentList = "api/user/appointment-list";

  /*------------------------------------------------------------
                 API:prescriptionList
                 TYPE: post  -------------------------------------------------------------*/
  static const prescriptionList = "api/user/prescription-list";

    /*------------------------------------------------------------
                 API:prescriptionList
                 TYPE: post  -------------------------------------------------------------*/
  static const getInvestigation = "api/get-investigation";
  
    /*------------------------------------------------------------
                 API:prescriptionList
                 TYPE: post  -------------------------------------------------------------*/
  static const storeInvestigation = "api/store-investigation";

    /*------------------------------------------------------------
                 API:prescriptionList
                 TYPE: post  -------------------------------------------------------------*/
  static const listInvestigation = "api/list-investigation";
     /*------------------------------------------------------------
                 API:prescriptionList
                 TYPE: post  -------------------------------------------------------------*/
  static const searchDoctor = "api/doctors-search";



}
