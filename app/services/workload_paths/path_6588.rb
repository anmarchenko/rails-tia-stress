# frozen_string_literal: true

module WorkloadPaths
  class Path6588
    INDEX = 6588
    MODEL_OFFSETS = [47, 117, 160, 43, 89, 111, 188, 33, 112, 110, 187, 116].freeze
    SALT = 72551
    SHIFT = 9
    WINDOW = 3
    CHUNK = 5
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
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-6588-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
