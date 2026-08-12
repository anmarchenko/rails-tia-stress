# frozen_string_literal: true

module WorkloadPaths
  class Path4218
    INDEX = 4218
    MODEL_OFFSETS = [26, 181, 81, 51, 175, 17, 71, 183, 40, 165, 144].freeze
    SALT = 19224
    SHIFT = 6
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
      tokens = tokens.reverse_each.with_index.map { |token, index| "#{token}:#{(seed + index + SALT) % 97}" }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-4218-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
