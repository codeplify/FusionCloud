//
//  SalePOIResponse.swift
//  TestApplication
//
//  Created by loey on 1/30/22.
//  Copyright © 2022 loey. All rights reserved.
//

import Foundation
import ObjectMapper




public class SalePOIResponse: Mappable {
    
    public var messageheader: MessageHeader?
    public var loginResponse: LoginResponse?
    public var securityTrailer: SecurityTrailer?

    public var paymentResponse: PaymentResponse?
    public var displayRequest: DisplayRequest?
    public var inputResponse: InputResponse?
    
    public required init?(map: Map) {}
    public required init(){}
    public func mapping(map: Map) {
        messageheader   <-  map["MessageHeader"]
        loginResponse   <-  map["LoginResponse"]
        paymentResponse <-  map["PaymentResponse"]
        displayRequest  <-  map["DisplayRequest"]
        inputResponse   <-  map["InputResponse"]
        securityTrailer <-  map["SecurityTrailer"]

        
    }
}

