package com.mediateca.beans;

import java.io.Serializable;
import java.sql.Date;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.Objects;

public class PrestamoBean implements Serializable {

    private int idPrestamo;
    private int idUsuario;
    private int idMaterial;
    private Date fechaPrestamo;
    private Date fechaDevolucionEsperada;
    private Date fechaDevolucionReal;
    private String estado;
    private double moraTotal;
    private String nombreUsuario;
    private String tituloMaterial;
    private String tipoMaterial;

    public PrestamoBean() {
    }

    public PrestamoBean(int idPrestamo, int idUsuario, int idMaterial, Date fechaPrestamo, Date fechaDevolucionEsperada, Date fechaDevolucionReal, String estado, double moraTotal) {
        this.idPrestamo = idPrestamo;
        this.idUsuario = idUsuario;
        this.idMaterial = idMaterial;
        this.fechaPrestamo = fechaPrestamo;
        this.fechaDevolucionEsperada = fechaDevolucionEsperada;
        this.fechaDevolucionReal = fechaDevolucionReal;
        this.estado = estado;
        this.moraTotal = moraTotal;
    }

    public int getIdPrestamo() {
        return idPrestamo;
    }

    public void setIdPrestamo(int idPrestamo) {
        this.idPrestamo = idPrestamo;
    }

    public int getIdUsuario() {
        return idUsuario;
    }

    public void setIdUsuario(int idUsuario) {
        this.idUsuario = idUsuario;
    }

    public int getIdMaterial() {
        return idMaterial;
    }

    public void setIdMaterial(int idMaterial) {
        this.idMaterial = idMaterial;
    }

    public Date getFechaPrestamo() {
        return fechaPrestamo;
    }

    public void setFechaPrestamo(Date fechaPrestamo) {
        this.fechaPrestamo = fechaPrestamo;
    }

    public Date getFechaDevolucionEsperada() {
        return fechaDevolucionEsperada;
    }

    public void setFechaDevolucionEsperada(Date fechaDevolucionEsperada) {
        this.fechaDevolucionEsperada = fechaDevolucionEsperada;
    }

    public Date getFechaDevolucionReal() {
        return fechaDevolucionReal;
    }

    public void setFechaDevolucionReal(Date fechaDevolucionReal) {
        this.fechaDevolucionReal = fechaDevolucionReal;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    public double getMoraTotal() {
        return moraTotal;
    }

    public void setMoraTotal(double moraTotal) {
        this.moraTotal = moraTotal;
    }

    public String getNombreUsuario() {
        return nombreUsuario;
    }

    public void setNombreUsuario(String nombreUsuario) {
        this.nombreUsuario = nombreUsuario;
    }

    public String getTituloMaterial() {
        return tituloMaterial;
    }

    public void setTituloMaterial(String tituloMaterial) {
        this.tituloMaterial = tituloMaterial;
    }

    public String getTipoMaterial() {
        return tipoMaterial;
    }

    public void setTipoMaterial(String tipoMaterial) {
        this.tipoMaterial = tipoMaterial;
    }

    public long getDiasRetraso() {
        if (fechaDevolucionReal != null) {
            return 0;
        }
        LocalDate hoy = LocalDate.now();
        LocalDate esperada = fechaDevolucionEsperada.toLocalDate();
        if (hoy.isAfter(esperada)) {
            return ChronoUnit.DAYS.between(esperada, hoy);
        }
        return 0;
    }

    public boolean isVencido() {
        return "ACTIVO".equals(estado) && getDiasRetraso() > 0;
    }

    public double calcularMora(double moraPorDia) {
        return getDiasRetraso() * moraPorDia;
    }

    @Override
    public String toString() {
        return "PrestamoBean{id=" + idPrestamo + ", idUsuario=" + idUsuario + ", idMaterial=" + idMaterial + ", estado='" + estado + "'}";
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof PrestamoBean)) return false;
        PrestamoBean that = (PrestamoBean) o;
        return idPrestamo == that.idPrestamo;
    }

    @Override
    public int hashCode() {
        return Objects.hash(idPrestamo);
    }
}