public class Student {
    // 学生属性
    private String name;
    private int age;
    private String studentId;
    private String major;
    private double gpa;

    // 构造函数
    public Student(String name, int age, String studentId, String major, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.major = major;
        this.gpa = gpa;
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

    public void takeExam() {
        System.out.println(name + " is taking an exam");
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
        Student student1 = new Student("Alice Johnson", 20, "S001", "Computer Science", 3.8);
        Student student2 = new Student("Bob Smith", 19, "S002", "Mathematics", 3.2);

        System.out.println(student1);
        System.out.println("Is honor student: " + student1.isHonorStudent());
        student1.study("Java Programming");
        student1.takeExam();
        System.out.println("Graduation year: " + student1.getGraduationYear(2023));

        System.out.println();

        System.out.println(student2);
        System.out.println("Is honor student: " + student2.isHonorStudent());
        student2.study("Calculus");
        student2.takeExam();
        System.out.println("Graduation year: " + student2.getGraduationYear(2023));
    }
}