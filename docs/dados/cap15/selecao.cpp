#include <Rcpp.h>
using namespace Rcpp;

// [[Rcpp::export]]
IntegerVector indices_cpp(NumericVector x, double minimo, double maximo) {
    IntegerVector posicoes(x.size());
    int n = 0;
    for (int i = 0; i < x.size(); ++i) {
        if (R_finite(x[i]) && minimo <= x[i] && x[i] <= maximo) {
            posicoes[n] = i;
            ++n;
        }
    }
    return IntegerVector(posicoes.begin(), posicoes.begin() + n);
}
