# frozen_string_literal: true

module WorkloadPaths
  class Path0862
    INDEX = 862
    MODEL_OFFSETS = [61, 82, 182, 71, 22, 144, 178, 25, 57, 73].freeze
    SALT = 49280
    SHIFT = 21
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
      tokens = tokens.each_slice(WINDOW).map { |slice| slice.join("|") }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-0862-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
