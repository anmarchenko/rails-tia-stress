# frozen_string_literal: true

module WorkloadPaths
  class Path4538
    INDEX = 4538
    MODEL_OFFSETS = [137, 178, 38, 61, 50, 22, 180, 150].freeze
    SALT = 42138
    SHIFT = 16
    WINDOW = 3
    CHUNK = 4
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-4538-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
