#include <iostream>
using namespace std;

const int N = 2;
void matrixmul(int A[N][N], int B[N][N], int AB[N][N]);

int main() {
    // Test input matrices
    int A[N][N] = { {1, 2},
                    {3, 4} };

    int B[N][N] = { {5, 6},
                    {7, 8} };

    int AB[N][N]; // Result matrix

    // Call the DUT (Device Under Test)
    matrixmul(A, B, AB);

    // Print input matrices
    cout << "Matrix A:" << endl;
    cout << "loading" << endl;
    for (int i = 0; i < N; i++) {
        for (int j = 0; j < N; j++) {
            cout << A[i][j] << " ";
        }
        cout << endl << flush;  // flushes the buffer immediately
    }


    cout << "\nMatrix B:" << endl;
    for (int i = 0; i < N; i++) {
        for (int j = 0; j < N; j++) cout << B[i][j] << " ";
        cout << endl;
    }

    // Print result
    cout << "\nMatrix AB = A * B:" << endl;
    for (int i = 0; i < N; i++) {
        for (int j = 0; j < N; j++) {
            cout << AB[i][j] << " ";
        }
        cout << endl;
    }

    // Verify result
    int expected[N][N] = { {19, 22},
                           {43, 50} };

    bool pass = true;
    for (int i = 0; i < N; i++) {
        for (int j = 0; j < N; j++) {
            if (AB[i][j] != expected[i][j]) {
                pass = false;
                cout << "Mismatch at (" << i << "," << j << "): "
                     << "Expected " << expected[i][j]
                     << " but got " << AB[i][j] << endl;
            }
        }
    }

    if (pass)
        cout << "\nTest PASSED" << endl;
    else
        cout << "\nTest FAILED" << endl;

    return 0;
}
