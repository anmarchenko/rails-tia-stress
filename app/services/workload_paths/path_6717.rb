# frozen_string_literal: true

module WorkloadPaths
  class Path6717
    INDEX = 6717
    MODEL_OFFSETS = [45, 170, 49, 108, 131, 60, 66, 146, 67, 12, 121, 116].freeze
    SALT = 50807
    SHIFT = 1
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
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.reverse_each.with_index.map { |token, index| "#{token}:#{(seed + index + SALT) % 97}" }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-6717-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
