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
# package org.allbinary.media.audio

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "javax/microedition/media/control/RateControl"
require "javax/sound/sampled/LineListener"
require "org/allbinary/media/audio/BasicPlayer"

module ::Org; module Allbinary; module Media; module Audio

class PCClipWavPlayer < BasicPlayer
    include ::Javax::Sound::Sampled::LineListener
    include ::Javax::Microedition::Media::ControlPackage::RateControl
    attr_accessor :logUtil, :clip, :sourceFormat, :samples, :rate, :nextStartMicros, :request

    def jfields_org_allbinary_media_audio_PCClipWavPlayer
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @clip = NullClip.new()
        @sourceFormat = NullAudioFormat::NULL_AUDIO_FORMAT
        @samples = ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_BYTE_ARRAY
        @rate = NORMAL_RATE
        @nextStartMicros = 0 unless instance_variable_defined?(:@nextStartMicros)
        @request = 0 unless instance_variable_defined?(:@request)
    end
    

    def getMediaTime()
        java_monitor.synchronize do
        position = @clip.getMicrosecondPosition()
        duration = @clip.getMicrosecondLength()
        offset = (self.getLoopCount() < 0 && duration > 0 ? (position).java_rem(duration) : position)
        return ((offset).to_f * (@rate).to_f / (NORMAL_RATE).to_f).java_round
        end
    end
    java_overload :getMediaTime, 0
    

    # throws MediaException
    def setMediaTime(micros)
        java_monitor.synchronize do
        position = (0).java_max((((micros).to_f * (NORMAL_RATE).to_f / (@rate).to_f).java_round).java_min(@clip.getMicrosecondLength()))
        @clip.setMicrosecondPosition(position)
        if !(@clip.isRunning())
            @nextStartMicros = position
        end
        return self.getMediaTime()
        end
    end
    java_overload :setMediaTime, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def initialize(inputStream)
        super()
        jfields_org_allbinary_media_audio_PCClipWavPlayer
        begin
            audio = ::Javax::Sound::Sampled::AudioSystem.getAudioInputStream(inputStream)
            java_twr_p_N67667 = nil
            begin
            @sourceFormat = audio.getFormat()
            bytes = ::JavaRuntime::Io::ByteArrayOutputStream.new()
            buffer = (Array.new(8192, 0)).tap { |java_array| java_array.instance_variable_set(:@java_component, :B) }
            count = 0
            while ((count = audio.read(buffer))) != -1
                bytes.write(buffer, 0, count)
            end
            @samples = bytes.toByteArray()
            @clip = self.open(NORMAL_RATE)
            rescue ::Exception => java_twr_t_N67667; java_twr_p_N67667 = java_twr_t_N67667; raise
            ensure
                unless audio.nil?
                    if java_twr_p_N67667.nil? then audio.close() else begin; audio.close(); rescue ::Exception => java_twr_s_N67667; java_twr_p_N67667.addSuppressed(java_twr_s_N67667); end end
                end
            end
        rescue StandardError => failure
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.CONSTRUCTOR, failure)
        end
    end
    

    # throws Exception
    def open(newRate)
        frequency = (@sourceFormat.getSampleRate() * newRate).java_div(NORMAL_RATE)
        playback = ::Javax::Sound::Sampled::AudioFormat.new(@sourceFormat.getEncoding(), frequency, @sourceFormat.getSampleSizeInBits(), @sourceFormat.getChannels(), @sourceFormat.getFrameSize(), frequency, @sourceFormat.isBigEndian())
        raw = ::Javax::Sound::Sampled::AudioInputStream.new(::JavaRuntime::Io::ByteArrayInputStream.new(@samples), playback, (@samples.length).java_div(playback.getFrameSize()))
        output = (@sourceFormat.getChannels() == 1 && @sourceFormat.getSampleSizeInBits() == 16 ? ::Javax::Sound::Sampled::AudioFormat.new(@sourceFormat.getEncoding(), @sourceFormat.getSampleRate(), 16, 2, 4, @sourceFormat.getFrameRate(), @sourceFormat.isBigEndian()) : @sourceFormat)
        opened = ::Javax::Sound::Sampled::AudioSystem.getClip()
        begin
            stream = (newRate == NORMAL_RATE && output == @sourceFormat ? raw : ::Javax::Sound::Sampled::AudioSystem.getAudioInputStream(output, raw))
            java_twr_p_N68757 = nil
            begin
            opened.open(stream)
            if Boolean.getBoolean("allbinary.test.mute")
                if !(opened.isControlSupported(::Javax::Sound::Sampled::BooleanControl::Type.MUTE))
                    raise ::JavaRuntime::Lang::IllegalStateException.new("The test requires a mute-capable mixer")
                end
                (opened.getControl(::Javax::Sound::Sampled::BooleanControl::Type.MUTE)).setValue(true)
            end
            opened.addLineListener(self)
            return opened
            rescue ::Exception => java_twr_t_N68757; java_twr_p_N68757 = java_twr_t_N68757; raise
            ensure
                unless stream.nil?
                    if java_twr_p_N68757.nil? then stream.close() else begin; stream.close(); rescue ::Exception => java_twr_s_N68757; java_twr_p_N68757.addSuppressed(java_twr_s_N68757); end end
                end
            end
        rescue StandardError => failure
            opened.close()
            raise failure
        end
    end
    java_overload :open, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def getRate()
        java_monitor.synchronize do
        return @rate
        end
    end
    java_overload :getRate, 0
    

    def getMinRate()
        return (NORMAL_RATE).java_div(2)
    end
    java_overload :getMinRate, 0
    

    def getMaxRate()
        return ((((NORMAL_RATE * 4) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    java_overload :getMaxRate, 0
    

    def setRate(requested)
        java_monitor.synchronize do
        next_ = [self.getMaxRate(), [self.getMinRate(), requested].max].min
        if next_ == @rate || !(@clip.isOpen())
            return @rate
        end
        begin
            replacement = self.open(next_)
            previous = @clip
            volume = self.getVolume()
            active = previous.isRunning()
            position = self.getMediaTime()
            previous.removeLineListener(self)
            previous.stop()
            @clip = replacement
            @rate = next_
            previous.close()
            self.setVolumeF((1.0).java_min(volume))
            self.setMediaTime(position)
            if active
                @nextStartMicros = 0
                replacement.loop(self.clipRepeatCount())
                replacement.start()
            end
        rescue StandardError => failure
            @logUtil.put(@commonStrings.EXCEPTION, self, @commonStrings.PROCESS, failure)
        end
        return @rate
        end
    end
    java_overload :setRate, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    def close()
        java_monitor.synchronize do
        @request = ((jw = (@request + 1)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)
        @clip.removeLineListener(self)
        @clip.stop()
        @clip.close()
        @samples = ::Org::Allbinary::Logic::NullUtil.getInstance().NULL_BYTE_ARRAY
        self.setState(::Javax::Microedition::Media::Player::CLOSED)
        end
    end
    java_overload :close, 0
    

    def getContentType()
        return ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING
    end
    java_overload :getContentType, 0
    

    # throws MediaException
    def start()
        java_monitor.synchronize do
        self.setState(::Javax::Microedition::Media::Player::STARTED)
        token = (@request = ((jw = (@request + 1)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808))
        ::Org::Allbinary::ThreadPackage::MusicThreadPool.getInstance().runTask(->(java_outer_self) { Class.new(::Org::Allbinary::ThreadPackage::ARunnable.is_a?(Class) ? ::Org::Allbinary::ThreadPackage::ARunnable : Object) do
            include(::Org::Allbinary::ThreadPackage::ARunnable) unless ::Org::Allbinary::ThreadPackage::ARunnable.is_a?(Class)
            

            define_method(:run) do ||
                begin
                    java_outer_self.start2(token)
                rescue StandardError => e
                    ::Org::Allbinary::Logic::Communication::Log::PreLogUtil.putOE(@commonStrings.EXCEPTION, self, @commonStrings.PROCESS, e)
                end
            end
            java_overload :run, 0
        end.new() }.call(self))
        end
    end
    java_overload :start, 0
    

    def clipRepeatCount()
        count = self.getLoopCount()
        return (count < 0 ? ::Javax::Sound::Sampled::Clip::LOOP_CONTINUOUSLY : [0, ((((count - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)].max)
    end
    java_overload :clipRepeatCount, 0
    

    # throws Exception
    def start2(token)
        java_monitor.synchronize do
        if token != @request || self.getState() == ::Javax::Microedition::Media::Player::CLOSED
            return
        end
        @clip.setMicrosecondPosition(@nextStartMicros)
        @nextStartMicros = 0
        @clip.loop(self.clipRepeatCount())
        @clip.start()
        PCClipWavPlayer.superclass.java_super_method(:start, 0).bind(self).call()
        end
    end
    java_overload :start2, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) end
    

    # throws MediaException
    def stop()
        java_monitor.synchronize do
        @request = ((jw = (@request + 1)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808)
        @clip.stop()
        PCClipWavPlayer.superclass.java_super_method(:stop, 0).bind(self).call()
        end
    end
    java_overload :stop, 0
    

    def getControl(controlType)
        if ("RateControl" == controlType) || ("javax.microedition.media.control.RateControl" == controlType)
            return self
        end
        return NullControl.new()
    end
    java_overload :getControl, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def getControls()
        return [self]
    end
    java_overload :getControls, 0
    

    def setVolume(leftVolume, rightVolume)
        louder = [leftVolume, rightVolume].max
        self.setVolumeF((louder).to_f / 100.0)
        if @clip.isControlSupported(::Javax::Sound::Sampled::FloatControl::Type.BALANCE)
            balance = @clip.getControl(::Javax::Sound::Sampled::FloatControl::Type.BALANCE)
            balance.setValue((louder == 0 ? 0 : ((((((rightVolume - leftVolume) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).to_f / (louder).to_f))
        end
    end
    java_overload :setVolume, 2, -> { [nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) end
    

    def getVolume()
        masterGainFloatControl = @clip.getControl(::Javax::Sound::Sampled::FloatControl::Type.MASTER_GAIN)
        return ((10.0) ** (masterGainFloatControl.getValue() / 20.0))
    end
    java_overload :getVolume, 0
    

    def setVolumeF(volume)
        volume = volume.to_f
        if volume < 0.0 || volume > 1.0
            raise ::JavaRuntime::Lang::IllegalArgumentException.new("Volume: " + (volume).java_float_text)
        end
        masterGainFloatControl = @clip.getControl(::Javax::Sound::Sampled::FloatControl::Type.MASTER_GAIN)
        gain = (volume == 0.0 ? masterGainFloatControl.getMinimum() : 20.0 * Math.log10(volume))
        masterGainFloatControl.setValue((masterGainFloatControl.getMinimum()).java_max((gain).java_min(masterGainFloatControl.getMaximum())))
    end
    java_overload :setVolumeF, 1, -> { [nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Numeric) end
    

    def getDuration()
        return (@clip.getMicrosecondLength()).java_div(1000)
    end
    java_overload :getDuration, 0
    

    def update(event)
        java_monitor.synchronize do
        if event.getLine() != @clip || self.getState() == ::Javax::Microedition::Media::Player::CLOSED
            return
        end
        if event.getType().equals(::Javax::Sound::Sampled::LineEvent::Type.STOP)
            if @clip.isRunning() || @clip.getFramePosition() < @clip.getFrameLength()
                return
            end
            self.setState(::Javax::Microedition::Media::Player::PREFETCHED)
            size = @listenersList.size()
            index = 0
            while index < size
                listener = @listenersList.get(index)
                listener.playerUpdate(self, ::Javax::Microedition::Media::PlayerListener::END_OF_MEDIA, nil)
                index += 1
            end
        end
        end
    end
    java_overload :update, 1, -> { [::Javax::Sound::Sampled::LineEvent] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Javax::Sound::Sampled::LineEvent)) end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:NORMAL_RATE, 100000)
        begin
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NORMAL_RATE].include?(name)
            PCClipWavPlayer.java_static_fields
            return PCClipWavPlayer.const_get(name, false) if PCClipWavPlayer.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module ThreadPackage; autoload :ARunnable, "org/allbinary/thread/ARunnable" unless const_defined?(:ARunnable, false); end; end; end
module ::JavaRuntime; module Io; autoload :ByteArrayInputStream, "java/io/ByteArrayInputStream" unless const_defined?(:ByteArrayInputStream, false); end; end
module ::JavaRuntime; module Io; autoload :ByteArrayOutputStream, "java/io/ByteArrayOutputStream" unless const_defined?(:ByteArrayOutputStream, false); end; end
module ::JavaRuntime; module Io; autoload :InputStream, "java/io/InputStream" unless const_defined?(:InputStream, false); end; end
module ::Javax; module Sound; module Sampled; autoload :AudioFormat, "javax/sound/sampled/AudioFormat" unless const_defined?(:AudioFormat, false); end; end; end
module ::Javax; module Microedition; module Media; autoload :Control, "javax/microedition/media/Control" unless const_defined?(:Control, false); end; end; end
module ::Javax; module Microedition; module Media; autoload :MediaException, "javax/microedition/media/MediaException" unless const_defined?(:MediaException, false); end; end; end
module ::Javax; module Microedition; module Media; autoload :Player, "javax/microedition/media/Player" unless const_defined?(:Player, false); end; end; end
module ::Javax; module Microedition; module Media; autoload :PlayerListener, "javax/microedition/media/PlayerListener" unless const_defined?(:PlayerListener, false); end; end; end
module ::Javax; module Sound; module Sampled; autoload :AudioInputStream, "javax/sound/sampled/AudioInputStream" unless const_defined?(:AudioInputStream, false); end; end; end
module ::Javax; module Sound; module Sampled; autoload :AudioSystem, "javax/sound/sampled/AudioSystem" unless const_defined?(:AudioSystem, false); end; end; end
module ::Javax; module Sound; module Sampled; autoload :Clip, "javax/sound/sampled/Clip" unless const_defined?(:Clip, false); end; end; end
module ::Javax; module Sound; module Sampled; autoload :BooleanControl, "javax/sound/sampled/BooleanControl" unless const_defined?(:BooleanControl, false); end; end; end
module ::Javax; module Sound; module Sampled; autoload :FloatControl, "javax/sound/sampled/FloatControl" unless const_defined?(:FloatControl, false); end; end; end
module ::Javax; module Sound; module Sampled; autoload :LineEvent, "javax/sound/sampled/LineEvent" unless const_defined?(:LineEvent, false); end; end; end
module ::Org; module Allbinary; module Logic; autoload :NullUtil, "org/allbinary/logic/NullUtil" unless const_defined?(:NullUtil, false); end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :PreLogUtil, "org/allbinary/logic/communication/log/PreLogUtil" unless const_defined?(:PreLogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module ThreadPackage; autoload :MusicThreadPool, "org/allbinary/thread/MusicThreadPool" unless const_defined?(:MusicThreadPool, false); end; end; end
autoload :NullAudioFormat, "org/allbinary/media/audio/NullAudioFormat" unless const_defined?(:NullAudioFormat, false)
autoload :NullClip, "org/allbinary/media/audio/NullClip" unless const_defined?(:NullClip, false)
autoload :NullControl, "org/allbinary/media/audio/NullControl" unless const_defined?(:NullControl, false)

begin
    PCClipWavPlayer.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

