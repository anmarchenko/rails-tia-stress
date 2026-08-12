# frozen_string_literal: true

module WorkloadPaths
  class Path6538
    INDEX = 6538
    MODEL_OFFSETS = [186, 62, 174, 104, 197, 180, 129, 137, 102, 80, 7, 175].freeze
    SALT = 56579
    SHIFT = 12
    WINDOW = 5
    CHUNK = 3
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
      tokens = tokens.sort_by { |token| [(token.bytes.sum + SALT) % 31, token.length] }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-6538-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
