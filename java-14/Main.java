import java.util.InputMismatchException;
import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);

        try {
            System.out.print("名前を入力してください: ");
            String name = sc.nextLine();

            System.out.print("年齢を入力してください: ");
            int age = sc.nextInt();

            User user = new User(name, age);
            user.introduce();
        } catch (InputMismatchException e) {
            System.out.println("エラー: 年齢は数値で入力してください");
        } catch (IllegalArgumentException e) {
            System.out.println("エラー: " + e.getMessage());
        }
    }
}