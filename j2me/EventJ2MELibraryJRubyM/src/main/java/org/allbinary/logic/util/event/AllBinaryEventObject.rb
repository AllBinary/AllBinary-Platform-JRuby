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
# package org.allbinary.logic.util.event

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "jsinterop/annotations/JsType"
# require "jsinterop/annotations/JsMethod"
# require "jsinterop/annotations/JsConstructor"
# require "jsinterop/annotations/JsProperty"

module ::Org; module Allbinary; module Logic; module Util; module Event

class AllBinaryEventObject
    attr_accessor :source

    def jfields_org_allbinary_logic_util_event_AllBinaryEventObject
        @source = nil unless instance_variable_defined?(:@source)
    end
    

    def initialize(anyType)
        jfields_org_allbinary_logic_util_event_AllBinaryEventObject
        @source = anyType
    end
    

    def getSource()
        return @source
    end
    

    def setSource(source)
        @source = source
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:NULL_EVENT, AllBinaryEventObject.new(::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT))
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NULL_EVENT].include?(name)
            AllBinaryEventObject.java_static_fields
            return AllBinaryEventObject.const_get(name, false) if AllBinaryEventObject.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end

begin
    AllBinaryEventObject.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

