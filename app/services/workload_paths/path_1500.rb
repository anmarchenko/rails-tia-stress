# frozen_string_literal: true

module WorkloadPaths
  class Path1500
    INDEX = 1500
    MODEL_OFFSETS = [99, 71, 140, 155, 44, 192, 6, 33, 86, 120, 79].freeze
    SALT = 66379
    SHIFT = 11
    WINDOW = 2
    CHUNK = 4
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-1500-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
