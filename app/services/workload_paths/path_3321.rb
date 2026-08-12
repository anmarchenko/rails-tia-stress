# frozen_string_literal: true

module WorkloadPaths
  class Path3321
    INDEX = 3321
    MODEL_OFFSETS = [105, 170, 120, 136, 22, 57, 46, 64, 142].freeze
    SALT = 21914
    SHIFT = 15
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
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-3321-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
