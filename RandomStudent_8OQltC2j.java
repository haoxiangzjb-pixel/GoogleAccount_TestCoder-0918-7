public class RandomStudent_8OQltC2j {
    // 私有成员变量
    private String name;
    private int age;
    private String studentId;
    private double gpa;
    
    // 构造函数
    public RandomStudent_8OQltC2j(String name, int age, String studentId, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.gpa = gpa;
    }
    
    // 默认构造函数
    public RandomStudent_8OQltC2j() {
        this.name = "";
        this.age = 0;
        this.studentId = "";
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
    
    public double getGpa() {
        return gpa;
    }
    
    // Setter方法
    public void setName(String name) {
        this.name = name;
    }
    
    public void setAge(int age) {
        if (age > 0) {  // 确保年龄为正数
            this.age = age;
        }
    }
    
    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }
    
    public void setGpa(double gpa) {
        if (gpa >= 0.0 && gpa <= 4.0) {  // GPA通常在0.0到4.0之间
            this.gpa = gpa;
        }
    }
    
    // 其他有用的方法
    public void displayInfo() {
        System.out.println("学生信息:");
        System.out.println("姓名: " + name);
        System.out.println("年龄: " + age);
        System.out.println("学号: " + studentId);
        System.out.println("GPA: " + gpa);
    }
    
    public boolean isExcellent() {
        return gpa >= 3.5;  // GPA大于等于3.5被认为是优秀
    }
    
    public int getGraduationYear(int currentYear) {
        // 假设学生在18岁时入学，学制为4年
        int入学年龄 = 18;
        int入学年份 = currentYear - this.age + 入学年龄;
        return 入学年份 + 4;
    }
    
    // 重写toString方法
    @Override
    public String toString() {
        return "RandomStudent_8OQltC2j{" +
                "name='" + name + '\'' +
                ", age=" + age +
                ", studentId='" + studentId + '\'' +
                ", gpa=" + gpa +
                '}';
    }
    
    // 重写equals方法
    @Override
    public boolean equals(Object obj) {
        if (this == obj) return true;
        if (obj == null || getClass() != obj.getClass()) return false;
        
        RandomStudent_8OQltC2j student = (RandomStudent_8OQltC2j) obj;
        
        return studentId.equals(student.studentId);
    }
    
    // 重写hashCode方法
    @Override
    public int hashCode() {
        return studentId.hashCode();
    }
    
    // 主方法用于测试
    public static void main(String[] args) {
        // 创建学生对象
        RandomStudent_8OQltC2j student1 = new RandomStudent_8OQltC2j("张三", 20, "2021001", 3.7);
        RandomStudent_8OQltC2j student2 = new RandomStudent_8OQltC2j();
        
        // 显示学生信息
        student1.displayInfo();
        System.out.println();
        
        // 测试getter和setter方法
        student2.setName("李四");
        student2.setAge(19);
        student2.setStudentId("2021002");
        student2.setGpa(3.2);
        
        System.out.println("学生2信息: " + student2.toString());
        System.out.println("学生1是否优秀: " + student1.isExcellent());
        System.out.println("学生2是否优秀: " + student2.isExcellent());
        
        // 测试毕业年份计算
        System.out.println("学生1预计毕业年份: " + student1.getGraduationYear(2023));
        System.out.println("学生2预计毕业年份: " + student2.getGraduationYear(2023));
    }
}