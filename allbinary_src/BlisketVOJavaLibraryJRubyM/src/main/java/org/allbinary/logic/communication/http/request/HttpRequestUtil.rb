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
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module Communication; module Http; module Request

class HttpRequestUtil
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_communication_http_request_HttpRequestUtil_instance
    end
    

    def initialize()
    end
    

    def getLastSeparatorIndex(requestPath)
        beginIndex = requestPath.lastIndexOf(::Org::Allbinary::Logic::Io::Path::AbPathData.getInstance().SEPARATOR)
        if beginIndex < 0
            beginIndex = requestPath.lastIndexOf("\\")
        end
        return beginIndex
    end
    

    # throws Exception
    def generateFileName(requestPath)
        beginIndex = self.getLastSeparatorIndex(requestPath)
        if beginIndex < 0
            return requestPath
        else
            return requestPath[((((beginIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..]
        end
    end

    def self.instance()
        HttpRequestUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_communication_http_request_HttpRequestUtil_instance) ? @@jfields_org_allbinary_logic_communication_http_request_HttpRequestUtil_instance : nil
    end

    def self.instance=(value)
        HttpRequestUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_communication_http_request_HttpRequestUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_communication_http_request_HttpRequestUtil_instance = HttpRequestUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            HttpRequestUtil.java_static_fields
            return HttpRequestUtil.const_get(name, false) if HttpRequestUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; module Io; module Path; autoload :AbPathData, "org/allbinary/logic/io/path/AbPathData" unless const_defined?(:AbPathData, false); end; end; end; end; end

begin
    HttpRequestUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

