const int N = 2;
void matrixmul(int A[N][N], int B[N][N], int AB[N][N]){
    #pragma HLS ARRAY_RESHAPE variable=A dim=2 type=complete
    #pragma HLS ARRAY_RESHAPE variable=A dim=1 type=complete
    row: for(int i=0; i<N; ++i){
        col: for(int j=0; j<N; ++j){
            #pragma HLS PIPELINE II=1
            int ABij = 0;
            product: for(int k=0; k<N; ++k){
                ABij += A[i][k]*B[k][j];
            }
            AB[i][j] = ABij;
        }
    }
}