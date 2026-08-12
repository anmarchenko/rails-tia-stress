# frozen_string_literal: true

module WorkloadPaths
  class Path4385
    INDEX = 4385
    MODEL_OFFSETS = [184, 180, 183, 162, 77, 70, 141, 79, 172, 115, 76, 145].freeze
    SALT = 56644
    SHIFT = 5
    WINDOW = 3
    CHUNK = 6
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
      Result.new(label: "path-4385-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
