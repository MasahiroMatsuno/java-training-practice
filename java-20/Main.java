import java.util.ArrayList;
import java.util.List;

public class Main {
    public static void main(String[] args) {
        List<Animal> animals = new ArrayList<>();

        Dog dog = new Dog();
        Cat cat = new Cat();
        Bird bird = new Bird();

        animals.add(dog);
        animals.add(cat);
        animals.add(bird);

        for (Animal a : animals) {
            a.makeSound();
        }
    }
}