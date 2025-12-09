-- CreateTable
CREATE TABLE "Perfume" (
    "id" SERIAL NOT NULL,
    "name" TEXT NOT NULL,
    "brandId" INTEGER NOT NULL,
    "category" TEXT NOT NULL,
    "description" TEXT,
    "imageUrl" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Perfume_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PerfumeSize" (
    "id" SERIAL NOT NULL,
    "perfumeId" INTEGER NOT NULL,
    "sizeMl" DOUBLE PRECISION NOT NULL,
    "price" DOUBLE PRECISION NOT NULL,
    "stockBottles" INTEGER NOT NULL,
    "allocatedForDecant" INTEGER NOT NULL,
    "isDecantable" BOOLEAN NOT NULL DEFAULT false,

    CONSTRAINT "PerfumeSize_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PerfumeDecantStock" (
    "id" SERIAL NOT NULL,
    "perfumeSizeId" INTEGER NOT NULL,
    "totalMl" DOUBLE PRECISION NOT NULL,
    "remainingMl" DOUBLE PRECISION NOT NULL,

    CONSTRAINT "PerfumeDecantStock_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "DecantSize" (
    "id" SERIAL NOT NULL,
    "sizeMl" DOUBLE PRECISION NOT NULL,
    "description" TEXT,

    CONSTRAINT "DecantSize_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PerfumeDecant" (
    "id" SERIAL NOT NULL,
    "perfumeDecantStockId" INTEGER NOT NULL,
    "decantSizeId" INTEGER NOT NULL,
    "price" DOUBLE PRECISION NOT NULL,

    CONSTRAINT "PerfumeDecant_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "InventoryLedger" (
    "id" SERIAL NOT NULL,
    "perfumeSizeId" INTEGER NOT NULL,
    "transactionType" TEXT NOT NULL,
    "quantity" DOUBLE PRECISION NOT NULL,
    "direction" TEXT NOT NULL,
    "reference" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "InventoryLedger_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Brand" (
    "id" SERIAL NOT NULL,
    "name" TEXT NOT NULL,
    "country" TEXT,
    "description" TEXT,

    CONSTRAINT "Brand_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "ScentNote" (
    "id" SERIAL NOT NULL,
    "name" TEXT NOT NULL,
    "type" TEXT NOT NULL,

    CONSTRAINT "ScentNote_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "PerfumeScentNote" (
    "perfumeId" INTEGER NOT NULL,
    "scentNoteId" INTEGER NOT NULL,

    CONSTRAINT "PerfumeScentNote_pkey" PRIMARY KEY ("perfumeId","scentNoteId")
);

-- CreateTable
CREATE TABLE "InspiredLink" (
    "perfumeId" INTEGER NOT NULL,
    "originalPerfumeId" INTEGER NOT NULL,

    CONSTRAINT "InspiredLink_pkey" PRIMARY KEY ("perfumeId","originalPerfumeId")
);

-- CreateTable
CREATE TABLE "User" (
    "id" SERIAL NOT NULL,
    "name" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    "password" TEXT NOT NULL,
    "role" TEXT NOT NULL DEFAULT 'customer',
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "User_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Review" (
    "id" SERIAL NOT NULL,
    "userId" INTEGER NOT NULL,
    "perfumeId" INTEGER NOT NULL,
    "rating" INTEGER NOT NULL,
    "comment" TEXT,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Review_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Order" (
    "id" SERIAL NOT NULL,
    "userId" INTEGER NOT NULL,
    "status" TEXT NOT NULL,
    "totalPrice" DOUBLE PRECISION NOT NULL,
    "createdAt" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "Order_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "OrderItem" (
    "id" SERIAL NOT NULL,
    "orderId" INTEGER NOT NULL,
    "perfumeSizeId" INTEGER,
    "perfumeDecantId" INTEGER,
    "quantity" INTEGER NOT NULL,
    "price" DOUBLE PRECISION NOT NULL,

    CONSTRAINT "OrderItem_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "PerfumeDecantStock_perfumeSizeId_key" ON "PerfumeDecantStock"("perfumeSizeId");

-- CreateIndex
CREATE UNIQUE INDEX "User_email_key" ON "User"("email");

-- AddForeignKey
ALTER TABLE "Perfume" ADD CONSTRAINT "Perfume_brandId_fkey" FOREIGN KEY ("brandId") REFERENCES "Brand"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PerfumeSize" ADD CONSTRAINT "PerfumeSize_perfumeId_fkey" FOREIGN KEY ("perfumeId") REFERENCES "Perfume"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PerfumeDecantStock" ADD CONSTRAINT "PerfumeDecantStock_perfumeSizeId_fkey" FOREIGN KEY ("perfumeSizeId") REFERENCES "PerfumeSize"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PerfumeDecant" ADD CONSTRAINT "PerfumeDecant_decantSizeId_fkey" FOREIGN KEY ("decantSizeId") REFERENCES "DecantSize"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PerfumeDecant" ADD CONSTRAINT "PerfumeDecant_perfumeDecantStockId_fkey" FOREIGN KEY ("perfumeDecantStockId") REFERENCES "PerfumeDecantStock"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "InventoryLedger" ADD CONSTRAINT "InventoryLedger_perfumeSizeId_fkey" FOREIGN KEY ("perfumeSizeId") REFERENCES "PerfumeSize"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PerfumeScentNote" ADD CONSTRAINT "PerfumeScentNote_perfumeId_fkey" FOREIGN KEY ("perfumeId") REFERENCES "Perfume"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "PerfumeScentNote" ADD CONSTRAINT "PerfumeScentNote_scentNoteId_fkey" FOREIGN KEY ("scentNoteId") REFERENCES "ScentNote"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "InspiredLink" ADD CONSTRAINT "InspiredLink_originalPerfumeId_fkey" FOREIGN KEY ("originalPerfumeId") REFERENCES "Perfume"("id") ON DELETE RESTRICT ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "InspiredLink" ADD CONSTRAINT "InspiredLink_perfumeId_fkey" FOREIGN KEY ("perfumeId") REFERENCES "Perfume"("id") ON DELETE RESTRICT ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "Review" ADD CONSTRAINT "Review_perfumeId_fkey" FOREIGN KEY ("perfumeId") REFERENCES "Perfume"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Review" ADD CONSTRAINT "Review_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Order" ADD CONSTRAINT "Order_userId_fkey" FOREIGN KEY ("userId") REFERENCES "User"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrderItem" ADD CONSTRAINT "OrderItem_orderId_fkey" FOREIGN KEY ("orderId") REFERENCES "Order"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "OrderItem" ADD CONSTRAINT "OrderItem_perfumeDecantId_fkey" FOREIGN KEY ("perfumeDecantId") REFERENCES "PerfumeDecant"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE "OrderItem" ADD CONSTRAINT "OrderItem_perfumeSizeId_fkey" FOREIGN KEY ("perfumeSizeId") REFERENCES "PerfumeSize"("id") ON DELETE NO ACTION ON UPDATE NO ACTION;
