abstract class ProfilingRepository {
  Future <dynamic> UserTraining (String userid , List<Map<String,dynamic>> trainingData);
  Future <dynamic> Workexperience (String userid, List<Map<String,dynamic>> workexperienceData);
  Future <dynamic> UserConstraints (String userid , List<Map<String,dynamic>> userconstraintData);
  Future <dynamic> EducationLevel (String userid , List<Map<String,dynamic>> EducationData);

}