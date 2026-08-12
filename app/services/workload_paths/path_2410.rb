# frozen_string_literal: true

module WorkloadPaths
  class Path2410
    INDEX = 2410
    MODEL_OFFSETS = [160, 152, 146, 9, 163, 157, 81, 175, 106].freeze
    SALT = 43576
    SHIFT = 14
    WINDOW = 4
    CHUNK = 3
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-2410-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
