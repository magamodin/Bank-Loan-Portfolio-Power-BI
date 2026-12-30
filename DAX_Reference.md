# DAX Reference

The 37 measures the report depends on. Each has a short note in English and Azerbaijani.

## Active Loans
Number of active loans.  
*Aktiv kreditlərin sayı.*

```dax
Active Loans =
CALCULATE(COUNTROWS(Loans),Loans[Loan Status]="Active")
```

## Active Loans YoY %
Yearly change in active loans.  
*Aktiv kreditlərin illik dəyişimi.*

```dax
Active Loans YoY % =
VAR SonIl = [Selected Year]
VAR Cari = CALCULATE([Active Loans], 'Calendar'[Year] = SonIl)
VAR Evvelki = CALCULATE([Active Loans], 'Calendar'[Year] = SonIl - 1)
RETURN
    IF(ISBLANK(Cari) || ISBLANK(Evvelki), BLANK(), DIVIDE(Cari - Evvelki, Evvelki))
```

## Active Loans YoY Text
Arrow label for that change.  
*Dəyişimin oxlu mətni.*

```dax
Active Loans YoY Text =
VAR X = [Active Loans YoY %]
RETURN
    IF(ISBLANK(X), BLANK(), IF(X >= 0, "▲ ", "▼ ") & FORMAT(ABS(X), "0.0%"))
```

## Avg DPD
Average days past due of overdue active loans.  
*Gecikən aktiv kreditlərdə orta gecikmə günü.*

```dax
Avg DPD =
CALCULATE(
    AVERAGE(Loans[Days Past Due]),
    Loans[Loan Status] = "Active",
    Loans[Days Past Due] > 0
)
```

## Avg DPD YoY Text
Arrow label for the DPD change.  
*Gecikmə günü dəyişiminin mətni.*

```dax
Avg DPD YoY Text =
VAR X = [Avg DPD YoY days]
RETURN
    IF(ISBLANK(X), BLANK(), IF(X >= 0, "▲ ", "▼ ") & FORMAT(ABS(X), "0.0") & " days")
```

## Avg DPD YoY days
Yearly change in days.  
*Gecikmə gününün illik fərqi.*

```dax
Avg DPD YoY days =
VAR SonIl = [Selected Year]
VAR Cari = CALCULATE([Avg DPD], 'Calendar'[Year] = SonIl)
VAR Evvelki = CALCULATE([Avg DPD], 'Calendar'[Year] = SonIl - 1)
RETURN
    IF(ISBLANK(Cari) || ISBLANK(Evvelki), BLANK(), Cari - Evvelki)
```

## Avg Loan 2026
Average amount of 2026 loans.  
*2026 kreditlərinin orta məbləği.*

```dax
Avg Loan 2026 =
CALCULATE(AVERAGE(Loans[Loan Amount]),Loans[Issue Year]=2026)
```

## Avg Rate
Average interest rate of active loans.  
*Aktiv kreditlərin orta faizi.*

```dax
Avg Rate =
CALCULATE(
    AVERAGE(Loans[Interest Rate]),
    Loans[Loan Status] = "Active"
)
```

## Avg Rate YoY Text
Arrow label for the rate change.  
*Faiz dəyişiminin mətni.*

```dax
Avg Rate YoY Text =
VAR X = [Avg Rate YoY pp]
RETURN
    IF(ISBLANK(X), BLANK(), IF(X >= 0, "▲ ", "▼ ") & FORMAT(ABS(X), "0.00") & " pp")
```

## Avg Rate YoY pp
Rate change in percentage points.  
*Faizin faiz bəndi ilə dəyişimi.*

```dax
Avg Rate YoY pp =
VAR SonIl = [Selected Year]
VAR Cari = CALCULATE([Avg Rate], 'Calendar'[Year] = SonIl)
VAR Evvelki = CALCULATE([Avg Rate], 'Calendar'[Year] = SonIl - 1)
RETURN
    IF(ISBLANK(Cari) || ISBLANK(Evvelki), BLANK(), Cari - Evvelki)
```

## Disbursed 2025
Amount issued in 2025.  
*2025-də verilən məbləğ.*

```dax
Disbursed 2025 =
CALCULATE(SUM(Loans[Loan Amount]),'Calendar'[Year]=2025)
```

## Disbursed 2025 YTD
Same period of 2025.  
*2025-in eyni dövrü.*

