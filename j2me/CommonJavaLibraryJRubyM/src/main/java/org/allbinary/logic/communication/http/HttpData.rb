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

class HttpData
    attr_accessor :EQUALS, :PARAM_SEP, :URL_PARAM_SEP, :URL_LABEL

    def jfields_org_allbinary_logic_communication_http_HttpData
        @EQUALS = nil unless instance_variable_defined?(:@EQUALS)
        @PARAM_SEP = nil unless instance_variable_defined?(:@PARAM_SEP)
        @URL_PARAM_SEP = nil unless instance_variable_defined?(:@URL_PARAM_SEP)
        @URL_LABEL = "Url: "
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_communication_http_HttpData_instance
    end
    

    def initialize()
        jfields_org_allbinary_logic_communication_http_HttpData
        commonSeps = ::Org::Allbinary::StringPackage::CommonSeps.getInstance()
        @EQUALS = commonSeps.EQUALS
        @PARAM_SEP = commonSeps.AMPERSAND
        @URL_PARAM_SEP = commonSeps.QUESTION
    end

    def self.instance()
        HttpData.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_communication_http_HttpData_instance) ? @@jfields_org_allbinary_logic_communication_http_HttpData_instance : nil
    end

    def self.instance=(value)
        HttpData.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_communication_http_HttpData_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_communication_http_HttpData_instance = HttpData.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            HttpData.java_static_fields
            return HttpData.const_get(name, false) if HttpData.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end

begin
    HttpData.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

