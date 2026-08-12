# frozen_string_literal: true

module WorkloadPaths
  class Path3571
    INDEX = 3571
    MODEL_OFFSETS = [62, 184, 101, 161, 10, 78, 177, 170, 2, 155, 172].freeze
    SALT = 85633
    SHIFT = 19
    WINDOW = 3
    CHUNK = 5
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
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-3571-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
