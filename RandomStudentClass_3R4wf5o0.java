public class RandomStudentClass_3R4wf5o0 {
    // 学生信息属性
    private String name;
    private int age;
    private String studentId;
    private String major;
    private double gpa;

    // 构造函数
    public RandomStudentClass_3R4wf5o0(String name, int age, String studentId, String major, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.major = major;
        this.gpa = gpa;
    }

    // 无参构造函数
    public RandomStudentClass_3R4wf5o0() {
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

    // 其他方法
    public void study(String subject) {
        System.out.println(name + " is studying " + subject);
    }

    public void takeExam(String subject) {
        System.out.println(name + " is taking an exam in " + subject);
    }

    public boolean isHonorStudent() {
        return gpa >= 3.5;
    }

    public int getGraduationYear(int currentYear) {
        // 假设学制为4年
        return currentYear + 4;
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

    // 主方法用于测试
    public static void main(String[] args) {
        // 创建学生实例
        RandomStudentClass_3R4wf5o0 student1 = new RandomStudentClass_3R4wf5o0("Alice", 20, "S001", "Computer Science", 3.8);
        RandomStudentClass_3R4wf5o0 student2 = new RandomStudentClass_3R4wf5o0("Bob", 19, "S002", "Mathematics", 3.2);

        // 测试方法
        System.out.println(student1);
        System.out.println(student2);

        student1.study("Java Programming");
        student1.takeExam("Data Structures");
        System.out.println("Is " + student1.getName() + " an honor student? " + student1.isHonorStudent());

        System.out.println("Graduation year for " + student1.getName() + ": " + student1.getGraduationYear(2023));
    }
}