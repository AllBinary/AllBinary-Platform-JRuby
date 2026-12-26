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
# package org.allbinary.logic.system.os

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaClass"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module System; module Os

class SystemProperties
    attr_accessor :commonStrings, :OS_NAME, :OS_ARCH, :OS_VERSION, :USER_HOME

    def jfields_org_allbinary_logic_system_os_SystemProperties
        @commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
        @OS_NAME = "os.name"
        @OS_ARCH = "os.arch"
        @OS_VERSION = "os.version"
        @USER_HOME = "user.home"
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_system_os_SystemProperties_instance
    end
    

    def initialize()
        jfields_org_allbinary_logic_system_os_SystemProperties
    end
    

    def getName()
        return ::JavaRuntime::Lang::System.getProperty(@OS_NAME)
    end
    

    def getArch()
        return ::JavaRuntime::Lang::System.getProperty(@OS_ARCH)
    end
    

    def getVersion()
        return ::JavaRuntime::Lang::System.getProperty(@OS_VERSION)
    end
    

    def getUserHomePath()
        return ::JavaRuntime::Lang::System.getProperty(@USER_HOME)
    end
    

    def getJavaHome()
        begin
            return ::JavaRuntime::Lang::System.getProperty("java.java.home")
        rescue StandardError => e
            ::Org::Allbinary::Logic::Communication::Log::PreLogUtil.putOE(@commonStrings.EXCEPTION, self, "getJavaHome()", e)
            return ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().NULL_STRING
        end
    end
    

    def getTempDir()
        begin
            return ::JavaRuntime::Lang::System.getProperty("java.io.tmpdir")
        rescue StandardError => e
            ::Org::Allbinary::Logic::Communication::Log::PreLogUtil.putOE(@commonStrings.EXCEPTION, self, "getTempDir()", e)
            return ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().NULL_STRING
        end
    end
    

    def getLibraryPath()
        begin
            return ::JavaRuntime::Lang::System.getProperty("java.library.path")
        rescue StandardError => e
            ::Org::Allbinary::Logic::Communication::Log::PreLogUtil.putOE(@commonStrings.EXCEPTION, self, "getLibraryPath()", e)
            return ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().NULL_STRING
        end
    end
    

    def getClassPath()
        begin
            return ::JavaRuntime::Lang::System.getProperty("java.class.path")
        rescue StandardError => e
            ::Org::Allbinary::Logic::Communication::Log::PreLogUtil.putOE(@commonStrings.EXCEPTION, self, "getClassPath()", e)
            return ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().NULL_STRING
        end
    end
    

    def getUserHome()
        begin
            return ::JavaRuntime::Lang::System.getProperty("user.home")
        rescue StandardError => e
            ::Org::Allbinary::Logic::Communication::Log::PreLogUtil.putOE(@commonStrings.EXCEPTION, self, "getUserHome()", e)
            return ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().NULL_STRING
        end
    end
    

    def getUserDir()
        begin
            return ::JavaRuntime::Lang::System.getProperty("user.dir")
        rescue StandardError => e
            ::Org::Allbinary::Logic::Communication::Log::PreLogUtil.putOE(@commonStrings.EXCEPTION, self, "getUserDir()", e)
            return ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().NULL_STRING
        end
    end
    

    def printUsage(anyType)
        puts((::Org::Allbinary::Logic::StringPackage::StringMaker.new().append("Usage: java -cp ").append(self.getClassPath()).append(::Org::Allbinary::StringPackage::CommonSeps.getInstance().SPACE).append(anyType.class.java_name).to_s).java_text)
    end

    def self.instance()
        SystemProperties.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_system_os_SystemProperties_instance) ? @@jfields_org_allbinary_logic_system_os_SystemProperties_instance : nil
    end

    def self.instance=(value)
        SystemProperties.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_system_os_SystemProperties_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_system_os_SystemProperties_instance = SystemProperties.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            SystemProperties.java_static_fields
            return SystemProperties.const_get(name, false) if SystemProperties.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :PreLogUtil, "org/allbinary/logic/communication/log/PreLogUtil" unless const_defined?(:PreLogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonSeps, "org/allbinary/string/CommonSeps" unless const_defined?(:CommonSeps, false); end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
require "java/lang/System"

begin
    SystemProperties.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