```dax
Disbursed 2025 YTD =
VAR Cur = [Disbursed 2026]
RETURN
IF(
    ISBLANK(Cur),
    BLANK(),
    CALCULATE(
        SUM(Loans[Loan Amount]),
        SAMEPERIODLASTYEAR('Calendar'[Date]),
        KEEPFILTERS('Calendar'[Date] >= DATE(2025,1,1)),
        KEEPFILTERS('Calendar'[Date] <= DATE(2025,11,30))
    )
)
```

## Disbursed 2026
Amount issued in 2026.  
*2026-da verilən məbləğ.*

```dax
Disbursed 2026 =
CALCULATE(
    SUM('Loans'[Loan Amount]),
    'Loans'[Issue Year] = 2026
)
```

## Disbursed YoY %
Yearly change in disbursement.  
*Verilən məbləğin illik dəyişimi.*

```dax
Disbursed YoY % =
VAR SonIl = [Selected Year]
VAR Cari =
    CALCULATE(
        SUM('Loans'[Loan Amount]),
        'Loans'[Issue Year] = SonIl,
        REMOVEFILTERS('Calendar')
    )
VAR Evvelki =
    CALCULATE(
        SUM('Loans'[Loan Amount]),
        'Loans'[Issue Year] = SonIl - 1,
        REMOVEFILTERS('Calendar')
    )
RETURN
    IF(ISBLANK(Cari) || ISBLANK(Evvelki), BLANK(), DIVIDE(Cari - Evvelki, Evvelki))
```

## Disbursed YoY Text
Arrow label for that change.  
*Dəyişimin oxlu mətni.*

```dax
Disbursed YoY Text =
VAR X = [Disbursed YoY %]
RETURN
    IF(ISBLANK(X), BLANK(), IF(X >= 0, "▲ ", "▼ ") & FORMAT(ABS(X), "0.0%"))
```

## Loans Issued 2026
Number of 2026 loans.  
*2026-da verilən kredit sayı.*

```dax
Loans Issued 2026 =
CALCULATE(COUNTROWS(Loans),Loans[Issue Year]=2026)
```

## NPL %
NPL balance as a share of portfolio.  
*Problemli qalığın portfeldə payı.*

```dax
NPL % =
DIVIDE(
  [NPL Balance],[Portfolio])
```

## NPL Balance
Balance overdue by more than 90 days.  
*90 gündən çox gecikən qalıq.*

```dax
NPL Balance =
CALCULATE(
    SUM(Loans[Outstanding Balance]),
    Loans[Loan Status] = "Active",
    Loans[Days Past Due] > 90
)
```

## NPL Loans
Loans overdue by more than 90 days.  
*90 gündən çox gecikən kredit sayı.*

```dax
NPL Loans =
CALCULATE(
    COUNTROWS(Loans),
    Loans[Loan Status] = "Active",
    Loans[Days Past Due] > 90
)
```

## NPL Loans YoY %
Yearly change in NPL loans.  
*Problemli kredit sayının illik dəyişimi.*

```dax
NPL Loans YoY % =
VAR SonIl = [Selected Year]
VAR Cari = CALCULATE([NPL Loans], 'Calendar'[Year] = SonIl)
VAR Evvelki = CALCULATE([NPL Loans], 'Calendar'[Year] = SonIl - 1)
RETURN
    IF(ISBLANK(Cari) || ISBLANK(Evvelki), BLANK(), DIVIDE(Cari - Evvelki, Evvelki))
```

## NPL Loans YoY Text
Arrow label for that change.  
*Dəyişimin oxlu mətni.*

```dax
NPL Loans YoY Text =
VAR X = [NPL Loans YoY %]
RETURN
    IF(ISBLANK(X), BLANK(), IF(X >= 0, "▲ ", "▼ ") & FORMAT(ABS(X), "0.0%"))
```

## NPL Status
Critical from 5%, Watch from 3%.  
*5%-dən Critical, 3%-dən Watch.*

```dax
NPL Status =
VAR NplVal = [NPL %]
RETURN
SWITCH(
    TRUE(),
    ISBLANK(NplVal), BLANK(),
    NplVal >= 0.05, "Critical",
    NplVal >= 0.03, "Watch",
    "Normal"
)
```

## Overdue Balance
Balance of overdue active loans.  
*Gecikən kreditlərin qalığı.*

```dax
Overdue Balance =
CALCULATE(
    SUM(Loans[Outstanding Balance]),
    Loans[Loan Status] = "Active",
    Loans[Days Past Due] > 0
)
```

## Overdue Balance YoY %
Yearly change in overdue balance.  
*Gecikən qalığın illik dəyişimi.*

