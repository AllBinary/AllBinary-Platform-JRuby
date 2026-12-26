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
# package org.allbinary.game.ag.layer.weapon.mine

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Ag; module Layer; module Weapon; module Mine

class MineLayerCircularStaticPool
    

    # throws Exception
    def self.init(viewPositionFactoryInterface)
        MineCountedPickedUpLayerInterfaceFactory.init()
        WEAPON_LAYER_CIRCULAR_STATIC_POOL.initAllBinaryLayerCircularPool(MineLayerFactory.new(viewPositionFactoryInterface), 20)
    end
    

    def self.getInstance()
        return WEAPON_LAYER_CIRCULAR_STATIC_POOL
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:WEAPON_LAYER_CIRCULAR_STATIC_POOL, ::Org::Allbinary::Game::Layer::Weapon::WeaponLayerCircularPool.new())
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:WEAPON_LAYER_CIRCULAR_STATIC_POOL].include?(name)
            MineLayerCircularStaticPool.java_static_fields
            return MineLayerCircularStaticPool.const_get(name, false) if MineLayerCircularStaticPool.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Game; module Layer; module Weapon; autoload :WeaponLayerCircularPool, "org/allbinary/game/layer/weapon/WeaponLayerCircularPool" unless const_defined?(:WeaponLayerCircularPool, false); end; end; end; end; end
module ::Org; module Allbinary; module View; autoload :ViewPositionFactoryInterface, "org/allbinary/view/ViewPositionFactoryInterface" unless const_defined?(:ViewPositionFactoryInterface, false); end; end; end
autoload :MineCountedPickedUpLayerInterfaceFactory, "org/allbinary/game/ag/layer/weapon/mine/MineCountedPickedUpLayerInterfaceFactory" unless const_defined?(:MineCountedPickedUpLayerInterfaceFactory, false)
autoload :MineLayerFactory, "org/allbinary/game/ag/layer/weapon/mine/MineLayerFactory" unless const_defined?(:MineLayerFactory, false)

begin
    MineLayerCircularStaticPool.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end; end

