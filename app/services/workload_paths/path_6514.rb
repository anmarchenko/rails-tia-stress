# frozen_string_literal: true

module WorkloadPaths
  class Path6514
    INDEX = 6514
    MODEL_OFFSETS = [32, 86, 24, 35, 155, 167, 66, 113, 57, 43, 20].freeze
    SALT = 17065
    SHIFT = 4
    WINDOW = 4
    CHUNK = 4
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.reverse_each.with_index.map { |token, index| "#{token}:#{(seed + index + SALT) % 97}" }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-6514-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
