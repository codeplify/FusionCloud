//
//  InputRequest.swift
//  TestAppDM
//
//  Created by Loey Agdan on 5/7/22.
//

import Foundation
import ObjectMapper

/* Request */

public class InputRequest : Mappable{
    
    var menuEntry:[Menu]?
    var displayOutput: DisplayOutput?
    
    public required init?(map: Map) {}
    public required init(){}
    public func mapping(map: Map) {
        menuEntry       <-  map["MenuEntry"]
        displayOutput   <-  map["DisplayOutput"]
    }
}

public class InputData : Mappable {
    
    var device: String?
    var infoQuality: String?
    var inputCommand: String?
    var maxInputTime: String?
    var minLength: String?
    var maxLength: String?
    var maxCharacterFlag: String?
    var maskCharFlag: String?
    
    public required init?(map: Map) {}
    public required init(){}
    public func mapping(map: Map) {
        device          <-  map["Device"]
        infoQuality     <-  map["InfoQuality"]
        inputCommand    <-  map["InputCommand"]
        maxInputTime    <-  map["MaxInputTime"]
        minLength       <-  map["MinLength"]
        maxLength       <-  map["MaxLength"]
        maskCharFlag    <-  map["MaskCharactersFlag"]
    }
}

public class Menu: Mappable {
    
    var outputFormat:String?
    var outputText: OutputText?
    
    public required init?(map: Map) {}
    public required init(){}
    public func mapping(map: Map) {
        outputFormat        <-  map["OutputFormat"]
        outputText          <-  map["OutputText"]
    }
}

/* Input Response */

public class InputResponse: Mappable {
    
    var outputResult: OutputResult?
    var inputResult: InputResult?
    
    public required init?(map: Map) {}
    public required init(){}
    public func mapping(map: Map) {
        outputResult    <-  map["OutputResult"]
        inputResult     <-  map["InputResult"]
    }
}


public class OutputResult: Mappable {
    
    var device: String?
    var infoQuality: String?
    var response: Response?
    
    public required init?(map: Map) {}
    public required init(){}
    public func mapping(map: Map) {
        device      <-  map["Device"]
        infoQuality <-  map["InfoQualify"]
        response    <-  map["Response"]
    }
}

public class InputResult: Mappable {
    
    var device: String?
    var infoQuality: String?
    var response: Response?
    var input: Input?
    
    public required init?(map: Map) {}
    public required init(){}
    public func mapping(map: Map) {
        device          <-  map["Device"]
        infoQuality     <-  map["InfoQualify"]
        response        <-  map["Response"]
        input           <-  map["Input"]
    }
}

public class Input : Mappable {
    
    public var inputCommand: String?
    public var confirmedFlag: String?
    public var password: String?
    public var menuEntryNumber: String?
    
    public required init?(map: Map) {}
    public required init(){}
    public func mapping(map: Map) {
       inputCommand     <-  map["InputCommand"]
       confirmedFlag    <-  map["ConfirmedFlag"]
       password         <-  map["Password"]
        menuEntryNumber  <- map["MenuEntryNumber"]
    }
}
