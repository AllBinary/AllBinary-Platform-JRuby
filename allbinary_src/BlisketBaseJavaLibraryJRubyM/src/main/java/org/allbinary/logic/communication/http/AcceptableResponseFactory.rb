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
# package org.allbinary.logic.communication.http

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module Communication; module Http

class AcceptableResponseFactory
    attr_accessor :HTML, :WML, :VXML

    def jfields_org_allbinary_logic_communication_http_AcceptableResponseFactory
        @HTML = AcceptableResponse.new("text/html", "html", 0)
        @WML = AcceptableResponse.new("text/wml", "wml", 1)
        @VXML = AcceptableResponse.new("text/vxml", "vxml", 2)
    end

    def initialize
        jfields_org_allbinary_logic_communication_http_AcceptableResponseFactory
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_communication_http_AcceptableResponseFactory_instance
    end

    def self.instance()
        AcceptableResponseFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_communication_http_AcceptableResponseFactory_instance) ? @@jfields_org_allbinary_logic_communication_http_AcceptableResponseFactory_instance : nil
    end

    def self.instance=(value)
        AcceptableResponseFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_communication_http_AcceptableResponseFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_communication_http_AcceptableResponseFactory_instance = AcceptableResponseFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            AcceptableResponseFactory.java_static_fields
            return AcceptableResponseFactory.const_get(name, false) if AcceptableResponseFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :AcceptableResponse, "org/allbinary/logic/communication/http/AcceptableResponse" unless const_defined?(:AcceptableResponse, false)

begin
    AcceptableResponseFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

