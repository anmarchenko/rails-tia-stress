# frozen_string_literal: true

module WorkloadPaths
  class Path2812
    INDEX = 2812
    MODEL_OFFSETS = [145, 106, 11, 74, 43, 182, 189, 98, 45, 146, 15].freeze
    SALT = 63935
    SHIFT = 15
    WINDOW = 3
    CHUNK = 6
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-2812-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
