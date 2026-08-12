# frozen_string_literal: true

module WorkloadPaths
  class Path0535
    INDEX = 535
    MODEL_OFFSETS = [1, 186, 143, 69, 128, 168, 104, 167, 134, 150, 58, 101].freeze
    SALT = 80534
    SHIFT = 18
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
      tokens = tokens.reverse_each.with_index.map { |token, index| "#{token}:#{(seed + index + SALT) % 97}" }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-0535-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
