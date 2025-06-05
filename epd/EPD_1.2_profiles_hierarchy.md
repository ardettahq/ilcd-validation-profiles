| Name                    | Includes                        | Checks                                                                |
|-------------------------|---------------------------------|-----------------------------------------------------------------------|
| EPD ÖKOBAUDAT 1.2       | EN15804<br />EPD Generic 1.2 | included profiles + ÖKOBAUDAT specific rules and categories           |
| EPD Generic 1.2 EN15804 | EN15804<br />EPD Generic 1.2    | included profiles                                                     |
| EN15804                 |                                 | Indicators for EN15804+A1/A2, declaration of EN15804+A1/A2 compliance |
| EPD Generic 1.2         |                                 | Schema and Rules for ILCD+EPD Extensions v1.2                         |
| InData 2018             | EN15804+A1<br />EPD Generic 1.1 | included profiles + InData specific rules                             |

```plantuml

@startuml
object "ECO PLATFORM DDR1.1 1.2" as DDR11 {
- ECO Platform specific rules from
  Digital Data Requirements (DDR) v1.1
}

object "ÖKOBAUDAT 1.2" as OBD12 {
- ÖKOBAUDAT specific rules 
- ÖKOBAUDAT categories
}

object "InData 2018" as InData2018 {
- InData 2018 specific rules 
}

object "EPD Generic 1.2" as Gen12 {
- Schema and Rules for 
  ILCD+EPD Extensions v1.2
}

object "EN 15804" as EN {
- mandatory indicators for
  EN15804+A1/A2 (EF3.0/EF3.1)
- declaration of EN15804+A1/A2
  compliance
}

object "EPD Generic 1.2 EN15804" as Gen12EN {
}

DDR11 *-- Gen12 : Composition
DDR11 *-- EN : Composition


OBD12 *-- Gen12 : Composition
OBD12 *-- EN : Composition

Gen12EN *-- Gen12 : Composition
Gen12EN *-- EN : Composition

@enduml
```