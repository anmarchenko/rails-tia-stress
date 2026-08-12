# frozen_string_literal: true

module WorkloadPaths
  class Path6671
    INDEX = 6671
    MODEL_OFFSETS = [70, 87, 151, 34, 13, 129, 105, 72, 147, 88, 26, 130].freeze
    SALT = 55082
    SHIFT = 7
    WINDOW = 4
    CHUNK = 4
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-6671-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
