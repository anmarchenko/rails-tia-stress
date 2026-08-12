# frozen_string_literal: true

module WorkloadPaths
  class Path2030
    INDEX = 2030
    MODEL_OFFSETS = [172, 56, 29, 161, 50, 162, 144, 33, 134, 133].freeze
    SALT = 36355
    SHIFT = 21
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
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-2030-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
