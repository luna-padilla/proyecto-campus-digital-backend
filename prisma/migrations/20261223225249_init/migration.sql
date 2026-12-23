-- CreateTable
CREATE TABLE "USER" (
    "sIdUsuario" UUID NOT NULL,
    "sNombre" TEXT NOT NULL,
    "sEmail" TEXT NOT NULL,
    "sPasswordHash" TEXT NOT NULL,
    "bEmailVerificado" BOOLEAN NOT NULL DEFAULT false,
    "dtFechaRegistro" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "USER_pkey" PRIMARY KEY ("sIdUsuario")
);

-- CreateTable
CREATE TABLE "CATEGORY" (
    "sIdCategoria" UUID NOT NULL,
    "sIdUsuario" UUID NOT NULL,
    "sNombre" TEXT NOT NULL,
    "sTipo" TEXT NOT NULL,

    CONSTRAINT "CATEGORY_pkey" PRIMARY KEY ("sIdCategoria")
);

-- CreateTable
CREATE TABLE "TRANSACTION" (
    "sIdMovimiento" UUID NOT NULL,
    "sIdUsuario" UUID NOT NULL,
    "sIdCategoria" UUID NOT NULL,
    "sTipo" TEXT NOT NULL,
    "decImporte" DECIMAL(12,2) NOT NULL,
    "sDescripcion" TEXT NOT NULL,
    "dtFecha" TIMESTAMPTZ(3) NOT NULL,

    CONSTRAINT "TRANSACTION_pkey" PRIMARY KEY ("sIdMovimiento")
);

-- CreateTable
CREATE TABLE "SESSION" (
    "sIdSesion" UUID NOT NULL,
    "sIdUsuario" UUID NOT NULL,
    "sTokenHash" TEXT NOT NULL,
    "dtFechaCreacion" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "dtFechaExpiracion" TIMESTAMPTZ(3) NOT NULL,
    "dtFechaRevocacion" TIMESTAMPTZ(3),

    CONSTRAINT "SESSION_pkey" PRIMARY KEY ("sIdSesion")
);

-- CreateTable
CREATE TABLE "AUTH_TOKEN" (
    "sIdToken" UUID NOT NULL,
    "sIdUsuario" UUID NOT NULL,
    "sTokenHash" TEXT NOT NULL,
    "sTipo" TEXT NOT NULL,
    "dtFechaExpiracion" TIMESTAMPTZ(3) NOT NULL,
    "dtFechaUtilizacion" TIMESTAMPTZ(3),

    CONSTRAINT "AUTH_TOKEN_pkey" PRIMARY KEY ("sIdToken")
);

-- CreateTable
CREATE TABLE "NOTIFICATION" (
    "sIdNotificacion" UUID NOT NULL,
    "sIdUsuario" UUID NOT NULL,
    "sTitulo" TEXT NOT NULL,
    "sMensaje" TEXT NOT NULL,
    "sTipo" TEXT NOT NULL,
    "bLeida" BOOLEAN NOT NULL DEFAULT false,
    "dtFechaCreacion" TIMESTAMPTZ(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "NOTIFICATION_pkey" PRIMARY KEY ("sIdNotificacion")
);

-- CreateIndex
CREATE UNIQUE INDEX "USER_sEmail_key" ON "USER"("sEmail");

-- CreateIndex
CREATE INDEX "TRANSACTION_sIdUsuario_idx" ON "TRANSACTION"("sIdUsuario");

-- CreateIndex
CREATE INDEX "TRANSACTION_sIdCategoria_idx" ON "TRANSACTION"("sIdCategoria");

-- CreateIndex
CREATE UNIQUE INDEX "SESSION_sTokenHash_key" ON "SESSION"("sTokenHash");

-- CreateIndex
CREATE INDEX "SESSION_sIdUsuario_idx" ON "SESSION"("sIdUsuario");

-- CreateIndex
CREATE UNIQUE INDEX "AUTH_TOKEN_sTokenHash_key" ON "AUTH_TOKEN"("sTokenHash");

-- CreateIndex
CREATE INDEX "AUTH_TOKEN_sIdUsuario_idx" ON "AUTH_TOKEN"("sIdUsuario");

-- CreateIndex
CREATE INDEX "NOTIFICATION_sIdUsuario_idx" ON "NOTIFICATION"("sIdUsuario");

-- AddForeignKey
ALTER TABLE "CATEGORY" ADD CONSTRAINT "CATEGORY_sIdUsuario_fkey" FOREIGN KEY ("sIdUsuario") REFERENCES "USER"("sIdUsuario") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "TRANSACTION" ADD CONSTRAINT "TRANSACTION_sIdUsuario_fkey" FOREIGN KEY ("sIdUsuario") REFERENCES "USER"("sIdUsuario") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "TRANSACTION" ADD CONSTRAINT "TRANSACTION_sIdCategoria_fkey" FOREIGN KEY ("sIdCategoria") REFERENCES "CATEGORY"("sIdCategoria") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "SESSION" ADD CONSTRAINT "SESSION_sIdUsuario_fkey" FOREIGN KEY ("sIdUsuario") REFERENCES "USER"("sIdUsuario") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "AUTH_TOKEN" ADD CONSTRAINT "AUTH_TOKEN_sIdUsuario_fkey" FOREIGN KEY ("sIdUsuario") REFERENCES "USER"("sIdUsuario") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "NOTIFICATION" ADD CONSTRAINT "NOTIFICATION_sIdUsuario_fkey" FOREIGN KEY ("sIdUsuario") REFERENCES "USER"("sIdUsuario") ON DELETE CASCADE ON UPDATE CASCADE;
