CREATE OR REPLACE VIEW god_kvar AS
  WITH agr AS
  (SELECT YEAR(datPrimitkaNalog) AS god,
          QUARTER(datPrimitkaNalog) AS quarter,
          sifKvar,
          COUNT(*) AS br_naloga,
          AVG(OstvareniSatiRada) AS pros_sati,
          SUM(OstvareniSatiRada) AS sum_sati
   FROM nalog
   GROUP BY YEAR(datPrimitkaNalog), QUARTER(datPrimitkaNalog), sifKvar)
  SELECT a.*, k.nazivKvar, k.brojRadnika, k.satiKvar
  FROM kvar k JOIN agr a ON k.sifKvar = a.sifKvar
  ORDER BY 1, 2, 3;

SELECT * from god_kvar;
