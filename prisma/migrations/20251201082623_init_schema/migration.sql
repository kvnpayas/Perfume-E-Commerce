BEGIN TRY

BEGIN TRAN;

-- CreateTable
CREATE TABLE [dbo].[Perfume] (
    [id] INT NOT NULL IDENTITY(1,1),
    [name] NVARCHAR(1000) NOT NULL,
    [brandId] INT NOT NULL,
    [category] NVARCHAR(1000) NOT NULL,
    [description] NVARCHAR(1000),
    [imageUrl] NVARCHAR(1000),
    [createdAt] DATETIME2 NOT NULL CONSTRAINT [Perfume_createdAt_df] DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT [Perfume_pkey] PRIMARY KEY CLUSTERED ([id])
);

-- CreateTable
CREATE TABLE [dbo].[PerfumeSize] (
    [id] INT NOT NULL IDENTITY(1,1),
    [perfumeId] INT NOT NULL,
    [sizeMl] FLOAT(53) NOT NULL,
    [price] FLOAT(53) NOT NULL,
    [stockBottles] INT NOT NULL,
    [allocatedForDecant] INT NOT NULL,
    [isDecantable] BIT NOT NULL CONSTRAINT [PerfumeSize_isDecantable_df] DEFAULT 0,
    CONSTRAINT [PerfumeSize_pkey] PRIMARY KEY CLUSTERED ([id])
);

-- CreateTable
CREATE TABLE [dbo].[PerfumeDecantStock] (
    [id] INT NOT NULL IDENTITY(1,1),
    [perfumeSizeId] INT NOT NULL,
    [totalMl] FLOAT(53) NOT NULL,
    [remainingMl] FLOAT(53) NOT NULL,
    CONSTRAINT [PerfumeDecantStock_pkey] PRIMARY KEY CLUSTERED ([id]),
    CONSTRAINT [PerfumeDecantStock_perfumeSizeId_key] UNIQUE NONCLUSTERED ([perfumeSizeId])
);

-- CreateTable
CREATE TABLE [dbo].[DecantSize] (
    [id] INT NOT NULL IDENTITY(1,1),
    [sizeMl] FLOAT(53) NOT NULL,
    [description] NVARCHAR(1000),
    CONSTRAINT [DecantSize_pkey] PRIMARY KEY CLUSTERED ([id])
);

-- CreateTable
CREATE TABLE [dbo].[PerfumeDecant] (
    [id] INT NOT NULL IDENTITY(1,1),
    [perfumeDecantStockId] INT NOT NULL,
    [decantSizeId] INT NOT NULL,
    [price] FLOAT(53) NOT NULL,
    CONSTRAINT [PerfumeDecant_pkey] PRIMARY KEY CLUSTERED ([id])
);

-- CreateTable
CREATE TABLE [dbo].[InventoryLedger] (
    [id] INT NOT NULL IDENTITY(1,1),
    [perfumeSizeId] INT NOT NULL,
    [transactionType] NVARCHAR(1000) NOT NULL,
    [quantity] FLOAT(53) NOT NULL,
    [direction] NVARCHAR(1000) NOT NULL,
    [reference] NVARCHAR(1000),
    [createdAt] DATETIME2 NOT NULL CONSTRAINT [InventoryLedger_createdAt_df] DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT [InventoryLedger_pkey] PRIMARY KEY CLUSTERED ([id])
);

-- CreateTable
CREATE TABLE [dbo].[Brand] (
    [id] INT NOT NULL IDENTITY(1,1),
    [name] NVARCHAR(1000) NOT NULL,
    [country] NVARCHAR(1000),
    [description] NVARCHAR(1000),
    CONSTRAINT [Brand_pkey] PRIMARY KEY CLUSTERED ([id])
);

-- CreateTable
CREATE TABLE [dbo].[ScentNote] (
    [id] INT NOT NULL IDENTITY(1,1),
    [name] NVARCHAR(1000) NOT NULL,
    [type] NVARCHAR(1000) NOT NULL,
    CONSTRAINT [ScentNote_pkey] PRIMARY KEY CLUSTERED ([id])
);

-- CreateTable
CREATE TABLE [dbo].[PerfumeScentNote] (
    [perfumeId] INT NOT NULL,
    [scentNoteId] INT NOT NULL,
    CONSTRAINT [PerfumeScentNote_pkey] PRIMARY KEY CLUSTERED ([perfumeId],[scentNoteId])
);

-- CreateTable
CREATE TABLE [dbo].[InspiredLink] (
    [perfumeId] INT NOT NULL,
    [originalPerfumeId] INT NOT NULL,
    CONSTRAINT [InspiredLink_pkey] PRIMARY KEY CLUSTERED ([perfumeId],[originalPerfumeId])
);

-- CreateTable
CREATE TABLE [dbo].[User] (
    [id] INT NOT NULL IDENTITY(1,1),
    [name] NVARCHAR(1000) NOT NULL,
    [email] NVARCHAR(1000) NOT NULL,
    [password] NVARCHAR(1000) NOT NULL,
    [role] NVARCHAR(1000) NOT NULL,
    [createdAt] DATETIME2 NOT NULL CONSTRAINT [User_createdAt_df] DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT [User_pkey] PRIMARY KEY CLUSTERED ([id]),
    CONSTRAINT [User_email_key] UNIQUE NONCLUSTERED ([email])
);

