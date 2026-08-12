# frozen_string_literal: true

module WorkloadPaths
  class Path5260
    INDEX = 5260
    MODEL_OFFSETS = [130, 59, 183, 52, 32, 90, 195, 163, 154, 57].freeze
    SALT = 59377
    SHIFT = 3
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
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-5260-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
