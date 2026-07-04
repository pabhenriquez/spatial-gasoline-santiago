/*******************************************************************************
						DOCUMENTO DE TRABAJO BENCINA 93
								OCEC - UDP
								OCTUBRE 2023
*******************************************************************************/

clear all
set more off


* Set the working directory to the folder containing this repository
* cd "path/to/this/repository"

use "BASE_REGRESIONES_PAPER_G93.dta"

/*GEN VAR*/
gen aux=1 if fecha_recol==23132
cap drop nbenc1
bys comuna:egen nbenc1= total(aux)
gen dens_benc= nbenc1/poblacion22 *100000
cap drop soriente
gen soriente=0
foreach x of numlist 13132 13114 13115 13123{
replace soriente=1 if id_comuna==`x'
}

foreach x in b_aut_cen_n b_aut_cen_s b_recoleta b_sanpablo b_greciamatta b_jmcsandiego b_vmconchaytoro b_irarrazaval b_bilbao b_colon b_vespucio_n b_departamental b_jjpmapocho b_alessandri b_independencia d_avenida{
replace `x'=0 if `x'!=1
}

cap drop todopago
gen todopago=(pago_efectivo==1|cheque==1|tarjetas_bancarias==1|tarjetas_grandes_tiendas==1)


/*CONTIGUITY MATRIX*/
forvalues x= 1000 (100) 2000 { 
qui spmatrix create idistance W`x' if fecha_recol==23132,vtruncate(1000/`x') normalize(none) replace
*spmatrix export W`x' using "E:\My Drive\BENCINAS-OCEC\Econometria\W\W`x'",replace
qui spmatrix create idistance W`x'_row if fecha_recol==23132,vtruncate(1000/`x') normalize(row) replace
*spmatrix export W`x' using "E:\My Drive\BENCINAS-OCEC\Econometria\W\W`x'_row",replace
}

*****************************
*Table 2: Number of gas stations and gas station rate for every 100,000 inhabitants..
*****************************
table comuna, stat(mean nbenc) stat (mean dens_benc)

*****************************
*Table 3: Results of the econometric model of price reaction function.
*****************************
forvalues x= 1200 (100) 1800  {
qui spxtregress precio i.week,fe dvarlag(W`x'_row)
 est store r_`x'
 }
 
 
esttab r_*, se(%10.3f) b(%10.3f) stats (N r2_p)

 /*****************************************************************************
Table 5: Econometric results of price-level determinants in the 93-octane gasoline market in Greater Santiago. 
 *****************************************************************************/

 sum precio gran_marca autoservicio todopago tienda farmacia mantencion horas_24 dist_maipu densidad22 nbenc sector_oriente5 d_avenida

 /*****************************************************************************
Table 6: Econometric results of price-level determinants in the 93-octane gasoline market in Greater Santiago. 
 *****************************************************************************/

xtreg precio gran_marca todopago tienda farmacia mantencion horas_24 dist_maipu densidad22 nbenc sector_oriente5 d_avenida i.week,re robust
est store REG1
esttab REG*, se(%10.3f) b(%10.3f) keep(gran_marca todopago tienda farmacia mantencion horas_24 dist_maipu densidad22 nbenc sector_oriente5 d_avenida) stats (N r2_p)



