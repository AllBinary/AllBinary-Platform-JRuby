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
# package org.allbinary.business.init

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Business; module Init

class LicenseInitInfoUtil
    attr_accessor :INITFILENAME, :ABOUT, :PRIVACY_POLICY, :OFFICIAL_ALLBINARY_SERVICES_SERVER

    def jfields_org_allbinary_business_init_LicenseInitInfoUtil
        @INITFILENAME = "licenseinitdata.dat"
        @ABOUT = "about"
        @PRIVACY_POLICY = "privacy_policy"
        @OFFICIAL_ALLBINARY_SERVICES_SERVER = "https://services.allbinary.com/LicServ/serverssl.php"
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_business_init_LicenseInitInfoUtil_instance
    end
    

    def setFilePath(filePath)
        java_monitor.synchronize do
        end
    end
    

    def initialize()
        jfields_org_allbinary_business_init_LicenseInitInfoUtil
    end
    

    # throws Exception
    def write(initData)
        java_monitor.synchronize do
        end
    end
    

    # throws Exception
    def read()
        java_monitor.synchronize do
        return self.readAgain(0)
        end
    end
    

    # throws Exception
    def readAgain(initializeCounter)
        java_monitor.synchronize do
        licenseInitInfo = LicenseInitInfo.new()
        licenseInitInfo.clearServers()
        licenseInitInfo.addServer(@OFFICIAL_ALLBINARY_SERVICES_SERVER)
        return licenseInitInfo
        end
    end

    def self.instance()
        LicenseInitInfoUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_business_init_LicenseInitInfoUtil_instance) ? @@jfields_org_allbinary_business_init_LicenseInitInfoUtil_instance : nil
    end

    def self.instance=(value)
        LicenseInitInfoUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_business_init_LicenseInitInfoUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_business_init_LicenseInitInfoUtil_instance = LicenseInitInfoUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            LicenseInitInfoUtil.java_static_fields
            return LicenseInitInfoUtil.const_get(name, false) if LicenseInitInfoUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :LicenseInitInfo, "org/allbinary/business/init/LicenseInitInfo" unless const_defined?(:LicenseInitInfo, false)

begin
    LicenseInitInfoUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

