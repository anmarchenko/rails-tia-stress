# frozen_string_literal: true

module WorkloadPaths
  class Path5261
    INDEX = 5261
    MODEL_OFFSETS = [181, 175, 160, 129, 44, 60, 76, 48, 29].freeze
    SALT = 88908
    SHIFT = 7
    WINDOW = 5
    CHUNK = 5
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-5261-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
