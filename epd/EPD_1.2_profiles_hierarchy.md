| Name                       | Includes                        | Checks                                                       |
| -------------------------- | ------------------------------- | ------------------------------------------------------------ |
| EPD ÖKOBAUDAT 1.2          | EN15804+A2<br />EPD Generic 1.2 | included profiles + ÖKOBAUDAT specific rules and categories  |
| EPD ÖKOBAUDAT 1.2 für A1   | EN15804+A1<br />EPD Generic 1.2 | included profiles + ÖKOBAUDAT specific rules and categories  |
| EPD Generic 1.2 EN15804+A1 | EN15804+A1<br />EPD Generic 1.2 | included profiles                                            |
| EPD Generic 1.2 EN15804+A2 | EN15804+A2<br />EPD Generic 1.2 | included profiles                                            |
| EN15804+A1                 |                                 | Indicators for EN15804+A1, declaration of EN15804+A1 compliance |
| EN15804+A2                 |                                 | Indicators for EN15804+A2, mandatory modules, declaration of EN15804+A2 compliance |
| EPD Generic 1.2            |                                 | Schema and Rules for ILCD+EPD Extensions v1.2                     |
| InData 2018                | EN15804+A1<br />EPD Generic 1.1 | included profiles + InData specific rules                    |

```plantuml

@startuml
object "ÖKOBAUDAT 1.2" as OBD12 {
- ÖKOBAUDAT specific rules 
- ÖKOBAUDAT categories
}

object "ÖKOBAUDAT 1.2 für A1" as OBD12A1 {
- ÖKOBAUDAT specific rules 
- ÖKOBAUDAT categories
}


object "ÖKOBAUDAT 1.1" as OBD11 {
- ÖKOBAUDAT specific rules 
- ÖKOBAUDAT categories
}

object "InData 2018" as InData2018 {
- InData 2018 specific rules 
}


object "EPD Generic 1.2" as Gen12 {
- Schema and Rules for ILCD+EPD Extensions v1.2
}

object "EPD Generic 1.1" as Gen11 {
- Schema and Rules for ILCD+EPD Extensions v1.1
}

object "EN 15804+A1" as A1 {
- Indicators for EN15804+A1
- declaration of EN15804+A1 compliance
}

object "EN 15804+A2" as A2 {
- Indicators for EN15804+A2
- declaration of EN15804+A2 compliance
}

object "EPD Generic 1.2 EN15804+A1" as Gen12A1 {
}

object "EPD Generic 1.2 EN15804+A2" as Gen12A2 {
}

OBD11 *-- Gen11 : Composition
OBD11 *-- A1 : Composition

OBD12 *-- Gen12 : Composition
OBD12 *-- A2 : Composition

OBD12A1 *-- Gen12 : Composition
OBD12A1 *-- A1 : Composition

Gen12A1 *-- Gen12 : Composition
Gen12A1 *-- A1 : Composition

Gen12A2 *-- Gen12 : Composition
Gen12A2 *-- A2 : Composition

InData2018 *-- Gen11 : Composition

@enduml
```