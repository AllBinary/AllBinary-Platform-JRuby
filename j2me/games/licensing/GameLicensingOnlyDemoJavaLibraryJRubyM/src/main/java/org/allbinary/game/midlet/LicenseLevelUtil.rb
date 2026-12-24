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
# package org.allbinary.game.midlet

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Midlet

class LicenseLevelUtil
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_midlet_LicenseLevelUtil_instance
    end
    

    def getMaxLevel(maxLevel, demoLevel)
        return demoLevel
    end

    def self.instance()
        LicenseLevelUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_midlet_LicenseLevelUtil_instance) ? @@jfields_org_allbinary_game_midlet_LicenseLevelUtil_instance : nil
    end

    def self.instance=(value)
        LicenseLevelUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_midlet_LicenseLevelUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_midlet_LicenseLevelUtil_instance = LicenseLevelUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            LicenseLevelUtil.java_static_fields
            return LicenseLevelUtil.const_get(name, false) if LicenseLevelUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    LicenseLevelUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

