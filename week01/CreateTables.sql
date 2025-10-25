USE CosmeticShop;
GO

-- 1. Категории
CREATE TABLE Категории (
    КатегорияID INT IDENTITY(1,1) PRIMARY KEY,
    НазваниеКатегории NVARCHAR(100) NOT NULL UNIQUE
);
GO

-- 2. Бренды
CREATE TABLE Бренды (
    БрендID INT IDENTITY(1,1) PRIMARY KEY,
    НазваниеБренда NVARCHAR(100) NOT NULL,
    Страна NVARCHAR(50)
);
GO

-- 3. Поставщики
CREATE TABLE Поставщики (
    ПоставщикID INT IDENTITY(1,1) PRIMARY KEY,
    НазваниеКомпании NVARCHAR(150) NOT NULL,
    КонтактноеЛицо NVARCHAR(100),
    Телефон NVARCHAR(20),
    Email NVARCHAR(100)
);
GO

-- 4. Товары
CREATE TABLE Товары (
    ТоварID INT IDENTITY(1,1) PRIMARY KEY,
    НазваниеТовара NVARCHAR(200) NOT NULL,
    Описание NVARCHAR(MAX),
    Цена DECIMAL(10,2) NOT NULL CHECK (Цена > 0),
    НаСкладе INT NOT NULL DEFAULT 0 CHECK (НаСкладе >= 0),
    КатегорияID INT NOT NULL,
    БрендID INT NOT NULL,
    ПоставщикID INT NOT NULL,
    CONSTRAINT FK_Товары_Категории FOREIGN KEY (КатегорияID) REFERENCES Категории(КатегорияID),
    CONSTRAINT FK_Товары_Бренды FOREIGN KEY (БрендID) REFERENCES Бренды(БрендID),
    CONSTRAINT FK_Товары_Поставщики FOREIGN KEY (ПоставщикID) REFERENCES Поставщики(ПоставщикID)
);
GO

-- 5. Клиенты
CREATE TABLE Клиенты (
    КлиентID INT IDENTITY(1,1) PRIMARY KEY,
    Имя NVARCHAR(50) NOT NULL,
    Фамилия NVARCHAR(50) NOT NULL,
    Email NVARCHAR(100) NOT NULL UNIQUE,
    Телефон NVARCHAR(20),
    ДатаРегистрации DATE NOT NULL DEFAULT GETDATE()
);
GO

-- 6. Заказы
CREATE TABLE Заказы (
    ЗаказID INT IDENTITY(1,1) PRIMARY KEY,
    КлиентID INT NOT NULL,
    ДатаЗаказа DATETIME NOT NULL DEFAULT GETDATE(),
    Статус NVARCHAR(30) NOT NULL DEFAULT N'Ожидает оплаты',
    ИтоговаяСумма DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK (ИтоговаяСумма >= 0),
    CONSTRAINT FK_Заказы_Клиенты FOREIGN KEY (КлиентID) REFERENCES Клиенты(КлиентID)
);
GO

-- 7. СоставЗаказа
CREATE TABLE СоставЗаказа (
    ЗаказID INT NOT NULL,
    ТоварID INT NOT NULL,
    Количество INT NOT NULL CHECK (Количество > 0),
    ЦенаНаМоментЗаказа DECIMAL(10,2) NOT NULL CHECK (ЦенаНаМоментЗаказа > 0),
    CONSTRAINT PK_СоставЗаказа PRIMARY KEY (ЗаказID, ТоварID),
    CONSTRAINT FK_СоставЗаказа_Заказы FOREIGN KEY (ЗаказID) REFERENCES Заказы(ЗаказID) ON DELETE CASCADE,
    CONSTRAINT FK_СоставЗаказа_Товары FOREIGN KEY (ТоварID) REFERENCES Товары(ТоварID)
);
GO