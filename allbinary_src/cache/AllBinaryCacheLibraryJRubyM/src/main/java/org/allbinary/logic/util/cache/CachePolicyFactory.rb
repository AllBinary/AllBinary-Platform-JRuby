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
# package org.allbinary.logic.util.cache

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module Util; module Cache

class CachePolicyFactory
    attr_accessor :NAME, :MAX_TIME_THOUSAND_MAX, :THIRTY_MINUTES_TEN_THOUSAND_MAX, :THIRTY_MINUTES_FIFTY_THOUSAND_MAX, :ONE_MINUTE_FIVE_MAX, :ONE_MINUTE_TEN_MAX, :ONE_MINUTE_ONE_HUNDRED_MAX

    def jfields_org_allbinary_logic_util_cache_CachePolicyFactory
        @NAME = "lru"
        @MAX_TIME_THOUSAND_MAX = CachePolicy.new(@NAME, 9223372036854775807, 1000)
        @THIRTY_MINUTES_TEN_THOUSAND_MAX = CachePolicy.new(@NAME, 1000 * 60 * 30, 10000)
        @THIRTY_MINUTES_FIFTY_THOUSAND_MAX = CachePolicy.new(@NAME, 1000 * 60 * 30, 100000)
        @ONE_MINUTE_FIVE_MAX = CachePolicy.new(@NAME, 1000 * 60 * 1, 5)
        @ONE_MINUTE_TEN_MAX = CachePolicy.new(@NAME, 1000 * 60 * 1, 10)
        @ONE_MINUTE_ONE_HUNDRED_MAX = CachePolicy.new(@NAME, 1000 * 60 * 1, 100)
    end

    def initialize
        jfields_org_allbinary_logic_util_cache_CachePolicyFactory
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_util_cache_CachePolicyFactory_instance
    end

    def self.instance()
        CachePolicyFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_util_cache_CachePolicyFactory_instance) ? @@jfields_org_allbinary_logic_util_cache_CachePolicyFactory_instance : nil
    end

    def self.instance=(value)
        CachePolicyFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_util_cache_CachePolicyFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_util_cache_CachePolicyFactory_instance = CachePolicyFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            CachePolicyFactory.java_static_fields
            return CachePolicyFactory.const_get(name, false) if CachePolicyFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :CachePolicy, "org/allbinary/logic/util/cache/CachePolicy" unless const_defined?(:CachePolicy, false)

begin
    CachePolicyFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

