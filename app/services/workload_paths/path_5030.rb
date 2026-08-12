# frozen_string_literal: true

module WorkloadPaths
  class Path5030
    INDEX = 5030
    MODEL_OFFSETS = [171, 186, 103, 187, 20, 29, 121, 123, 192, 68, 32].freeze
    SALT = 79805
    SHIFT = 2
    WINDOW = 2
    CHUNK = 5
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
      Result.new(label: "path-5030-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
