# frozen_string_literal: true

module WorkloadPaths
  class Path2823
    INDEX = 2823
    MODEL_OFFSETS = [67, 22, 58, 179, 198, 82, 89, 10, 182, 44, 29].freeze
    SALT = 63796
    SHIFT = 3
    WINDOW = 3
    CHUNK = 2
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.reverse_each.with_index.map { |token, index| "#{token}:#{(seed + index + SALT) % 97}" }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-2823-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