-- CreateTable
CREATE TABLE [dbo].[Review] (
    [id] INT NOT NULL IDENTITY(1,1),
    [userId] INT NOT NULL,
    [perfumeId] INT NOT NULL,
    [rating] INT NOT NULL,
    [comment] NVARCHAR(1000),
    [createdAt] DATETIME2 NOT NULL CONSTRAINT [Review_createdAt_df] DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT [Review_pkey] PRIMARY KEY CLUSTERED ([id])
);

-- CreateTable
CREATE TABLE [dbo].[Order] (
    [id] INT NOT NULL IDENTITY(1,1),
    [userId] INT NOT NULL,
    [status] NVARCHAR(1000) NOT NULL,
    [totalPrice] FLOAT(53) NOT NULL,
    [createdAt] DATETIME2 NOT NULL CONSTRAINT [Order_createdAt_df] DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT [Order_pkey] PRIMARY KEY CLUSTERED ([id])
);

-- CreateTable
CREATE TABLE [dbo].[OrderItem] (
    [id] INT NOT NULL IDENTITY(1,1),
    [orderId] INT NOT NULL,
    [perfumeSizeId] INT,
    [perfumeDecantId] INT,
    [quantity] INT NOT NULL,
    [price] FLOAT(53) NOT NULL,
    CONSTRAINT [OrderItem_pkey] PRIMARY KEY CLUSTERED ([id])
);

-- AddForeignKey
ALTER TABLE [dbo].[Perfume] ADD CONSTRAINT [Perfume_brandId_fkey] FOREIGN KEY ([brandId]) REFERENCES [dbo].[Brand]([id]) ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE [dbo].[PerfumeSize] ADD CONSTRAINT [PerfumeSize_perfumeId_fkey] FOREIGN KEY ([perfumeId]) REFERENCES [dbo].[Perfume]([id]) ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE [dbo].[PerfumeDecantStock] ADD CONSTRAINT [PerfumeDecantStock_perfumeSizeId_fkey] FOREIGN KEY ([perfumeSizeId]) REFERENCES [dbo].[PerfumeSize]([id]) ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE [dbo].[PerfumeDecant] ADD CONSTRAINT [PerfumeDecant_perfumeDecantStockId_fkey] FOREIGN KEY ([perfumeDecantStockId]) REFERENCES [dbo].[PerfumeDecantStock]([id]) ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE [dbo].[PerfumeDecant] ADD CONSTRAINT [PerfumeDecant_decantSizeId_fkey] FOREIGN KEY ([decantSizeId]) REFERENCES [dbo].[DecantSize]([id]) ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE [dbo].[InventoryLedger] ADD CONSTRAINT [InventoryLedger_perfumeSizeId_fkey] FOREIGN KEY ([perfumeSizeId]) REFERENCES [dbo].[PerfumeSize]([id]) ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE [dbo].[PerfumeScentNote] ADD CONSTRAINT [PerfumeScentNote_perfumeId_fkey] FOREIGN KEY ([perfumeId]) REFERENCES [dbo].[Perfume]([id]) ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE [dbo].[PerfumeScentNote] ADD CONSTRAINT [PerfumeScentNote_scentNoteId_fkey] FOREIGN KEY ([scentNoteId]) REFERENCES [dbo].[ScentNote]([id]) ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE [dbo].[InspiredLink] ADD CONSTRAINT [InspiredLink_perfumeId_fkey] FOREIGN KEY ([perfumeId]) REFERENCES [dbo].[Perfume]([id]) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[InspiredLink] ADD CONSTRAINT [InspiredLink_originalPerfumeId_fkey] FOREIGN KEY ([originalPerfumeId]) REFERENCES [dbo].[Perfume]([id]) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[Review] ADD CONSTRAINT [Review_userId_fkey] FOREIGN KEY ([userId]) REFERENCES [dbo].[User]([id]) ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE [dbo].[Review] ADD CONSTRAINT [Review_perfumeId_fkey] FOREIGN KEY ([perfumeId]) REFERENCES [dbo].[Perfume]([id]) ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE [dbo].[Order] ADD CONSTRAINT [Order_userId_fkey] FOREIGN KEY ([userId]) REFERENCES [dbo].[User]([id]) ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE [dbo].[OrderItem] ADD CONSTRAINT [OrderItem_orderId_fkey] FOREIGN KEY ([orderId]) REFERENCES [dbo].[Order]([id]) ON DELETE NO ACTION ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE [dbo].[OrderItem] ADD CONSTRAINT [OrderItem_perfumeSizeId_fkey] FOREIGN KEY ([perfumeSizeId]) REFERENCES [dbo].[PerfumeSize]([id]) ON DELETE NO ACTION ON UPDATE NO ACTION;

-- AddForeignKey
ALTER TABLE [dbo].[OrderItem] ADD CONSTRAINT [OrderItem_perfumeDecantId_fkey] FOREIGN KEY ([perfumeDecantId]) REFERENCES [dbo].[PerfumeDecant]([id]) ON DELETE NO ACTION ON UPDATE NO ACTION;

COMMIT TRAN;

END TRY
BEGIN CATCH

IF @@TRANCOUNT > 0
BEGIN
    ROLLBACK TRAN;
END;
THROW

END CATCH
