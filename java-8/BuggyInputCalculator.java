import java.util.Scanner;

public class BuggyInputCalculator {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);

        System.out.print("1つ目の整数を入力してください: ");
        int x = sc.nextInt();

        System.out.print("2つ目の整数を入力してください: ");
        int y = sc.nextInt();

        int result = subtract(x, y);
        // 本来は x - y の値を計算したい
        System.out.println("差分の結果: " + result);
        // ここで期待値と違う値が出力される...
    }

    private static int subtract(int a, int b) {
        return a - b;
    }
}