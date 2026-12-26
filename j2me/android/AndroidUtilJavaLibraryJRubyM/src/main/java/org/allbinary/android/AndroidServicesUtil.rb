# 
# AllBinary Open License Version 1 
# Copyright (c) 2019 AllBinary 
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
# package org.allbinary.android

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "java/util/List"

module ::Org; module Allbinary; module Android

class AndroidServicesUtil
    attr_accessor :logUtil, :resourceUtil, :SERVICE_LIMIT_MAX, :IS_SERVICE_RUNNING, :SERVICE_NOT_FOUND_RUNNING

    def jfields_org_allbinary_android_AndroidServicesUtil
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @resourceUtil = ::Org::Allbinary::DataPackage::Resource::ResourceUtil.getInstance()
        @SERVICE_LIMIT_MAX = 1000
        @IS_SERVICE_RUNNING = "isServiceRunning"
        @SERVICE_NOT_FOUND_RUNNING = "Service not found Running: "
    end

    def initialize
        jfields_org_allbinary_android_AndroidServicesUtil
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_android_AndroidServicesUtil_instance
    end
    

    def isServiceRunning(name)
        activityManager = @resourceUtil.getContext().getSystemService(::Android::Content::Context::ACTIVITY_SERVICE)
        runningServicesList = activityManager.getRunningServices(@SERVICE_LIMIT_MAX)
        runningServiceInfo = nil
        serviceComponent = nil
        serviceName = nil
        size = runningServicesList.size()
        index = 0
        while index < size
            runningServiceInfo = runningServicesList.get(index)
            serviceComponent = runningServiceInfo.service
            serviceName = serviceComponent.to_s
            if serviceName.indexOf(name) >= 0
                return true
            end
            index += 1
        end
        @logUtil.putF((@SERVICE_NOT_FOUND_RUNNING).java_text + (name).java_text, self, @IS_SERVICE_RUNNING)
        return false
    end

    def self.instance()
        AndroidServicesUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_android_AndroidServicesUtil_instance) ? @@jfields_org_allbinary_android_AndroidServicesUtil_instance : nil
    end

    def self.instance=(value)
        AndroidServicesUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_android_AndroidServicesUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_android_AndroidServicesUtil_instance = AndroidServicesUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            AndroidServicesUtil.java_static_fields
            return AndroidServicesUtil.const_get(name, false) if AndroidServicesUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Android; module App; autoload :ActivityManager, "android/app/ActivityManager" unless const_defined?(:ActivityManager, false); end; end
module ::Android; module App; autoload :ActivityManager, "android/app/ActivityManager" unless const_defined?(:ActivityManager, false); end; end
module ::Android; module Content; autoload :ComponentName, "android/content/ComponentName" unless const_defined?(:ComponentName, false); end; end
module ::Android; module Content; autoload :Context, "android/content/Context" unless const_defined?(:Context, false); end; end
module ::Org; module Allbinary; module DataPackage; module Resource; autoload :ResourceUtil, "org/allbinary/data/resource/ResourceUtil" unless const_defined?(:ResourceUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end

begin
    AndroidServicesUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

