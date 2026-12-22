import java.util.ArrayList;
import java.util.List;

public class Main {
    public static void main(String[] args) {
        List<Student> students = new ArrayList<>();

        Student alice = new Student("Alice", 90);
        Student bob = new Student("Bob", 85);
        Student carol = new Student("Carol", 70);

        students.add(alice);
        students.add(bob);
        students.add(carol);

        List<String> topStudentNames = students.stream()
                .filter(s -> s.getScore() >= 80)
                .map(s -> s.getName().toUpperCase())
                .toList();

        System.out.println(topStudentNames);
    }
}