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
# package org.allbinary.logic.io

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module Io

class CloudStreamUtil
    attr_accessor :logUtil

    def jfields_org_allbinary_logic_io_CloudStreamUtil
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
    end

    def initialize
        jfields_org_allbinary_logic_io_CloudStreamUtil
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_io_CloudStreamUtil_instance
    end
    

    # throws Exception
    def getFile(file)
        inputStream = AbFileInputStream.createFromAbFile(file)
        available = inputStream.available()
        if available > 0
            if ::Org::Allbinary::Logic::Communication::Log::Config::Type::LogConfigTypes::LOGGING.contains(::Org::Allbinary::Logic::Communication::Log::Config::Type::LogConfigTypeFactory.getInstance().VIEW)
                @logUtil.putF("Cloud File Bytes: " + (available).to_s, self, "processRequest()")
            end
        end
        return inputStream
    end
    

    # throws Exception
    def getFileAnyWhere(file)
        inputStream = AbFileLocalInputStream.new(file)
        available = inputStream.available()
        if available > 0
            if ::Org::Allbinary::Logic::Communication::Log::Config::Type::LogConfigTypes::LOGGING.contains(::Org::Allbinary::Logic::Communication::Log::Config::Type::LogConfigTypeFactory.getInstance().VIEW)
                @logUtil.putF("Local File Bytes: " + (available).to_s, self, "processRequest()")
            end
        else
            inputStream = AbFileInputStream.createFromAbFile(file)
            available = inputStream.available()
            if available > 0
                if ::Org::Allbinary::Logic::Communication::Log::Config::Type::LogConfigTypes::LOGGING.contains(::Org::Allbinary::Logic::Communication::Log::Config::Type::LogConfigTypeFactory.getInstance().VIEWERROR)
                    @logUtil.putF("Cloud File Bytes: " + (available).to_s, self, "processRequest()")
                end
            end
        end
        return inputStream
    end
    

    # throws Exception
    def getFileLocal(file)
        inputStream = AbFileLocalInputStream.new(file)
        available = inputStream.available()
        if available > 0
            if ::Org::Allbinary::Logic::Communication::Log::Config::Type::LogConfigTypes::LOGGING.contains(::Org::Allbinary::Logic::Communication::Log::Config::Type::LogConfigTypeFactory.getInstance().VIEW)
                @logUtil.putF("Local File Bytes: " + (available).to_s, self, "processRequest()")
            end
        end
        return inputStream
    end

    def self.instance()
        CloudStreamUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_io_CloudStreamUtil_instance) ? @@jfields_org_allbinary_logic_io_CloudStreamUtil_instance : nil
    end

    def self.instance=(value)
        CloudStreamUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_io_CloudStreamUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_io_CloudStreamUtil_instance = CloudStreamUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            CloudStreamUtil.java_static_fields
            return CloudStreamUtil.const_get(name, false) if CloudStreamUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::JavaRuntime; module Io; autoload :InputStream, "java/io/InputStream" unless const_defined?(:InputStream, false); end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Io; module FilePackage; autoload :AbFile, "org/allbinary/logic/io/file/AbFile" unless const_defined?(:AbFile, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; module Config; module Type; autoload :LogConfigTypeFactory, "org/allbinary/logic/communication/log/config/type/LogConfigTypeFactory" unless const_defined?(:LogConfigTypeFactory, false); end; end; end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; module Config; module Type; autoload :LogConfigTypes, "org/allbinary/logic/communication/log/config/type/LogConfigTypes" unless const_defined?(:LogConfigTypes, false); end; end; end; end; end; end; end

begin
    CloudStreamUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

