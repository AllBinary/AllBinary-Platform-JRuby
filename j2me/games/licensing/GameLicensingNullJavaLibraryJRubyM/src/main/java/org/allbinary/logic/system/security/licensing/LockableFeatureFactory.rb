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
# package org.allbinary.logic.system.security.licensing

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module System; module Security; module Licensing

class LockableFeatureFactory
    attr_accessor :list

    def jfields_org_allbinary_logic_system_security_licensing_LockableFeatureFactory
        @list = ::Org::Allbinary::Util::BasicArrayListD.new()
    end

    def initialize
        jfields_org_allbinary_logic_system_security_licensing_LockableFeatureFactory
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_system_security_licensing_LockableFeatureFactory_instance
    end
    

    def getList()
        return @list
    end

    def self.instance()
        LockableFeatureFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_system_security_licensing_LockableFeatureFactory_instance) ? @@jfields_org_allbinary_logic_system_security_licensing_LockableFeatureFactory_instance : nil
    end

    def self.instance=(value)
        LockableFeatureFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_system_security_licensing_LockableFeatureFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_system_security_licensing_LockableFeatureFactory_instance = LockableFeatureFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            LockableFeatureFactory.java_static_fields
            return LockableFeatureFactory.const_get(name, false) if LockableFeatureFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end

begin
    LockableFeatureFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

