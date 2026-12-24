#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.input

require "java/lang/Object"
require "java/lang/JavaArithmetic"
# require "java/awt/event/KeyEvent"

module ::Org; module Allbinary; module Input

class KeySingletonFactory
    attr_accessor :logUtil

    def jfields_org_allbinary_input_KeySingletonFactory
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
    end
    

    def self.static_init
        logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
        _STATIC_BLOCK = "Static Block"
        begin
            index = 0
            while index < @@keyArray.length
                keyAsString = KeyEvent.getKeyText(@@keyArray[index])
                @@keyStringHashtable.put(keyAsString, @@keyArray[index])
                index += 1
            end
        rescue StandardError => e
            logUtil.put(commonStrings.EXCEPTION, "KeySingleFactory", _STATIC_BLOCK, e)
        end
    end
    

    def initialize()
        jfields_org_allbinary_input_KeySingletonFactory
    end
    

    def self.getHashtable()
        return @@keyStringHashtable
    end
    

    def self.getInstance(index)
        return (index).to_s
    end
    

    def self.getArray()
        return @@keyArray
    end

    def self.keyStringHashtable()
        KeySingletonFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@keyStringHashtable) ? @@keyStringHashtable : nil
    end

    def self.keyStringHashtable=(value)
        KeySingletonFactory.java_static_fields unless @java_static_fields_started
        @@keyStringHashtable = value
    end

    def self.keyArray()
        KeySingletonFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@keyArray) ? @@keyArray : nil
    end

    def self.keyArray=(value)
        KeySingletonFactory.java_static_fields unless @java_static_fields_started
        @@keyArray = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@keyStringHashtable = ::Org::Allbinary::Logic::StdUtil.getInstance().createHashtable()
            @@keyArray = [48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 144, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 61440, 61441, 61442, 61443, 61444, 61445, 61446, 61447, 61448, 61449, 61450, 61451, 30, 107, 65481, 256, 240, 18, 65406, 150, 151, 512, 192, 92, 8, 65368, 161, 162, 3, 20, 514, 12, 93, 258, 513, 44, 65312, 525, 17, 28, 65485, 65489, 134, 136, 129, 133, 138, 139, 130, 135, 137, 128, 141, 132, 140, 143, 131, 142, 110, 127, 111, 515, 40, 35, 10, 61, 27, 516, 517, 24, 65488, 243, 160, 244, 156, 242, 36, 263, 155, 518, 260, 259, 261, 21, 262, 25, 241, 225, 226, 227, 224, 37, 519, 153, 157, 45, 31, 106, 29, 520, 91, 34, 33, 65487, 19, 46, 521, 257, 154, 65482, 222, 152, 39, 522, 145, 59, 108, 108, 16, 47, 32, 65480, 109, 9, 0, 523, 65483, 38, 524]
            static_init
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            KeySingletonFactory.java_static_fields
            return KeySingletonFactory.const_get(name, false) if KeySingletonFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; autoload :StdUtil, "org/allbinary/logic/StdUtil" unless const_defined?(:StdUtil, false); end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :ABHashtable, "org/allbinary/util/ABHashtable" unless const_defined?(:ABHashtable, false); end; end; end

begin
    KeySingletonFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

