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
# package org.allbinary.thirdparty.store

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Thirdparty; module Store

class ThirdPartyMessageFactory
    attr_accessor :AUTHORIZED, :NOT_AUTHORIZED, :LINKAGE_ERROR

    def jfields_org_allbinary_thirdparty_store_ThirdPartyMessageFactory
        @AUTHORIZED = "Authorized"
        @NOT_AUTHORIZED = "Not Authorized"
        @LINKAGE_ERROR = "Linkage Error"
    end

    def initialize
        jfields_org_allbinary_thirdparty_store_ThirdPartyMessageFactory
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_thirdparty_store_ThirdPartyMessageFactory_instance
    end

    def self.instance()
        ThirdPartyMessageFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_thirdparty_store_ThirdPartyMessageFactory_instance) ? @@jfields_org_allbinary_thirdparty_store_ThirdPartyMessageFactory_instance : nil
    end

    def self.instance=(value)
        ThirdPartyMessageFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_thirdparty_store_ThirdPartyMessageFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_thirdparty_store_ThirdPartyMessageFactory_instance = ThirdPartyMessageFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ThirdPartyMessageFactory.java_static_fields
            return ThirdPartyMessageFactory.const_get(name, false) if ThirdPartyMessageFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    ThirdPartyMessageFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

