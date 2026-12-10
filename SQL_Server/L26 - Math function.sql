-- 1. Magnitude, Sign, and Rounding
SELECT
    -- Absolute value
    ABS(-42.75)              AS AbsValue,          -- 42.75

    -- Sign: -1 (negative), 0 (zero), 1 (positive)
    SIGN(-15)                 AS SignNegative,      -- -1
    SIGN(0)                   AS SignZero,          -- 0
    SIGN(25)                  AS SignPositive,      -- 1

    -- Smallest integer >= value (rounds toward +infinity)
    CEILING(12.1)             AS CeilingPos,        -- 13
    CEILING(-12.9)            AS CeilingNeg,        -- -12

    -- Largest integer <= value (rounds toward -infinity)
    FLOOR(12.9)               AS FloorPos,          -- 12
    FLOOR(-12.1)              AS FloorNeg,          -- -13

    -- Rounding: ROUND(numeric_expr, length [, function])
    -- 3rd arg omitted or 0 = round; non-zero = truncate
    ROUND(123.4567, 2)        AS RoundTo2Dec,     -- 123.4600
    ROUND(123.4567, 2, 1)     AS TruncTo2Dec,     -- 123.4500
    ROUND(123.4567, -1)       AS RoundToTens;     -- 120.0000

-- 2. Powers, Roots, Exponentials, and Logarithms

SELECT
    -- x raised to power y: POWER(float_expr, y)
    POWER(2.0, 5)             AS TwoToFifth,      -- 32

    -- Square of a number: SQUARE(float_expr)
    SQUARE(9.0)               AS NineSquared,     -- 81

    -- Square root: SQRT(float_expr)
    SQRT(144.0)               AS SqrtOf144,       -- 12

    -- Natural exponential e^x: EXP(float_expr)
    EXP(1.0)                  AS EulerNumber,     -- ~2.71828182845905

    -- Natural logarithm (base e) or custom base: LOG(float_expr [, base])
    LOG(EXP(1.0))             AS LnOfE,           -- 1
    LOG(8.0, 2)               AS LogBase2Of8,     -- 3

    -- Base-10 logarithm: LOG10(float_expr)
    LOG10(1000.0)             AS Log10Of1000;     -- 3

-- 3. Constants and Random Numbers
SELECT
    -- Pi constant (float)
    PI()                      AS PiValue,         -- 3.14159265358979

    -- Random float in [0, 1); optional seed makes it repeatable within a batch
    RAND()                    AS UnseededRandom,
    RAND(100)                 AS SeededRandom1,
    RAND()                    AS NextInSeedSequence,

    -- Practical pattern: random integer between @Min and @Max (inclusive)
    CAST(FLOOR(RAND(CHECKSUM(NEWID())) * (100 - 1 + 1)) + 1 AS INT) AS RandomInt1To100;

-- 4. Angle Conversion and Trigonometric Functions
DECLARE @Deg FLOAT = 45.0;
DECLARE @Rad FLOAT = RADIANS(@Deg);

SELECT
    -- Degree <-> Radian conversions
    @Rad                      AS Rad45,           -- ~0.785398163397448
    DEGREES(@Rad)             AS BackToDeg45,     -- 45

    -- Basic trig functions (input in radians)
    SIN(RADIANS(30.0))        AS Sin30,           -- 0.5
    COS(RADIANS(60.0))        AS Cos60,           -- 0.5
    TAN(@Rad)                 AS Tan45,           -- 1
    COT(@Rad)                 AS Cot45,           -- 1 (reciprocal of TAN)

    -- Inverse trig functions (output in radians; convert with DEGREES())
    DEGREES(ASIN(0.5))        AS Asin05Deg,       -- 30
    DEGREES(ACOS(0.5))        AS Acos05Deg,       -- 60
    DEGREES(ATAN(1.0))        AS Atan1Deg,        -- 45

    -- ATN2(y, x): angle in radians between positive x-axis and point (x, y)
    -- Note argument order is (y, x)!
    DEGREES(ATN2(1.0, 1.0))   AS Atn2Quad1Deg,    -- 45
    DEGREES(ATN2(1.0, -1.0))  AS Atn2Quad2Deg;    -- 135