//Bibliotecas
#Include "TOTVS.ch"
#Include "APWebSrv.ch"

/*/{Protheus.doc} WsService zWSTestSoap
WebService de Testes
@author Atilio
@since 22/10/2022
@obs Abaixo os detalhes dos links
    Links de acesso geral - http://127.0.0.1:8091/ws/
    WSDL - http://127.0.0.1:8091/ws/zWSClientes.apw?WSDL
/*/

WsService zWSTestSoap Description "WebService com funcoes de teste"
    //Atributos
    WsData   cTstRece  as String
    WsData   cTstSend  as String
 
    //Métodos
    WsMethod TstServ       Description "Metodo para testar se servico esta em funcionamento"
EndWsService

/*/{Protheus.doc} WsMethod TstServ
Realiza teste de comunicação
@author Atilio
@since 03/06/2022
/*/

WsMethod TstServ WsReceive cTstRece WsSend cTstSend WsService zWSTestSoap
    ::cTstSend := "Esta funcionando - Data " + dToC(Date()) + ", Hora "+Time()
Return .T.
