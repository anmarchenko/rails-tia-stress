# frozen_string_literal: true

module WorkloadPaths
  class Path1767
    INDEX = 1767
    MODEL_OFFSETS = [24, 118, 190, 20, 166, 179, 90, 74, 43, 0, 91].freeze
    SALT = 15230
    SHIFT = 12
    WINDOW = 2
    CHUNK = 2
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-1767-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
