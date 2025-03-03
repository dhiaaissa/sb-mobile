abstract class ProfilingRepository {

  /// put methods
  Future <dynamic> UserTraining (String userid , Map<String,dynamic> trainingData);
  Future <dynamic> Workexperience (String userid, Map<String,dynamic> workexperienceData);
  Future <dynamic> UserConstraints (String userid , Map<String,dynamic> userconstraintData);
  Future <dynamic> EducationLevel (String userid , Map<String,dynamic> EducationData);


  /// get methods
  Future <dynamic> GetEducationLevel (String userid);
  Future <dynamic> GetUserTraining (String userid );
  Future <dynamic> GetWorkexperience (String userid);
  Future <dynamic> GetUserConstraints (String userid);


}