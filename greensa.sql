/*==============================================================*/
/* DBMS name:      MySQL 5.0                                    */
/* Created on:     6/10/2026 8:05:31 AM                         */
/*==============================================================*/


drop table if exists DETAIL_PAKET;

drop table if exists DOKUMEN_PENDUKUNG;

drop table if exists FASILITAS;

drop table if exists MELAKUKAN;

drop table if exists MEMILIKI;

drop table if exists PAKET;

drop table if exists PEMINJAMAN;

drop table if exists RUANGAN;

drop table if exists USER;

/*==============================================================*/
/* Table: DETAIL_PAKET                                          */
/*==============================================================*/
create table DETAIL_PAKET
(
   ID_DETAIL_PAKET      int not null,
   ID_FASILITAS         int,
   ID_PAKET             int,
   primary key (ID_DETAIL_PAKET)
);

/*==============================================================*/
/* Table: DOKUMEN_PENDUKUNG                                     */
/*==============================================================*/
create table DOKUMEN_PENDUKUNG
(
   NAMA_DOKUMEN         varchar(50),
   ID_DOKUMEN           int not null,
   ID_PEMINJAMAN        int not null,
   primary key (ID_DOKUMEN)
);

/*==============================================================*/
/* Table: FASILITAS                                             */
/*==============================================================*/
create table FASILITAS
(
   ID_FASILITAS         int not null,
   NAMA_FASILITAS       varchar(50),
   STOK_FASILITAS       varchar(50),
   primary key (ID_FASILITAS)
);

/*==============================================================*/
/* Table: MELAKUKAN                                             */
/*==============================================================*/
create table MELAKUKAN
(
   ID_USER              int not null,
   ID_PEMINJAMAN        int not null,
   primary key (ID_USER, ID_PEMINJAMAN)
);

/*==============================================================*/
/* Table: MEMILIKI                                              */
/*==============================================================*/
create table MEMILIKI
(
   ID_PEMINJAMAN        int not null,
   ID_FASILITAS         int not null,
   primary key (ID_PEMINJAMAN, ID_FASILITAS)
);

/*==============================================================*/
/* Table: PAKET                                                 */
/*==============================================================*/
create table PAKET
(
   ID_PAKET             int not null,
   ID_RUANG             int,
   NAMA_PAKET           varchar(50),
   HARGA_PAKET          int,
   primary key (ID_PAKET)
);

/*==============================================================*/
/* Table: PEMINJAMAN                                            */
/*==============================================================*/
create table PEMINJAMAN
(
   ID_PEMINJAMAN        int not null,
   ID_RUANG             int not null,
   TGL_PINJAM           datetime,
   JAM_MULAI            time,
   JAM_SELESAI          time,
   KEPERLUAN            varchar(50),
   JUMLAH_PESERTA       varchar(50),
   STATUS_APPROVAL      varchar(50),
   primary key (ID_PEMINJAMAN)
);

/*==============================================================*/
/* Table: RUANGAN                                               */
/*==============================================================*/
create table RUANGAN
(
   ID_RUANG             int not null,
   NAMA_RUANGAN         varchar(50),
   KAPASITAS            varchar(50),
   LOKASI_LANTRAI       varchar(50),
   DESKRIPSI            varchar(50),
   FOTO_RUANGAN         varchar(50),
   STATUS_TERSEDIA      varchar(50),
   primary key (ID_RUANG)
);

/*==============================================================*/
/* Table: USER                                                  */
/*==============================================================*/
create table USER
(
   ID_USER              int not null,
   USERNAME             varchar(50),
   PASSWORD             varchar(50),
   NAMA_LENGKAP         varchar(50),
   EMAIL                varchar(50),
   NO_TE_EPON           varchar(50),
   INSTANSI             varchar(50),
   ROLE                 varchar(50),
   IS_INTERNAL          bool,
   primary key (ID_USER)
);

alter table DETAIL_PAKET add constraint FK_RELATIONSHIP_6 foreign key (ID_PAKET)
      references PAKET (ID_PAKET) on delete restrict on update restrict;

alter table DETAIL_PAKET add constraint FK_RELATIONSHIP_7 foreign key (ID_FASILITAS)
      references FASILITAS (ID_FASILITAS) on delete restrict on update restrict;

alter table DOKUMEN_PENDUKUNG add constraint FK_MEMPUNYAI foreign key (ID_PEMINJAMAN)
      references PEMINJAMAN (ID_PEMINJAMAN) on delete restrict on update restrict;

alter table MELAKUKAN add constraint FK_MELAKUKAN foreign key (ID_USER)
      references USER (ID_USER) on delete restrict on update restrict;

alter table MELAKUKAN add constraint FK_MELAKUKAN2 foreign key (ID_PEMINJAMAN)
      references PEMINJAMAN (ID_PEMINJAMAN) on delete restrict on update restrict;

alter table MEMILIKI add constraint FK_MEMILIKI foreign key (ID_PEMINJAMAN)
      references PEMINJAMAN (ID_PEMINJAMAN) on delete restrict on update restrict;

alter table MEMILIKI add constraint FK_MEMILIKI2 foreign key (ID_FASILITAS)
      references FASILITAS (ID_FASILITAS) on delete restrict on update restrict;

alter table PAKET add constraint FK_RELATIONSHIP_5 foreign key (ID_RUANG)
      references RUANGAN (ID_RUANG) on delete restrict on update restrict;

alter table PEMINJAMAN add constraint FK_DIPINJAM foreign key (ID_RUANG)
      references RUANGAN (ID_RUANG) on delete restrict on update restrict;

