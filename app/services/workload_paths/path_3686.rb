# frozen_string_literal: true

module WorkloadPaths
  class Path3686
    INDEX = 3686
    MODEL_OFFSETS = [11, 127, 129, 15, 45, 178, 85, 23, 96, 88].freeze
    SALT = 94094
    SHIFT = 11
    WINDOW = 5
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
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-3686-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
