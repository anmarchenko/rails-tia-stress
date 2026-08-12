# frozen_string_literal: true

module WorkloadPaths
  class Path3334
    INDEX = 3334
    MODEL_OFFSETS = [36, 157, 199, 71, 198, 133, 74, 117, 160, 67].freeze
    SALT = 80796
    SHIFT = 1
    WINDOW = 4
    CHUNK = 3
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-3334-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
