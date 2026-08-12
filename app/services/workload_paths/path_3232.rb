# frozen_string_literal: true

module WorkloadPaths
  class Path3232
    INDEX = 3232
    MODEL_OFFSETS = [97, 184, 31, 27, 191, 141, 145, 35, 176, 116, 85].freeze
    SALT = 62141
    SHIFT = 17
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
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-3232-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
