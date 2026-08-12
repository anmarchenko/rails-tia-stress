# frozen_string_literal: true

module WorkloadPaths
  class Path5186
    INDEX = 5186
    MODEL_OFFSETS = [47, 111, 29, 185, 12, 190, 189, 2, 184, 15, 118, 186].freeze
    SALT = 74625
    SHIFT = 5
    WINDOW = 5
    CHUNK = 3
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
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-5186-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
