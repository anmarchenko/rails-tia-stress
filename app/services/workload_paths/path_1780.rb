# frozen_string_literal: true

module WorkloadPaths
  class Path1780
    INDEX = 1780
    MODEL_OFFSETS = [140, 25, 7, 192, 1, 80, 167, 179, 172, 12, 116, 0].freeze
    SALT = 40208
    SHIFT = 1
    WINDOW = 4
    CHUNK = 6
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.flat_map { |token| [token, token.bytes.sum.to_s(36)] }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-1780-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