```dax
Overdue Balance YoY % =
VAR SonIl = [Selected Year]
VAR Cari = CALCULATE([Overdue Balance], 'Calendar'[Year] = SonIl)
VAR Evvelki = CALCULATE([Overdue Balance], 'Calendar'[Year] = SonIl - 1)
RETURN
    IF(ISBLANK(Cari) || ISBLANK(Evvelki), BLANK(), DIVIDE(Cari - Evvelki, Evvelki))
```

## Overdue Balance YoY Text
Arrow label for that change.  
*Dəyişimin oxlu mətni.*

```dax
Overdue Balance YoY Text =
VAR X = [Overdue Balance YoY %]
RETURN
    IF(ISBLANK(X), BLANK(), IF(X >= 0, "▲ ", "▼ ") & FORMAT(ABS(X), "0.0%"))
```

## Overdue Rate
Overdue balance divided by portfolio.  
*Gecikən qalığın portfelə nisbəti.*

```dax
Overdue Rate =
DIVIDE([Overdue Balance], [Portfolio], 0)
```

## Plan 2026
2026 disbursement plan.  
*2026 kredit verilişi planı.*

```dax
Plan 2026 =
CALCULATE(
    SUM('Targets'[Disbursement Plan]),
    'Targets'[Year] = 2026)
```

## Plan Fill %
Actual against plan.  
*Planın icra faizi.*

```dax
Plan Fill % =
DIVIDE([Disbursed 2026],[Plan 2026])
```

## Plan Status
Implemented, Close to Plan or Behind Plan.  
*Plan icrasının statusu.*

```dax
Plan Status =
SWITCH(TRUE(),
                    [Plan Fill %]>=1,"Plan Implemented",
                    [Plan Fill %]>=0.85,"Close to Plan",
                    "Behind Plan")
```

## Portfolio
Outstanding balance of active loans.  
*Aktiv kreditlərin qalıq məbləği.*

```dax
Portfolio =
CALCULATE(
    SUM('Loans'[Outstanding Balance]),
    'Loans'[Loan Status] = "Active"
)
```

## Portfolio YoY %
Yearly change in portfolio.  
*Portfelin illik dəyişimi.*

```dax
Portfolio YoY % =
VAR SonIl =
    COALESCE(
        SELECTEDVALUE('Calendar'[Year]),
        CALCULATE(
            MAX('Calendar'[Year]),
            FILTER(ALL('Calendar'[Year]), NOT ISBLANK([Portfolio]))
        )
    )
VAR Cari = CALCULATE([Portfolio], 'Calendar'[Year] = SonIl)
VAR Evvelki = CALCULATE([Portfolio], 'Calendar'[Year] = SonIl - 1)
RETURN
    IF(ISBLANK(Cari) || ISBLANK(Evvelki), BLANK(), DIVIDE(Cari - Evvelki, Evvelki))
```

## Portfolio YoY Text
Arrow label for that change.  
*Dəyişimin oxlu mətni.*

```dax
Portfolio YoY Text =
VAR X = [Portfolio YoY %]
RETURN
    IF(ISBLANK(X), BLANK(), IF(X >= 0, "▲ ", "▼ ") & FORMAT(ABS(X), "0.0%"))
```

## Risk Status
High from 15% overdue rate, Medium from 8%.  
*15%-dən yüksək, 8%-dən orta risk.*

```dax
Risk Status =
SWITCH(
    TRUE(),
    [Overdue Rate] >= 0.15, "High risk",
    [Overdue Rate] >= 0.08, "Medium risk",
    "Low risk"
)
```

## Selected Year
Chosen year, otherwise the latest with data.  
*Seçilmiş il, yoxdursa data olan son il.*

```dax
Selected Year =
COALESCE(
    SELECTEDVALUE('Calendar'[Year]),
    CALCULATE(
        MAX('Calendar'[Year]),
        FILTER(ALL('Calendar'[Year]), NOT ISBLANK([Portfolio]))
    )
)
```

## Trend
Growth or Decline label.  
*Artım və ya azalma mətni.*

```dax
Trend =
SWITCH(TRUE(),
    ISBLANK([YoY %]), BLANK(),
    [YoY %] < 0, "▼ Decline",
    "▲ Growth"
)
```

## Trend Rəng
Colour of that label.  
*Həmin mətnin rəngi.*

```dax
Trend Rəng =
SWITCH(TRUE(),
    ISBLANK([YoY %]), BLANK(),
    [YoY %] < 0, "#E5484D",
    "#2E9E5B"
)
```

## YoY %
2026 against the same period of 2025.  
*2026-nın 2025-in eyni dövrü ilə müqayisəsi.*

```dax
YoY % =
DIVIDE([Disbursed 2026] - [Disbursed 2025 YTD],[Disbursed 2025 YTD],0)
```
