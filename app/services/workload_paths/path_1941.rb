# frozen_string_literal: true

module WorkloadPaths
  class Path1941
    INDEX = 1941
    MODEL_OFFSETS = [126, 30, 177, 144, 69, 194, 162, 140, 16, 4, 50, 176].freeze
    SALT = 45366
    SHIFT = 1
    WINDOW = 2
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
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-1941-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
