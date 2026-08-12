# frozen_string_literal: true

module WorkloadPaths
  class Path2163
    INDEX = 2163
    MODEL_OFFSETS = [175, 87, 78, 29, 165, 141, 133, 95, 191, 127, 177, 162].freeze
    SALT = 72743
    SHIFT = 7
    WINDOW = 2
    CHUNK = 4
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.rotate((seed + SHIFT) % tokens.length)
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-2163-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
