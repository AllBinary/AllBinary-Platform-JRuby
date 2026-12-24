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
require "org/allbinary/game/layer/resources/BasicGameResources"

module ::Org; module Allbinary; module Game; module Ag; module Layer; module Weapon; module Mine

class MineWeaponResources < ::Org::Allbinary::Game::Layer::Resources::BasicGameResources
    attr_accessor :DROP_TEXT_RESOURCE, :DROP_RESOURCE, :DROP_ICON_RESOURCE

    def jfields_org_allbinary_game_ag_layer_weapon_mine_MineWeaponResources
        @DROP_TEXT_RESOURCE = "/mine_drop_text_20_by_20.png"
        @DROP_RESOURCE = "/mine_drop_20_by_20.png"
        @DROP_ICON_RESOURCE = "/mine_drop_icon_20_by_20.png"
    end
    

    def self.getInstance()
        if @@instance == ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
            @@instance = MineWeaponResources.new()
        end
        return @@instance
    end
    

    def initialize()
        super()
        jfields_org_allbinary_game_ag_layer_weapon_mine_MineWeaponResources
        _ROOT = "/mine"
        _SMALL = "_20_by_20.png"
        _MEDIUM = _SMALL
        _SIZE_FOUR = _SMALL
        _SIZE_FIVE = _SMALL
        _SIZE_SIX = _SMALL
        _SIZE = [_SMALL, _MEDIUM, _SIZE_FOUR, _SIZE_FIVE, _SIZE_SIX]
        MineWeaponResources.superclass.java_super_method(:init, 2).bind(self).call(_ROOT, _SIZE)
    end

    def self.instance()
        MineWeaponResources.java_static_fields unless @java_static_fields_started
        return defined?(@@instance) ? @@instance : nil
    end

    def self.instance=(value)
        MineWeaponResources.java_static_fields unless @java_static_fields_started
        @@instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@instance = ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_OBJECT
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            MineWeaponResources.java_static_fields
            return MineWeaponResources.const_get(name, false) if MineWeaponResources.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end

begin
    MineWeaponResources.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end; end

