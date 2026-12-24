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
# package org.allbinary.logic.communication.http.request

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module Communication; module Http; module Request

class AbeHttpRequestInfoData
    attr_accessor :HTTP_USER_AGENT, :REMOTE_ADDRESS, :REMOTE_HOST, :REMOTE_HOST_BY_ADDRESS, :REMOTE_PORT, :REQUEST_FILE_PATH

    def jfields_org_allbinary_logic_communication_http_request_AbeHttpRequestInfoData
        @HTTP_USER_AGENT = "HTTP_USER_AGENT"
        @REMOTE_ADDRESS = "REMOTE_ADDRESS"
        @REMOTE_HOST = "REMOTE_HOST"
        @REMOTE_HOST_BY_ADDRESS = "REMOTE_HOST_BY_ADDRESS"
        @REMOTE_PORT = "REMOTE_PORT"
        @REQUEST_FILE_PATH = "REQUEST_FILE_PATH"
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_communication_http_request_AbeHttpRequestInfoData_instance
    end
    

    def initialize()
        jfields_org_allbinary_logic_communication_http_request_AbeHttpRequestInfoData
    end

    def self.instance()
        AbeHttpRequestInfoData.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_communication_http_request_AbeHttpRequestInfoData_instance) ? @@jfields_org_allbinary_logic_communication_http_request_AbeHttpRequestInfoData_instance : nil
    end

    def self.instance=(value)
        AbeHttpRequestInfoData.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_communication_http_request_AbeHttpRequestInfoData_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_communication_http_request_AbeHttpRequestInfoData_instance = AbeHttpRequestInfoData.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            AbeHttpRequestInfoData.java_static_fields
            return AbeHttpRequestInfoData.const_get(name, false) if AbeHttpRequestInfoData.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    AbeHttpRequestInfoData.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

