# frozen_string_literal: true

module WorkloadPaths
  class Path3644
    INDEX = 3644
    MODEL_OFFSETS = [198, 162, 43, 101, 88, 42, 16, 110, 39, 17].freeze
    SALT = 58042
    SHIFT = 4
    WINDOW = 3
    CHUNK = 3
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-3644-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
