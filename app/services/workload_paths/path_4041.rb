# frozen_string_literal: true

module WorkloadPaths
  class Path4041
    INDEX = 4041
    MODEL_OFFSETS = [40, 74, 98, 66, 89, 0, 171, 121, 149, 166, 47, 103].freeze
    SALT = 73944
    SHIFT = 4
    WINDOW = 2
    CHUNK = 5
    Result = Data.define(:label, :score, :tokens)

    def self.call(records_by_model, seed)
      signatures = MODEL_OFFSETS.map do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.workload_signature(seed + INDEX + model_offset)
      end
      tokens = signatures.flat_map { |signature| signature.split(":") }
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      tokens = tokens.map.with_index { |token, index| "#{index ^ SALT}-#{token.reverse}" }
      tokens = tokens.map { |token| token.tr("aeiou", "12345") }
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-4041-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
