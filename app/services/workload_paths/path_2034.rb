# frozen_string_literal: true

module WorkloadPaths
  class Path2034
    INDEX = 2034
    MODEL_OFFSETS = [109, 78, 58, 114, 137, 11, 176, 106, 33, 141, 107, 161].freeze
    SALT = 80011
    SHIFT = 4
    WINDOW = 5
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
      tokens = tokens.partition { |token| (token.length + seed + SHIFT).odd? }.flatten
      score = tokens.sum(&:length) + (seed * INDEX + SALT) % 997
      Result.new(label: "path-2034-models-#{MODEL_OFFSETS.length}", score: score, tokens: tokens)
    end
  end
end
