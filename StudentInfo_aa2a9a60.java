public class StudentInfo_aa2a9a60 {
    // 私有属性
    private String name;
    private int age;
    private String studentId;
    private String major;
    private double gpa;

    // 构造函数
    public StudentInfo_aa2a9a60(String name, int age, String studentId, String major, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.major = major;
        this.gpa = gpa;
    }

    // 默认构造函数
    public StudentInfo_aa2a9a60() {
        this.name = "";
        this.age = 0;
        this.studentId = "";
        this.major = "";
        this.gpa = 0.0;
    }

    // Getter方法
    public String getName() {
        return name;
    }

    public int getAge() {
        return age;
    }

    public String getStudentId() {
        return studentId;
    }

    public String getMajor() {
        return major;
    }

    public double getGpa() {
        return gpa;
    }

    // Setter方法
    public void setName(String name) {
        this.name = name;
    }

    public void setAge(int age) {
        if (age > 0) {
            this.age = age;
        }
    }

    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }

    public void setMajor(String major) {
        this.major = major;
    }

    public void setGpa(double gpa) {
        if (gpa >= 0.0 && gpa <= 4.0) {
            this.gpa = gpa;
        }
    }

    // 业务方法
    public void study(String subject) {
        System.out.println(name + " is studying " + subject);
    }

    public void takeExam(String subject) {
        System.out.println(name + " is taking exam for " + subject);
    }

    public boolean isHonorStudent() {
        return gpa >= 3.5;
    }

    public int getStudyYear() {
        // 假设年龄减去5年作为学习年数（例如，18岁表示大学一年级）
        return Math.max(0, age - 5);
    }

    @Override
    public String toString() {
        return "Student{" +
                "name='" + name + '\'' +
                ", age=" + age +
                ", studentId='" + studentId + '\'' +
                ", major='" + major + '\'' +
                ", gpa=" + gpa +
                '}';
    }

    // 测试方法
    public static void main(String[] args) {
        StudentInfo_aa2a9a60 student1 = new StudentInfo_aa2a9a60("Alice Johnson", 20, "S001", "Computer Science", 3.8);
        StudentInfo_aa2a9a60 student2 = new StudentInfo_aa2a9a60("Bob Smith", 19, "S002", "Mathematics", 3.2);

        System.out.println(student1);
        System.out.println(student2);

        student1.study("Java Programming");
        student1.takeExam("Data Structures");
        System.out.println("Is " + student1.getName() + " an honor student? " + student1.isHonorStudent());

        System.out.println(student2.getName() + " has been studying for " + student2.getStudyYear() + " years.");
        student2.setGpa(3.6); // 提高GPA
        System.out.println("After improvement, is " + student2.getName() + " an honor student? " + student2.isHonorStudent());
    }
}