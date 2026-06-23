import java.util.Arrays;
public class Decifrador {

    public static void decifrar(char[] mensagem, int deslocamento, int tam) {
        int i = 0;
        int tamAux = tam;
        while (tamAux != 0) {
            char ch = mensagem[i];
            ch = (char) (ch - deslocamento);

            if (ch < 'a') {
                mensagem[i] = (char) (ch + 26);
            } else {
                mensagem[i] = ch;
            }

            tamAux--;
            i++;
        }
    }

    public static int calcularDeslocamento(int matricula, int digitoVerificador) {
        return (matricula / (digitoVerificador + 1)) % 26;
    }

    public static void main(String[] args) {
        int matricula = 23102509;
        int digitoVerificador = 9;
        int tam = 49;
        char[] mensagem = {0x6b, 0x6f, 0x79, 0x67, 0x6a, 0x6c, 0x79, 0x77, 0x63, 0x6d, 0x75, 0x78, 0x79, 0x77, 0x75, 0x7a, 0x79, 0x6b, 0x6f, 0x75, 0x68, 0x78, 0x69, 0x70, 0x69, 0x77, 0x79, 0x6e, 0x79, 0x67, 0x6f, 0x67, 0x77, 0x66, 0x69, 0x77, 0x65, 0x6b, 0x6f, 0x79, 0x68, 0x6f, 0x68, 0x77, 0x75, 0x6a, 0x75, 0x6c, 0x75}; //Mensagem do exemplo

        int deslocamento = calcularDeslocamento(matricula, digitoVerificador);

        System.out.println("Deslocamento: " + deslocamento);

        decifrar(mensagem, deslocamento, tam);

        System.out.println("Mensagem decifrada: " + Arrays.toString(mensagem));
    }
}