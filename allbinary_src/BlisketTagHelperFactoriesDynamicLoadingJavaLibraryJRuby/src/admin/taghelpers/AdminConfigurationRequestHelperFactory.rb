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
# package admin.taghelpers

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
# require "javax/servlet/jsp/PageContext"

module ::Admin; module Taghelpers

class AdminConfigurationRequestHelperFactory
    include TagHelperFactoryInterface
    

    def initialize()
    end
    

    # throws LicensingException
    def getInstance(hashMap, pageContext)
        return HelperFactory.getInstance(FACTORYNAME, CLASSNAME, hashMap, pageContext)
    end
    java_overload :getInstance, 2

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:CLASSNAME, "admin.taghelpers.AdminConfigurationRequestHelper")
        const_set(:FACTORYNAME, "AdminConfigurationRequestHelperFactory")
        begin
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:CLASSNAME, :FACTORYNAME].include?(name)
            AdminConfigurationRequestHelperFactory.java_static_fields
            return AdminConfigurationRequestHelperFactory.const_get(name, false) if AdminConfigurationRequestHelperFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::JavaRuntime; module Util; autoload :HashMap, "java/util/HashMap" unless const_defined?(:HashMap, false); end; end
module ::Org; module Allbinary; module Logic; module System; module Security; module Licensing; autoload :LicensingException, "org/allbinary/logic/system/security/licensing/LicensingException" unless const_defined?(:LicensingException, false); end; end; end; end; end; end

begin
    AdminConfigurationRequestHelperFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end

