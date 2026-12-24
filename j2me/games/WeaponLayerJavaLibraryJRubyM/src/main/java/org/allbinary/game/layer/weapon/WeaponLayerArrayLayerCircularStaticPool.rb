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
# package org.allbinary.game.layer.weapon

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Layer; module Weapon

class WeaponLayerArrayLayerCircularStaticPool
    attr_accessor :MAX, :circularIndexUtil, :WEAPONLAYER_ARRAY, :TWO_WEAPONLAYER_ARRAY, :THREE_WEAPONLAYER_ARRAY

    def jfields_org_allbinary_game_layer_weapon_WeaponLayerArrayLayerCircularStaticPool
        @MAX = 5
        @circularIndexUtil = ::Org::Allbinary::Util::CircularIndexUtil.createInstance(@MAX)
        @WEAPONLAYER_ARRAY = Array.new(((((@MAX * 2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), nil)
        @TWO_WEAPONLAYER_ARRAY = Array.new(@MAX, nil)
        @THREE_WEAPONLAYER_ARRAY = Array.new(@MAX, nil)
    end

    def initialize
        jfields_org_allbinary_game_layer_weapon_WeaponLayerArrayLayerCircularStaticPool
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_layer_weapon_WeaponLayerArrayLayerCircularStaticPool_instance
    end
    

    def init()
        index = 0
        while index < @MAX
            @WEAPONLAYER_ARRAY[index] = Array.new(1, nil)
            @TWO_WEAPONLAYER_ARRAY[index] = Array.new(2, nil)
            @THREE_WEAPONLAYER_ARRAY[index] = Array.new(3, nil)
            index += 1
        end
        @WEAPONLAYER_ARRAY = @WEAPONLAYER_ARRAY
        @TWO_WEAPONLAYER_ARRAY = @TWO_WEAPONLAYER_ARRAY
        @THREE_WEAPONLAYER_ARRAY = @THREE_WEAPONLAYER_ARRAY
    end
    

    def getWeaponLayerArrays(size)
        if size == 1
            return @WEAPONLAYER_ARRAY
        elsif size == 2
            return @TWO_WEAPONLAYER_ARRAY
        elsif size == 3
            return @THREE_WEAPONLAYER_ARRAY
        end
        raise RuntimeError.new()
    end
    

    # throws Exception
    def getInstanceArray(size)
        weaponLayerArray = self.getWeaponLayerArrays(size)[@circularIndexUtil.getIndex()]
        @circularIndexUtil.next_()
        return weaponLayerArray
    end

    def self.instance()
        WeaponLayerArrayLayerCircularStaticPool.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_layer_weapon_WeaponLayerArrayLayerCircularStaticPool_instance) ? @@jfields_org_allbinary_game_layer_weapon_WeaponLayerArrayLayerCircularStaticPool_instance : nil
    end

    def self.instance=(value)
        WeaponLayerArrayLayerCircularStaticPool.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_layer_weapon_WeaponLayerArrayLayerCircularStaticPool_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_layer_weapon_WeaponLayerArrayLayerCircularStaticPool_instance = WeaponLayerArrayLayerCircularStaticPool.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            WeaponLayerArrayLayerCircularStaticPool.java_static_fields
            return WeaponLayerArrayLayerCircularStaticPool.const_get(name, false) if WeaponLayerArrayLayerCircularStaticPool.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Util; autoload :CircularIndexUtil, "org/allbinary/util/CircularIndexUtil" unless const_defined?(:CircularIndexUtil, false); end; end; end
autoload :WeaponLayer, "org/allbinary/game/layer/weapon/WeaponLayer" unless const_defined?(:WeaponLayer, false)

begin
    WeaponLayerArrayLayerCircularStaticPool.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

