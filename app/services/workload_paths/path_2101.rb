# frozen_string_literal: true

module WorkloadPaths
  class Path2101
    INDEX = 2101
    MODEL_OFFSETS = [99, 12, 8, 59, 109, 144, 181, 149, 100, 142].freeze
    SALT = 12369
    SHIFT = 17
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
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      tokens = tokens.map { |token| token.scan(/.{1,#{CHUNK}}/).join("-") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-2101-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
