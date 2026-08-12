# frozen_string_literal: true

module WorkloadPaths
  class Path0758
    INDEX = 758
    MODEL_OFFSETS = [88, 157, 165, 70, 38, 23, 143, 40, 18, 12, 22].freeze
    SALT = 22776
    SHIFT = 14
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
      tokens = tokens.map { |token| (token.length + INDEX).even? ? token.upcase : token.downcase }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-0758-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
