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
# package org.allbinary.game.gd.resource

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Gd; module Resource

class GDResources
    attr_accessor :resourceStringArray, :currentLayoutRequiredTotal

    def jfields_org_allbinary_game_gd_resource_GDResources
        @resourceStringArray = []
        @currentLayoutRequiredTotal = 0 unless instance_variable_defined?(:@currentLayoutRequiredTotal)
    end

    def initialize
        jfields_org_allbinary_game_gd_resource_GDResources
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_gd_resource_GDResources_instance
    end

    def self.instance()
        GDResources.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_gd_resource_GDResources_instance) ? @@jfields_org_allbinary_game_gd_resource_GDResources_instance : nil
    end

    def self.instance=(value)
        GDResources.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_gd_resource_GDResources_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_gd_resource_GDResources_instance = GDResources.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GDResources.java_static_fields
            return GDResources.const_get(name, false) if GDResources.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    GDResources.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

