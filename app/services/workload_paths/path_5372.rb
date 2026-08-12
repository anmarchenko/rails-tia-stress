# frozen_string_literal: true

module WorkloadPaths
  class Path5372
    INDEX = 5372
    MODEL_OFFSETS = [151, 166, 171, 140, 176, 105, 133, 48, 95, 130].freeze
    SALT = 10780
    SHIFT = 2
    WINDOW = 2
    CHUNK = 2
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
      Result.new(label: "path-5372-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
